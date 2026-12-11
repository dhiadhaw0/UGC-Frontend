import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stomp_dart_client/stomp_dart_client.dart';
import 'package:yougc/core/config/app_config.dart';
import 'package:yougc/core/realtime/chat_event.dart';
import 'package:yougc/core/realtime/socket_token.dart';

/// État de la liaison temps réel.
enum SocketStatus { disconnected, connecting, connected }

/// Liaison temps réel du chat (STOMP). Une interface pour pouvoir la
/// remplacer dans les tests.
abstract interface class ChatSocket {
  SocketStatus get status;

  /// Changements d'état (diffusion : plusieurs écouteurs possibles).
  Stream<SocketStatus> get statusChanges;

  /// Événements d'une conversation. S'abonner ouvre la connexion si besoin ;
  /// après une coupure, l'abonnement est **repris seul** à la reconnexion
  /// (l'appelant relit alors l'historique par REST pour combler le trou).
  Stream<ChatEvent> conversationEvents(String conversationId);

  /// Ferme la connexion et libère les ressources.
  Future<void> close();
}

/// Attente avant la n-ième tentative de reconnexion (n à partir de 0) :
/// 1 s, 2 s, 4 s… plafonnée à [max]. Fonction pure, testée.
Duration reconnectDelayFor(
  int attempt, {
  Duration base = const Duration(seconds: 1),
  Duration max = const Duration(seconds: 30),
}) {
  final factor = pow(2, attempt.clamp(0, 16)).toInt();
  final delay = base * factor;
  return delay > max ? max : delay;
}

/// STOMP natif (sans SockJS) sur `{hôte}/ws` : `Authorization: Bearer` dans la
/// trame CONNECT, vérifié une seule fois par le serveur — chaque tentative
/// repart donc avec un jeton **frais**.
///
/// La bibliothèque ne sait pas changer d'en-têtes entre deux tentatives : sa
/// reconnexion automatique est coupée (`reconnectDelay: 0`) et c'est cette
/// classe qui recrée un client avec attente croissante.
class StompChatSocket implements ChatSocket {
  new({
    required this.uri,
    required this.accessToken,
    this.maxDelay = const Duration(seconds: 30),
  });

  final Uri uri;
  final Future<String?> Function() accessToken;
  final Duration maxDelay;

  final _statusController = StreamController<SocketStatus>.broadcast();
  final Map<String, StreamController<ChatEvent>> _topics = {};
  final Map<String, void Function({Map<String, String>? unsubscribeHeaders})>
  _unsubscribes = {};

  SocketStatus _status = SocketStatus.disconnected;
  StompClient? _client;
  Timer? _retryTimer;
  int _attempt = 0;
  int _generation = 0;
  bool _closed = false;

  @override
  SocketStatus get status => _status;

  @override
  Stream<SocketStatus> get statusChanges => _statusController.stream;

  @override
  Stream<ChatEvent> conversationEvents(String conversationId) {
    final existing = _topics[conversationId];
    if (existing != null) return existing.stream;
    late final StreamController<ChatEvent> controller;
    controller = StreamController<ChatEvent>.broadcast(
      onListen: () {
        _ensureConnection();
        if (_status == SocketStatus.connected) _subscribe(conversationId);
      },
      onCancel: () {
        _unsubscribe(conversationId);
        _topics.remove(conversationId);
        if (_topics.isEmpty) _disconnect();
      },
    );
    _topics[conversationId] = controller;
    return controller.stream;
  }

  void _setStatus(SocketStatus next) {
    if (_status == next || _closed) return;
    _status = next;
    _statusController.add(next);
  }

  void _ensureConnection() {
    if (_closed || _client != null || _retryTimer != null) return;
    unawaited(_connect());
  }

  Future<void> _connect() async {
    final generation = ++_generation;
    _setStatus(SocketStatus.connecting);
    final token = await accessToken();
    if (_closed || generation != _generation || _topics.isEmpty) return;
    if (token == null) {
      _lost(generation);
      return;
    }
    final client = StompClient(
      config: StompConfig(
        url: uri.toString(),
        reconnectDelay: Duration.zero,
        stompConnectHeaders: {'Authorization': 'Bearer $token'},
        onConnect: (_) {
          if (generation != _generation) return;
          _attempt = 0;
          _setStatus(SocketStatus.connected);
          _topics.keys.toList().forEach(_subscribe);
        },
        onWebSocketDone: () => _lost(generation),
        onWebSocketError: (_) => _lost(generation),
        onStompError: (_) => _lost(generation),
      ),
    );
    _client = client;
    client.activate();
  }

  void _subscribe(String conversationId) {
    final client = _client;
    if (client == null || !client.connected) return;
    _unsubscribes[conversationId]?.call();
    _unsubscribes[conversationId] = client.subscribe(
      destination: '/topic/conversations/$conversationId',
      callback: (frame) {
        final body = frame.body;
        if (body == null) return;
        try {
          final event = ChatEvent.tryParse(jsonDecode(body));
          if (event != null && event.type != ChatEventType.unknown) {
            _topics[conversationId]?.add(event);
          }
        } on FormatException {
          // Trame illisible : ignorée (jamais journalisée, elle contient un message).
        }
      },
    );
  }

  void _unsubscribe(String conversationId) {
    final unsubscribe = _unsubscribes.remove(conversationId);
    try {
      unsubscribe?.call();
    } on Object {
      // Connexion déjà fermée : rien à désabonner.
    }
  }

  /// Connexion perdue ou refusée : on repart avec attente croissante.
  void _lost(int generation) {
    if (_closed || generation != _generation) return;
    _generation++;
    _client?.deactivate();
    _client = null;
    _unsubscribes.clear();
    _setStatus(SocketStatus.disconnected);
    if (_topics.isEmpty) return;
    _retryTimer?.cancel();
    _retryTimer = Timer(reconnectDelayFor(_attempt++, max: maxDelay), () {
      _retryTimer = null;
      _ensureConnection();
    });
  }

  void _disconnect() {
    _generation++;
    _retryTimer?.cancel();
    _retryTimer = null;
    _client?.deactivate();
    _client = null;
    _unsubscribes.clear();
    _attempt = 0;
    _setStatus(SocketStatus.disconnected);
  }

  @override
  Future<void> close() async {
    _disconnect();
    _closed = true;
    for (final topic in _topics.values) {
      await topic.close();
    }
    _topics.clear();
    await _statusController.close();
  }
}

/// Liaison du chat. `autoDispose` : fermée quand plus aucun écran ne l'écoute
/// et à la déconnexion.
final Provider<ChatSocket> chatSocketProvider =
    Provider.autoDispose<ChatSocket>((ref) {
      final socket = StompChatSocket(
        uri: ref.watch(appConfigProvider).webSocketUri,
        accessToken: () => freshAccessToken(ref),
      );
      ref.onDispose(() => unawaited(socket.close()));
      return socket;
    });
