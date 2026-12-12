import 'package:dio/dio.dart';

import 'f2_fixtures.dart';
import 'f4_fixtures.dart';
import 'fakes.dart';
import 'pump_yougc.dart';

/// Backend du tableau de projet de la réservation `bk1`, avec état en mémoire.
/// Équipe : Léa (`c1`) et Sam (`c2`), tous deux acceptés.
class FakeProjectBackend {
  new(this.server, {this.open = true}) {
    server
      ..on('GET /api/v1/bookings/bk1', (_) {
        return jsonResponse(
          200,
          bookingJson(
            'bk1',
            status: 'CONFIRMED',
            members: [
              memberJson('m1', invite: 'ACCEPTED'),
              memberJson(
                'm2',
                creatorId: 'c2',
                name: 'Sam Roux',
                role: 'VIDEOGRAPHER',
                invite: 'ACCEPTED',
              ),
            ],
          ),
        );
      })
      ..on(
        'GET /api/v1/bookings/bk1/project',
        (_) => boardFailure ?? jsonResponse(200, _board()),
      )
      ..on('POST /api/v1/bookings/bk1/project/milestones', (r) {
        final body = server.bodyOf(r);
        calls.add(('createMilestone', body));
        if (writeFailure != null) return writeFailure!;
        final id = 'm${++milestoneSeq}';
        milestones.add({
          'id': id,
          'title': body['title'],
          'description': body['description'],
          'dueDate': body['dueDate'],
          'status': 'PLANNED',
        });
        return jsonResponse(201, milestones.last);
      })
      ..on('POST /api/v1/bookings/bk1/project/tasks', (r) {
        final body = server.bodyOf(r);
        calls.add(('createTask', body));
        if (writeFailure != null) return writeFailure!;
        final assignee = body['assigneeCreatorId'] as String?;
        tasks.add({
          'id': 't${++taskSeq}',
          'title': body['title'],
          'milestoneId': body['milestoneId'],
          'assigneeCreatorId': assignee,
          'assigneeName': assignee == null
              ? null
              : (assignee == 'c1' ? 'Léa Martin' : 'Sam Roux'),
          'status': 'TODO',
        });
        return jsonResponse(201, tasks.last);
      });
    for (var n = 1; n <= 6; n++) {
      final m = 'm$n';
      final t = 't$n';
      final base = 'bk1/project/milestones/$m';
      server
        ..on(
          'POST /api/v1/bookings/$base/start',
          (_) => _transition(m, 'IN_PROGRESS'),
        )
        ..on('POST /api/v1/bookings/$base/submit', (r) {
          calls.add(('submit', server.bodyOf(r)));
          _event(
            m,
            'SUBMITTED',
            server.bodyOf(r)['message'] as String?,
            'Léa Martin',
          );
          return _transition(m, 'SUBMITTED');
        })
        ..on('POST /api/v1/bookings/$base/approve', (r) {
          calls.add(('approve', server.bodyOf(r)));
          _event(m, 'APPROVED', server.bodyOf(r)['message'] as String?, 'Acme');
          return _transition(m, 'APPROVED');
        })
        ..on('POST /api/v1/bookings/$base/request-changes', (r) {
          final message = server.bodyOf(r)['message'] as String;
          calls.add(('requestChanges', {'message': message}));
          _event(m, 'CHANGES_REQUESTED', message, 'Acme');
          return _transition(m, 'CHANGES_REQUESTED');
        })
        ..on('POST /api/v1/bookings/$base/comments', (r) {
          final message = server.bodyOf(r)['message'] as String;
          calls.add(('comment', {'message': message}));
          _event(m, 'COMMENT', message, 'Acme');
          return jsonResponse(201, events[m]!.last);
        })
        ..on(
          'GET /api/v1/bookings/$base/events',
          (_) => jsonResponse(200, events[m] ?? []),
        )
        ..on('PUT /api/v1/bookings/$base', (r) {
          final body = server.bodyOf(r);
          calls.add(('updateMilestone', body));
          final i = milestones.indexWhere((e) => e['id'] == m);
          milestones[i] = {...milestones[i], ...body};
          return jsonResponse(200, milestones[i]);
        })
        ..on('DELETE /api/v1/bookings/$base', (_) {
          calls.add(('deleteMilestone', {'id': m}));
          milestones.removeWhere((e) => e['id'] == m);
          return jsonResponse(204, null);
        })
        ..on('POST /api/v1/bookings/bk1/project/tasks/$t/status', (r) {
          final status = server.bodyOf(r)['status'] as String;
          calls.add(('taskStatus', {'id': t, 'status': status}));
          final i = tasks.indexWhere((e) => e['id'] == t);
          tasks[i] = {...tasks[i], 'status': status};
          return jsonResponse(200, tasks[i]);
        })
        ..on('DELETE /api/v1/bookings/bk1/project/tasks/$t', (_) {
          calls.add(('deleteTask', {'id': t}));
          tasks.removeWhere((e) => e['id'] == t);
          return jsonResponse(204, null);
        });
    }
  }

  final FakeServer server;
  bool open;

  /// Ce que le serveur répond à « puis-je supprimer cette tâche ? ».
  bool tasksDeletable = true;
  final milestones = <Map<String, Object?>>[];
  final tasks = <Map<String, Object?>>[];
  final events = <String, List<Map<String, Object?>>>{};
  final calls = <(String, Map<String, dynamic>)>[];
  ResponseBody? boardFailure;
  ResponseBody? writeFailure;
  int milestoneSeq = 0;
  int taskSeq = 0;
  int eventSeq = 0;

  Map<String, Object?> _board() => {
    'bookingId': 'bk1',
    'open': open,
    'milestones': [
      for (final m in milestones)
        {
          ...m,
          'taskCount': tasks.where((t) => t['milestoneId'] == m['id']).length,
          'doneTaskCount': tasks
              .where(
                (t) => t['milestoneId'] == m['id'] && t['status'] == 'DONE',
              )
              .length,
          'eventCount': (events[m['id']] ?? []).length,
        },
    ],
    'tasks': [
      for (final t in tasks) {...t, 'canDelete': tasksDeletable},
    ],
  };

  ResponseBody _transition(String id, String status) {
    if (writeFailure != null) return writeFailure!;
    final i = milestones.indexWhere((e) => e['id'] == id);
    milestones[i] = {...milestones[i], 'status': status};
    return jsonResponse(200, milestones[i]);
  }

  void _event(String id, String kind, String? message, String author) {
    (events[id] ??= []).add({
      'id': 'e${++eventSeq}',
      'kind': kind,
      'message': message,
      'authorName': author,
      'authorRole': author == 'Acme' ? 'BRAND' : 'CREATOR',
      'createdAt': '2026-12-12T10:00:00Z',
    });
  }

  /// Un jalon déjà présent côté serveur.
  void seedMilestone(String title, {String status = 'PLANNED', String? due}) {
    milestones.add({
      'id': 'm${++milestoneSeq}',
      'title': title,
      'status': status,
      'dueDate': due,
    });
  }

  void seedTask(
    String title, {
    String? milestoneId,
    String? assignee,
    String status = 'TODO',
  }) {
    tasks.add({
      'id': 't${++taskSeq}',
      'title': title,
      'milestoneId': milestoneId,
      'assigneeCreatorId': assignee,
      'assigneeName': assignee == null ? null : 'Léa Martin',
      'status': status,
    });
  }
}

/// La marque connectée, avec le tableau de projet.
(FakeServer, FakeProjectBackend) brandProject({bool open = true}) {
  final server = brandServer();
  return (server, FakeProjectBackend(server, open: open));
}

/// Un créateur de l'équipe connecté, avec le tableau de projet.
(FakeServer, FakeProjectBackend) creatorProject({bool open = true}) {
  final server = creatorServer();
  return (server, FakeProjectBackend(server, open: open));
}
