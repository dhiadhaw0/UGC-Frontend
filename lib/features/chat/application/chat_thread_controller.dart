import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/realtime/chat_event.dart';
import 'package:yougc/core/realtime/chat_socket.dart';
import 'package:yougc/core/storage/upload_rules.dart';
import 'package:yougc/core/storage/upload_service.dart';
import 'package:yougc/core/storage/upload_source.dart';
import 'package:yougc/features/auth/application/current_user.dart';
import 'package:yougc/features/chat/application/conversations_providers.dart';
import 'package:yougc/features/chat/data/chat_repository.dart';
import 'package:yougc/features/chat/domain/message_merge.dart';
import 'package:yougc_api/yougc_api.dart';

enum PendingStatus { queued, sending, failed }

/// Message en cours d'envoi (affiché en bas du fil, avant la réponse du
/// serveur) : texte ou pièce jointe avec sa progression.
class PendingMessage {
  const new({
    required this.id,
    this.text,
    this.source,
    this.status = PendingStatus.queued,
    this.progress = 0,
    this.error,
  });

  final int id;
  final String? text;
  final UploadSource? source;
  final PendingStatus status;

  /// Fraction envoyée, de 0 à 1 (pièces jointes).
  final double progress;

  /// [UploadFailure] ou [ApiFailure] si [status] est `failed`.
  final Object? error;

  PendingMessage copyWith({
    PendingStatus? status,
    double? progress,
    Object? error,
    bool clearError = false,
  }) => PendingMessage(
    id: id,
    text: text,
    source: source,
    status: status ?? this.status,
    progress: progress ?? this.progress,
    error: clearError ? null : (error ?? this.error),
  );
}

class ChatThreadState {
  const new({
    required this.messages,
    required this.page,
    required this.totalPages,
    required this.connection,
    this.pending = const [],
    this.readBy = const {},
    this.isLoadingMore = false,
    this.loadMoreFailure,
  });

  /// Du plus récent au plus ancien.
  final List<MessageView> messages;
  final int page;
  final int totalPages;
  final SocketStatus connection;

  /// Envois en cours, du plus ancien au plus récent.
  final List<PendingMessage> pending;

  /// Dernier accusé de lecture de chaque **autre** participant.
  final Map<String, DateTime> readBy;
  final bool isLoadingMore;
  final ApiFailure? loadMoreFailure;

  bool get hasMore => page + 1 < totalPages;

  ChatThreadState copyWith({
    List<MessageView>? messages,
    int? page,
    int? totalPages,
    SocketStatus? connection,
    List<PendingMessage>? pending,
    Map<String, DateTime>? readBy,
    bool? isLoadingMore,
    ApiFailure? loadMoreFailure,
    bool clearLoadMoreFailure = false,
  }) => ChatThreadState(
    messages: messages ?? this.messages,
    page: page ?? this.page,
    totalPages: totalPages ?? this.totalPages,
    connection: connection ?? this.connection,
    pending: pending ?? this.pending,
    readBy: readBy ?? this.readBy,
    isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    loadMoreFailure: clearLoadMoreFailure
        ? null
        : (loadMoreFailure ?? this.loadMoreFailure),
  );
}

/// Fil d'une conversation : historique REST (paginé vers le haut), temps réel
/// STOMP, envoi en file (un message à la fois, dans l'ordre), accusés de
/// lecture.
///
/// Le contrôleur est `autoDispose` : fermer l'écran coupe l'abonnement et
/// annule les envois de fichiers en cours.
class ChatThreadController extends AsyncNotifier<ChatThreadState> {
  new(this.conversationId);

  static const int pageSize = 30;
  static const int maxTextLength = 4000;

  final String conversationId;

  final Map<int, CancelToken> _tokens = {};
  int _nextPendingId = 0;
  bool _pumping = false;
  bool _markingRead = false;

  ChatRepository get _repository => ref.read(chatRepositoryProvider);

  @override
  Future<ChatThreadState> build() async {
    final socket = ref.read(chatSocketProvider);
    // On s'abonne **avant** de lire l'historique : aucun message ne tombe
    // entre les deux (les doublons sont écartés par `id`).
    final early = <ChatEvent>[];
    var ready = false;
    final events = socket.conversationEvents(conversationId).listen((event) {
      if (ready) {
        _onEvent(event);
      } else {
        early.add(event);
      }
    });
    final statuses = socket.statusChanges.listen(_onStatus);
    ref.onDispose(() {
      unawaited(events.cancel());
      unawaited(statuses.cancel());
      for (final token in _tokens.values) {
        token.cancel();
      }
      _tokens.clear();
    });

    final chunk = await _repository.messages(conversationId);
    final initial = ChatThreadState(
      messages: mergeMessages(const [], chunk.items),
      page: chunk.page,
      totalPages: chunk.totalPages,
      connection: socket.status,
    );
    state = AsyncData(initial);
    ready = true;
    early.forEach(_onEvent);
    unawaited(markRead());
    return state.value ?? initial;
  }

  void _set(ChatThreadState Function(ChatThreadState) change) {
    final current = state.value;
    if (current == null || !ref.mounted) return;
    state = AsyncData(change(current));
  }

  // ------------------------------------------------------------- temps réel

  void _onEvent(ChatEvent event) {
    if (!ref.mounted) return;
    switch (event.type) {
      case ChatEventType.message:
      case ChatEventType.updated:
        final message = event.message;
        if (message == null) return;
        _set((s) => s.copyWith(messages: mergeMessages(s.messages, [message])));
        if (event.type == ChatEventType.message &&
            message.senderId != ref.read(currentUserIdProvider)) {
          unawaited(markRead());
        }
      case ChatEventType.read:
        final userId = event.userId;
        final at = event.at;
        if (userId == null ||
            at == null ||
            userId == ref.read(currentUserIdProvider)) {
          return;
        }
        _set((s) => s.copyWith(readBy: {...s.readBy, userId: at}));
      case ChatEventType.unknown:
        break;
    }
  }

  void _onStatus(SocketStatus status) {
    if (!ref.mounted) return;
    _set((s) => s.copyWith(connection: status));
    // Après une coupure, des messages ont pu passer : on relit l'historique.
    if (status == SocketStatus.connected) unawaited(resync());
  }

  /// Relit la première page et la fusionne (reconnexion).
  Future<void> resync() async {
    try {
      final chunk = await _repository.messages(conversationId);
      _set(
        (s) => s.copyWith(
          messages: mergeMessages(s.messages, chunk.items),
          // Le total de pages ne diminue pas : on garde les pages déjà lues.
          totalPages: chunk.totalPages > s.totalPages
              ? chunk.totalPages
              : s.totalPages,
        ),
      );
    } on ApiFailure {
      // Silencieux : la prochaine reconnexion ou l'ouverture suivante relit.
    }
  }

  /// Accusé de lecture (écran visible). Un échec est sans conséquence.
  Future<void> markRead() async {
    if (_markingRead) return;
    _markingRead = true;
    try {
      await _repository.markRead(conversationId);
      if (ref.mounted) ref.invalidate(conversationsProvider);
    } on ApiFailure {
      // Non bloquant.
    } finally {
      _markingRead = false;
    }
  }

  // ------------------------------------------------------------- historique

  Future<void> fetchMore() async {
    final current = state.value;
    if (current == null || !current.hasMore || current.isLoadingMore) return;
    _set((s) => s.copyWith(isLoadingMore: true, clearLoadMoreFailure: true));
    try {
      final chunk = await _repository.messages(
        conversationId,
        page: current.page + 1,
      );
      _set(
        (s) => s.copyWith(
          messages: mergeMessages(s.messages, chunk.items),
          page: chunk.page,
          totalPages: chunk.totalPages,
          isLoadingMore: false,
        ),
      );
    } on ApiFailure catch (failure) {
      _set((s) => s.copyWith(isLoadingMore: false, loadMoreFailure: failure));
    }
  }

  // ------------------------------------------------------------------ envoi

  /// Met un texte en file d'envoi. Renvoie `false` s'il est vide ou trop long.
  bool sendText(String text) {
    final content = text.trim();
    if (content.isEmpty || content.length > maxTextLength) return false;
    _enqueue(PendingMessage(id: _nextPendingId++, text: content));
    return true;
  }

  /// Met une pièce jointe en file d'envoi (type et taille déjà vérifiés
  /// avant tout appel réseau).
  void attach(UploadSource source) {
    final issue = source.issue;
    final pending = PendingMessage(id: _nextPendingId++, source: source);
    if (issue != null) {
      _set(
        (s) => s.copyWith(
          pending: [
            ...s.pending,
            pending.copyWith(
              status: PendingStatus.failed,
              error: UploadFailure(switch (issue) {
                UploadIssue.unsupportedType =>
                  UploadFailureReason.unsupportedType,
                UploadIssue.tooLarge => UploadFailureReason.tooLarge,
                UploadIssue.empty => UploadFailureReason.empty,
              }),
            ),
          ],
        ),
      );
      return;
    }
    _enqueue(pending);
  }

  void _enqueue(PendingMessage message) {
    _set((s) => s.copyWith(pending: [...s.pending, message]));
    unawaited(_pump());
  }

  /// Relance un envoi échoué (un fichier repart de zéro : nouvelle URL).
  void retry(int id) {
    _updatePending(
      id,
      (m) => m.copyWith(
        status: PendingStatus.queued,
        progress: 0,
        clearError: true,
      ),
    );
    unawaited(_pump());
  }

  /// Abandonne un envoi (en attente, en cours ou échoué).
  void discard(int id) {
    _tokens[id]?.cancel();
    _set(
      (s) => s.copyWith(
        pending: [
          for (final m in s.pending)
            if (m.id != id) m,
        ],
      ),
    );
  }

  void _updatePending(int id, PendingMessage Function(PendingMessage) change) {
    _set(
      (s) => s.copyWith(
        pending: [
          for (final m in s.pending)
            if (m.id == id) change(m) else m,
        ],
      ),
    );
  }

  Future<void> _pump() async {
    if (_pumping) return;
    _pumping = true;
    try {
      while (ref.mounted) {
        final queue = state.value?.pending ?? const <PendingMessage>[];
        final next = queue
            .where((m) => m.status == PendingStatus.queued)
            .firstOrNull;
        if (next == null) return;
        await _deliver(next);
      }
    } finally {
      _pumping = false;
    }
  }

  Future<void> _deliver(PendingMessage pending) async {
    final id = pending.id;
    _updatePending(id, (m) => m.copyWith(status: PendingStatus.sending));
    try {
      final MessageView sent;
      final source = pending.source;
      if (source != null) {
        final token = _tokens[id] = CancelToken();
        sent = await ref
            .read(uploadServiceProvider)
            .upload<MessageView>(
              source: source,
              cancelToken: token,
              presign: (type, size) =>
                  _repository.presign(conversationId, type, size),
              confirm: (key) => _repository.sendFile(conversationId, key),
              onProgress: (p) =>
                  _updatePending(id, (m) => m.copyWith(progress: p)),
            );
      } else {
        sent = await _repository.sendText(conversationId, pending.text ?? '');
      }
      _set(
        (s) => s.copyWith(
          messages: mergeMessages(s.messages, [sent]),
          pending: [
            for (final m in s.pending)
              if (m.id != id) m,
          ],
        ),
      );
      if (ref.mounted) ref.invalidate(conversationsProvider);
    } on UploadFailure catch (failure) {
      if (failure.isCancelled) return; // retiré par discard()
      _updatePending(
        id,
        (m) => m.copyWith(status: PendingStatus.failed, error: failure),
      );
    } on ApiFailure catch (failure) {
      _updatePending(
        id,
        (m) => m.copyWith(status: PendingStatus.failed, error: failure),
      );
    } finally {
      _tokens.remove(id);
    }
  }
}

// Le type d'un provider `family` n'est pas exporté : on le laisse inféré.
// ignore: specify_nonobvious_property_types
final chatThreadProvider = AsyncNotifierProvider.autoDispose
    .family<ChatThreadController, ChatThreadState, String>(
      ChatThreadController.new,
    );
