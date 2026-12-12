import 'package:dio/dio.dart';

import 'agency_fixtures.dart';
import 'f2_fixtures.dart';
import 'fakes.dart';
import 'pump_yougc.dart';
import 'review_fixtures.dart';

/// Profil enrichi tel que le serveur le renvoie (chiffres et badges fournis
/// par lui : le test n'en calcule aucun).
Map<String, Object?> enrichmentJson({
  List<String> skills = const [],
  List<String> languages = const [],
  List<String> sectors = const [],
  String? video,
  int? turnaround,
  List<Map<String, Object?>> certifications = const [],
  List<Map<String, Object?>> caseStudies = const [],
  Map<String, Object?>? stats,
  List<String> badges = const [],
}) => {
  'skills': skills,
  'languages': languages,
  'sectors': sectors,
  'introVideoUrl': ?video,
  'turnaroundDays': ?turnaround,
  'certifications': certifications,
  'caseStudies': caseStudies,
  'stats':
      stats ??
      {
        'completedBookings': 0,
        'finishedBookings': 0,
        'respondedInvitations': 0,
      },
  'badges': badges,
};

Map<String, Object?> caseStudyJson(String id, String title) => {
  'id': id,
  'title': title,
  'clientName': 'Atlas',
  'challenge': 'Peu de notoriété',
  'solution': 'Série de vidéos',
  'result': '+40 % de ventes',
  'position': 0,
};

/// Backend du profil enrichi du créateur `c1`, avec état en mémoire.
class FakeEnrichmentBackend {
  new(this.server, {Map<String, Object?>? initial})
    : data = initial ?? enrichmentJson() {
    server
      ..on(
        'GET /api/v1/creators/c1/enrichment',
        (_) => readFailure ?? jsonResponse(200, data),
      )
      ..on('PUT /api/v1/creators/me/enrichment', (r) {
        final body = server.bodyOf(r);
        saved.add(body);
        if (writeFailure != null) return writeFailure!;
        data = {
          ...data,
          'skills': body['skills'] ?? [],
          'languages': body['languages'] ?? [],
          'sectors': body['sectors'] ?? [],
          'introVideoUrl': ?body['introVideoUrl'],
          'turnaroundDays': ?body['turnaroundDays'],
        };
        return jsonResponse(200, data);
      })
      ..on('POST /api/v1/creators/me/certifications', (r) {
        final body = server.bodyOf(r);
        if (writeFailure != null) return writeFailure!;
        final item = {'id': 'k${++seq}', ...body};
        data = {
          ...data,
          'certifications': [...(data['certifications']! as List), item],
        };
        return jsonResponse(201, item);
      })
      ..on('POST /api/v1/creators/me/case-studies', (r) {
        final body = server.bodyOf(r);
        if (writeFailure != null) return writeFailure!;
        final item = {'id': 's${++seq}', 'position': 0, ...body};
        data = {
          ...data,
          'caseStudies': [...(data['caseStudies']! as List), item],
        };
        return jsonResponse(201, item);
      });
    for (var i = 1; i <= 3; i++) {
      server
        ..on('DELETE /api/v1/creators/me/certifications/k$i', (_) {
          deleted.add('k$i');
          data = {
            ...data,
            'certifications': [
              for (final c in data['certifications']! as List)
                if ((c as Map)['id'] != 'k$i') c,
            ],
          };
          return jsonResponse(204, null);
        })
        ..on('DELETE /api/v1/creators/me/case-studies/s$i', (_) {
          deleted.add('s$i');
          data = {
            ...data,
            'caseStudies': [
              for (final c in data['caseStudies']! as List)
                if ((c as Map)['id'] != 's$i') c,
            ],
          };
          return jsonResponse(204, null);
        });
    }
  }

  final FakeServer server;
  Map<String, Object?> data;
  final saved = <Map<String, dynamic>>[];
  final deleted = <String>[];
  ResponseBody? readFailure;
  ResponseBody? writeFailure;
  int seq = 1;
}

/// Une marque qui consulte le profil du créateur `c1`.
(FakeServer, FakeEnrichmentBackend) brandEnrichment({
  Map<String, Object?>? initial,
}) {
  final (server, _) = brandAgency();
  FakeReviewBackend(server, reviews: []);
  return (server, FakeEnrichmentBackend(server, initial: initial));
}

/// Le créateur `c1` connecté, avec son profil enrichi.
(FakeServer, FakeEnrichmentBackend) creatorEnrichment({
  Map<String, Object?>? initial,
}) {
  final server = creatorServer();
  return (server, FakeEnrichmentBackend(server, initial: initial));
}
