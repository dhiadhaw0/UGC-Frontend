import 'dart:async';

import 'package:dio/dio.dart';
import 'package:yougc/core/notifications/push_registration.dart';
import 'package:yougc/core/realtime/chat_event.dart';
import 'package:yougc/core/realtime/chat_socket.dart';

import 'f2_fixtures.dart';
import 'fakes.dart';
import 'pump_yougc.dart';

/// Identifiant de l'utilisateur connecté (celui de `tokenJson`).
const String me = '3f2b6c1e-0000-4000-8000-000000000001';

/// Autre participant de la conversation.
const String other = '3f2b6c1e-0000-4000-8000-000000000002';

/// Liaison temps réel factice : le test pousse des événements et change l'état
/// de la connexion à la main.
class FakeChatSocket implements ChatSocket {
  SocketStatus _status = SocketStatus.connected;
  final _statuses = StreamController<SocketStatus>.broadcast();
  final Map<String, StreamController<ChatEvent>> _topics = {};

  /// Conversations actuellement écoutées.
  Set<String> get listening => {
    for (final e in _topics.entries)
      if (e.value.hasListener) e.key,
  };

  @override
  SocketStatus get status => _status;

  @override
  Stream<SocketStatus> get statusChanges => _statuses.stream;

  @override
  Stream<ChatEvent> conversationEvents(String conversationId) => _topics
      .putIfAbsent(conversationId, StreamController<ChatEvent>.broadcast)
      .stream;

  /// Simule un événement reçu du serveur.
  void emit(ChatEvent event) => _topics[event.conversationId]?.add(event);

  void setStatus(SocketStatus next) {
    _status = next;
    _statuses.add(next);
  }

  @override
  Future<void> close() async {}
}

/// Source de jeton push factice.
class FakePushSource implements PushTokenSource {
  new({this.token});

  final String? token;
  final _refreshes = StreamController<String>.broadcast();

  @override
  Future<String?> requestToken() async => token;

  @override
  Stream<String> get onTokenRefresh => _refreshes.stream;

  void rotate(String next) => _refreshes.add(next);
}

Map<String, Object?> memberJson(
  String id, {
  String creatorId = 'c1',
  String name = 'Léa Martin',
  String role = 'PHOTOGRAPHER',
  Object? rate = 800,
  String invite = 'INVITED',
  String? expiresAt = '2026-12-20T10:00:00Z',
  String? replacedBy,
}) => {
  'id': id,
  'creatorId': creatorId,
  'displayName': name,
  'username': 'u$id',
  'role': role,
  'rate': rate,
  'inviteStatus': invite,
  'expiresAt': expiresAt,
  'replacedByMemberId': replacedBy,
};

Map<String, Object?> bookingJson(
  String id, {
  String status = 'PENDING',
  List<Map<String, Object?>>? members,
  Object? total = 2400,
  Object? fee = 240,
  String? place = 'Studio Paris',
  String? date = '2027-02-10',
  List<String> unfilled = const [],
}) => {
  'id': id,
  'briefId': 'b1',
  'brandId': 'br1',
  'bookingMode': 'SUGGEST',
  'status': status,
  'totalCost': total,
  'currency': 'EUR',
  'platformFee': fee,
  'shootDate': date,
  'shootLocation': place,
  'members': members ?? [memberJson('m1')],
  'unfilledRoles': unfilled,
  'createdAt': '2026-12-01T10:00:00Z',
};

Map<String, Object?> summaryOf(Map<String, Object?> booking) => {
  'id': booking['id'],
  'briefId': booking['briefId'],
  'status': booking['status'],
  'totalCost': booking['totalCost'],
  'currency': booking['currency'],
  'shootDate': booking['shootDate'],
  'shootLocation': booking['shootLocation'],
  'memberCount': (booking['members']! as List).length,
  'createdAt': booking['createdAt'],
};

Map<String, Object?> messageJson(
  String id, {
  String conversation = 'k1',
  String sender = other,
  String senderName = 'Camille',
  String type = 'TEXT',
  String? content,
  String? fileUrl,
  String scan = 'CLEAN',
  bool hidden = false,
  String createdAt = '2026-12-02T10:00:00Z',
}) => {
  'id': id,
  'conversationId': conversation,
  'senderId': sender,
  'senderName': senderName,
  'messageType': type,
  'content': content,
  'fileUrl': fileUrl,
  'scanStatus': scan,
  'hidden': hidden,
  'createdAt': createdAt,
};

Map<String, Object?> pageOf(
  List<Object?> content, {
  int page = 0,
  int totalPages = 1,
  int? total,
}) => {
  'content': content,
  'page': page,
  'size': 20,
  'totalElements': total ?? content.length,
  'totalPages': totalPages,
};

Map<String, Object?> notificationJson(
  String id, {
  String type = 'BOOKING_CONFIRMED',
  String title = 'Réservation confirmée',
  String body = 'Le paiement est en séquestre.',
  Map<String, Object?> data = const {'bookingId': 'bk1'},
  String? readAt,
}) => {
  'id': id,
  'type': type,
  'title': title,
  'body': body,
  'data': data,
  'readAt': readAt,
  'createdAt': '2026-12-03T09:00:00Z',
};

/// Simule le backend des réservations, du chat et des notifications pour un
/// utilisateur de rôle [role].
class FakeF4Backend {
  new({this.role = 'BRAND'}) {
    server = role == 'BRAND' ? brandServer() : creatorServer();
    server
      ..on('GET /api/v1/bookings', _list)
      ..on('GET /api/v1/conversations', (_) => jsonResponse(200, conversations))
      ..on('GET /api/v1/notifications/unread-count', (_) {
        return jsonResponse(200, {'unread': unread});
      })
      ..on('GET /api/v1/notifications', _notifications)
      ..on('POST /api/v1/notifications/read-all', (_) {
        markedAll++;
        for (final n in notifications) {
          n['readAt'] ??= '2026-12-03T10:00:00Z';
        }
        return jsonResponse(200, {'unread': unread});
      })
      ..on('POST /api/v1/devices', (r) {
        devices.add(server.bodyOf(r));
        return jsonResponse(204, null);
      })
      ..on('POST /api/v1/reports', (r) {
        reports.add(server.bodyOf(r));
        return jsonResponse(201, {'id': 'r1', 'status': 'OPEN'});
      });
  }

  final String role;
  late final FakeServer server;

  /// Réservations par id (JSON complet) ; le résumé en est déduit.
  final Map<String, Map<String, Object?>> bookings = {};
  final Map<String, List<Map<String, Object?>>> history = {};
  List<Map<String, Object?>> conversations = [];
  final List<Map<String, Object?>> notifications = [];
  final List<Map<String, dynamic>> devices = [];
  final List<Map<String, dynamic>> reports = [];
  int markedAll = 0;

  /// Taille de page de la liste des réservations (pour tester la pagination).
  int pageSize = 20;

  /// Réponses forcées (une seule fois) : `POST accept|decline|cancel`.
  ResponseBody? actionFailure;

  int get unread => notifications.where((n) => n['readAt'] == null).length;

  // -------------------------------------------------------------- bookings

  void addBooking(Map<String, Object?> booking, {bool history = true}) {
    final id = booking['id']! as String;
    bookings[id] = booking;
    server
      ..on('GET /api/v1/bookings/$id', (_) {
        final b = bookings[id];
        return b == null
            ? problem(404, 'RESOURCE_NOT_FOUND')
            : jsonResponse(200, b);
      })
      // Le serveur répond par une liste vide tant qu'aucun litige / avis n'existe.
      ..on(
        'GET /api/v1/bookings/$id/disputes',
        (_) => jsonResponse(200, <Object>[]),
      )
      ..on(
        'GET /api/v1/bookings/$id/reviews',
        (_) => jsonResponse(200, <Object>[]),
      )
      ..on('GET /api/v1/bookings/$id/history', (_) {
        return jsonResponse(200, this.history[id] ?? <Object?>[]);
      })
      ..on('POST /api/v1/bookings/$id/cancel', (r) {
        cancels.add({'id': id, ...server.bodyOf(r)});
        return _act(id, () => bookings[id]!['status'] = 'CANCELLED');
      });
    for (final m
        in (booking['members']! as List).cast<Map<String, Object?>>()) {
      final mid = m['id']! as String;
      server
        ..on('POST /api/v1/bookings/$id/members/$mid/accept', (_) {
          answers.add('accept:$id:$mid');
          return _act(id, () => m['inviteStatus'] = 'ACCEPTED');
        })
        ..on('POST /api/v1/bookings/$id/members/$mid/decline', (_) {
          answers.add('decline:$id:$mid');
          return _act(id, () => m['inviteStatus'] = 'DECLINED');
        });
    }
  }

  final List<Map<String, Object?>> cancels = [];
  final List<String> readNotifications = [];

  void addNotification(Map<String, Object?> notification) {
    notifications.add(notification);
    final id = notification['id']! as String;
    server.on('POST /api/v1/notifications/$id/read', (_) {
      readNotifications.add(id);
      notification['readAt'] ??= '2026-12-03T10:00:00Z';
      return jsonResponse(204, null);
    });
  }

  final List<String> answers = [];

  ResponseBody _act(String id, void Function() change) {
    final failure = actionFailure;
    if (failure != null) {
      actionFailure = null;
      return failure;
    }
    change();
    return jsonResponse(200, bookings[id]);
  }

  ResponseBody _list(RequestOptions r) {
    final query = r.uri.queryParameters;
    final status = query['status'];
    final page = int.tryParse(query['page'] ?? '0') ?? 0;
    final all = [
      for (final b in bookings.values)
        if (status == null || b['status'] == status) summaryOf(b),
    ];
    final pages = all.isEmpty ? 0 : (all.length / pageSize).ceil();
    final from = page * pageSize;
    final slice = all.skip(from).take(pageSize).toList();
    return jsonResponse(
      200,
      pageOf(slice, page: page, totalPages: pages, total: all.length),
    );
  }

  ResponseBody _notifications(RequestOptions r) =>
      jsonResponse(200, pageOf(notifications, total: notifications.length));

  // ------------------------------------------------------------------ chat

  /// Messages d'une conversation, du plus récent au plus ancien, par page.
  final Map<String, List<Map<String, Object?>>> thread = {};
  final List<Map<String, dynamic>> sent = [];
  final List<String> reads = [];
  int presigns = 0;

  /// Réponses successives de `POST …/messages` (vide : succès).
  final List<FutureOr<ResponseBody> Function(RequestOptions)> sendBehavior = [];

  void addConversation(
    String id, {
    String? bookingId,
    int unreadCount = 0,
    List<Map<String, Object?>> messages = const [],
    int pageSize = 30,
  }) {
    thread[id] = [...messages];
    conversations = [
      ...conversations,
      {
        'id': id,
        'bookingId': bookingId,
        'lastMessage': messages.isEmpty ? null : messages.first,
        'unreadCount': unreadCount,
        'createdAt': '2026-12-01T10:00:00Z',
      },
    ];
    server
      ..on('GET /api/v1/conversations/$id/messages', (r) {
        final page = int.tryParse(r.uri.queryParameters['page'] ?? '0') ?? 0;
        final all = thread[id]!;
        final pages = all.isEmpty ? 0 : (all.length / pageSize).ceil();
        final slice = all.skip(page * pageSize).take(pageSize).toList();
        return jsonResponse(
          200,
          pageOf(slice, page: page, totalPages: pages, total: all.length),
        );
      })
      ..on('POST /api/v1/conversations/$id/read', (_) {
        reads.add(id);
        return jsonResponse(204, null);
      })
      ..on('POST /api/v1/conversations/$id/messages', (r) {
        final body = server.bodyOf(r);
        sent.add(body);
        if (sendBehavior.isNotEmpty) return sendBehavior.removeAt(0)(r);
        final message = messageJson(
          'sent${sent.length}',
          conversation: id,
          sender: me,
          senderName: 'Moi',
          type: body['messageType']! as String,
          content: body['content'] as String?,
          fileUrl: body['messageType'] == 'FILE'
              ? 'https://files.test/f'
              : null,
          scan: body['messageType'] == 'FILE' ? 'PENDING' : 'CLEAN',
          createdAt: '2026-12-02T12:0${sent.length}:00Z',
        );
        thread[id] = [message, ...thread[id]!];
        return jsonResponse(201, message);
      })
      ..on('POST /api/v1/conversations/$id/uploads/presign', (_) {
        presigns++;
        final key = 'chat/$id/file$presigns.png';
        return jsonResponse(200, {
          'uploadUrl': 'https://storage.test/yougc/$key?sig=$presigns',
          'method': 'PUT',
          'headers': {'Content-Type': 'image/png'},
          'storageKey': key,
          'expiresAt': '2026-12-02T13:00:00Z',
        });
      })
      ..on(
        'PUT https://storage.test/yougc/chat/$id/*',
        (_) => jsonResponse(200, null),
      );
  }
}
