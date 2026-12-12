import 'dart:typed_data';

import 'package:dio/dio.dart';

import 'f2_fixtures.dart';
import 'f4_fixtures.dart';
import 'fakes.dart';
import 'pump_yougc.dart';

/// Backend des rendez-vous et du calendrier de la réservation `bk1`, avec état
/// en mémoire. Équipe : Léa (`c1`) et Sam (`c2`), acceptés.
class FakeMeetingsBackend {
  new(this.server) {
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
        'GET /api/v1/bookings/bk1/project/meetings',
        (_) =>
            listFailure ??
            jsonResponse(200, [for (final m in meetings) _view(m)]),
      )
      ..on('POST /api/v1/bookings/bk1/project/meetings', (r) {
        final body = server.bodyOf(r);
        calls.add(('create', body));
        if (writeFailure != null) return writeFailure!;
        final m = FakeMeeting('mt${++seq}', body);
        meetings.add(m);
        return jsonResponse(201, _view(m));
      })
      ..on('GET /api/v1/bookings/bk1/project/calendar', (r) {
        calendarRequests.add(r.uri.queryParameters);
        return calendarFailure ?? jsonResponse(200, calendarItems);
      })
      ..on('GET /api/v1/calendar', (r) {
        calendarRequests.add({'all': 'true', ...r.uri.queryParameters});
        return jsonResponse(200, calendarItems);
      });
    for (var n = 1; n <= 4; n++) {
      final id = 'mt$n';
      final base = 'bk1/project/meetings/$id';
      server
        ..on('PUT /api/v1/bookings/$base', (r) {
          final body = server.bodyOf(r);
          calls.add(('update', body));
          final m = _find(id)!..body = body;
          return jsonResponse(200, _view(m));
        })
        ..on('POST /api/v1/bookings/$base/cancel', (_) {
          calls.add(('cancel', {'id': id}));
          final m = _find(id)!..cancelled = true;
          return jsonResponse(200, _view(m));
        })
        ..on('POST /api/v1/bookings/$base/respond', (r) {
          final accept = server.bodyOf(r)['accept'] as bool;
          calls.add(('respond', {'id': id, 'accept': accept}));
          final m = _find(id)!..myResponse = accept ? 'ACCEPTED' : 'DECLINED';
          return jsonResponse(200, _view(m));
        })
        ..on('GET /api/v1/bookings/$base/ics', (_) {
          icsDownloads++;
          return ResponseBody.fromBytes(
            Uint8List.fromList(
              'BEGIN:VCALENDAR\r\nEND:VCALENDAR\r\n'.codeUnits,
            ),
            200,
            headers: {
              Headers.contentTypeHeader: ['text/calendar'],
            },
          );
        });
    }
  }

  final FakeServer server;
  final meetings = <FakeMeeting>[];
  final calls = <(String, Map<String, dynamic>)>[];
  final calendarRequests = <Map<String, String>>[];
  List<Map<String, Object?>> calendarItems = [];
  ResponseBody? listFailure;
  ResponseBody? writeFailure;
  ResponseBody? calendarFailure;
  int seq = 0;
  int icsDownloads = 0;

  FakeMeeting? _find(String id) =>
      meetings.where((m) => m.id == id).firstOrNull;

  /// Un rendez-vous déjà présent côté serveur, [inHours] heures d'ici.
  FakeMeeting seed(
    String title, {
    int inHours = 5,
    bool manageable = true,
    String myResponse = 'INVITED',
  }) {
    final start = DateTime.now().toUtc().add(Duration(hours: inHours));
    final m =
        FakeMeeting('mt${++seq}', {
            'title': title,
            'startsAt': start.toIso8601String(),
            'durationMinutes': 45,
            'creatorIds': ['c1'],
          })
          ..manageable = manageable
          ..myResponse = myResponse;
    meetings.add(m);
    return m;
  }

  Map<String, Object?> _view(FakeMeeting m) {
    final start = DateTime.parse(m.body['startsAt'] as String).toUtc();
    return {
      'id': m.id,
      'bookingId': 'bk1',
      'title': m.body['title'],
      'description': m.body['description'],
      'startsAt': start.toIso8601String(),
      'endsAt': start
          .add(Duration(minutes: m.body['durationMinutes'] as int))
          .toIso8601String(),
      'durationMinutes': m.body['durationMinutes'],
      'meetingUrl': m.body['meetingUrl'] ?? 'https://meet.jit.si/yougc-abc',
      'status': m.cancelled ? 'CANCELLED' : 'SCHEDULED',
      'organizerName': 'Acme',
      'organizerRole': 'BRAND',
      'attendees': [
        {'name': 'Acme', 'role': 'BRAND', 'response': 'ACCEPTED', 'you': false},
        {
          'name': 'Léa Martin',
          'role': 'CREATOR',
          'response': m.myResponse,
          'you': true,
        },
      ],
      'myResponse': m.myResponse,
      'conflicts': m.conflicts,
      'canManage': m.manageable && !m.cancelled,
      'createdAt': '2026-12-12T09:00:00Z',
    };
  }
}

class FakeMeeting {
  new(this.id, this.body);

  final String id;
  Map<String, dynamic> body;
  bool cancelled = false;
  bool manageable = true;
  String myResponse = 'INVITED';

  /// Invités déjà pris à cette heure (avertissement du serveur).
  List<String> conflicts = const [];
}

/// Une ligne de calendrier telle que le serveur la renvoie.
Map<String, Object?> calendarItem(
  String kind,
  String title,
  String date, {
  String? startsAt,
  int? minutes,
  String id = 'x1',
}) => {
  'kind': kind,
  'id': id,
  'bookingId': 'bk1',
  'bookingTitle': 'Shooting lookbook',
  'title': title,
  'date': date,
  'startsAt': startsAt,
  'durationMinutes': minutes,
  'allDay': startsAt == null,
  'status': 'SCHEDULED',
};

/// La marque connectée, avec les rendez-vous du projet.
(FakeServer, FakeMeetingsBackend) brandMeetings() {
  final server = brandServer();
  return (server, FakeMeetingsBackend(server));
}

/// Un créateur de l'équipe connecté, avec les rendez-vous du projet.
(FakeServer, FakeMeetingsBackend) creatorMeetings() {
  final server = creatorServer();
  return (server, FakeMeetingsBackend(server));
}
