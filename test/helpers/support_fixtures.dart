import 'package:dio/dio.dart';

import 'fakes.dart';
import 'pump_yougc.dart';

/// Support : tickets et fil de messages avec l'équipe, gardés en mémoire.
/// [staff] : le spectateur est l'équipe (ses messages sont « les miens »).
class FakeSupportBackend {
  new(this.server, {this.staff = false}) {
    server
      ..on('GET /api/v1/support/tickets', _list)
      ..on('GET /api/v1/admin/support/tickets', _list)
      ..on('POST /api/v1/support/tickets', (r) {
        final body = server.bodyOf(r);
        opened.add(body);
        final failure = openFailure;
        if (failure != null) return failure;
        final id = 't${tickets.length + 1}';
        tickets.add({
          'id': id,
          'category': body['category'],
          'status': 'OPEN',
          'subject': body['subject'],
          'bookingId': ?body['bookingId'],
          'createdAt': '2026-12-10T10:00:00Z',
          'lastMessageAt': '2026-12-10T10:00:00Z',
          'requesterEmail': ?(staff ? 'brand@example.com' : null),
        });
        messages[id] = [_message('m1', body['body']! as String, staff: false)];
        return jsonResponse(201, _detail(id));
      })
      ..on('GET http://api.test/api/v1/support/tickets/*', (r) {
        final id = r.uri.pathSegments.last;
        return _find(id) == null
            ? problem(404, 'RESOURCE_NOT_FOUND')
            : jsonResponse(200, _detail(id));
      })
      ..on('POST http://api.test/api/v1/support/tickets/*', (r) {
        final segments = r.uri.pathSegments;
        final action = segments.last;
        final id = segments[segments.length - 2];
        final ticket = _find(id);
        if (ticket == null) return problem(404, 'RESOURCE_NOT_FOUND');
        actions.add('$action:$id');
        final failure = actionFailure;
        if (failure != null) return failure;
        switch (action) {
          case 'messages':
            if (ticket['status'] == 'CLOSED') {
              return problem(409, 'SUPPORT_TICKET_CLOSED');
            }
            final text = server.bodyOf(r)['body']! as String;
            final list = messages[id]!;
            list.add(_message('m${list.length + 1}', text, staff: staff));
            ticket['status'] = staff ? 'ANSWERED' : 'OPEN';
          case 'close':
            ticket['status'] = 'CLOSED';
          case 'reopen':
            ticket['status'] = 'OPEN';
        }
        return jsonResponse(200, _detail(id));
      });
  }

  final FakeServer server;
  final bool staff;
  final List<Map<String, Object?>> tickets = [];
  final Map<String, List<Map<String, Object?>>> messages = {};
  final List<Map<String, dynamic>> opened = [];
  final List<String> actions = [];
  ResponseBody? openFailure;
  ResponseBody? actionFailure;

  /// Ajoute un ticket existant.
  void seed(
    String id,
    String subject, {
    String category = 'GENERAL',
    String status = 'OPEN',
    String? bookingId,
    List<Map<String, Object?>>? thread,
  }) {
    tickets.add({
      'id': id,
      'category': category,
      'status': status,
      'subject': subject,
      'bookingId': ?bookingId,
      'createdAt': '2026-12-09T10:00:00Z',
      'lastMessageAt': '2026-12-09T10:00:00Z',
      'requesterEmail': ?(staff ? 'brand@example.com' : null),
    });
    messages[id] = thread ?? [_message('m1', 'Bonjour', staff: false)];
  }

  Map<String, Object?> _message(
    String id,
    String body, {
    required bool staff,
  }) => {
    'id': id,
    'body': body,
    'staff': staff,
    'mine': staff == this.staff,
    'createdAt': '2026-12-10T10:00:00Z',
  };

  /// Message de l'équipe tel que le voit le spectateur.
  Map<String, Object?> teamMessage(String id, String body) =>
      _message(id, body, staff: true);

  Map<String, Object?>? _find(String id) =>
      tickets.where((t) => t['id'] == id).firstOrNull;

  Map<String, Object?> _detail(String id) {
    final ticket = _find(id)!;
    final open = ticket['status'] != 'CLOSED';
    return {
      'ticket': ticket,
      'messages': messages[id],
      'canReply': open,
      'canClose': open,
      'canReopen': !open && !staff,
    };
  }

  ResponseBody _list(RequestOptions r) {
    final status = r.uri.queryParameters['status'];
    final list = [
      for (final t in tickets)
        if (status == null || t['status'] == status) t,
    ];
    return jsonResponse(200, {
      'content': list,
      'page': 0,
      'size': 20,
      'totalElements': list.length,
      'totalPages': 1,
    });
  }
}

(FakeServer, FakeSupportBackend) brandSupport() {
  final server = serverFor('BRAND');
  return (server, FakeSupportBackend(server));
}

(FakeServer, FakeSupportBackend) adminSupport() {
  final server = serverFor('ADMIN');
  return (server, FakeSupportBackend(server, staff: true));
}
