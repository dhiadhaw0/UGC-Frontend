import 'package:dio/dio.dart';

import 'content_fixtures.dart';
import 'fakes.dart';
import 'pump_yougc.dart';

/// Chiffres de confiance tels que le serveur les renvoie (une valeur à zéro
/// est omise).
Map<String, Object?> statsJson({
  int? creators = 128,
  int? projects = 342,
  List<(String, num)> funds = const [('EUR', 48250)],
}) => {
  'verifiedCreators': ?creators,
  'deliveredProjects': ?projects,
  'securedFunds': [
    for (final (currency, amount) in funds)
      {'currency': currency, 'amount': amount},
  ],
};

/// Témoignage tel que le serveur le renvoie (vue publique + champs admin).
Map<String, Object?> testimonialJson(
  String id,
  String author, {
  String quote = 'Une équipe trouvée en une journée.',
  String? label = 'Responsable marketing, Atelier Noor',
  String kind = 'BRAND',
  String language = 'fr',
  String? photo,
  bool consent = true,
  bool published = true,
  int order = 100,
}) => {
  'id': id,
  'language': language,
  'kind': kind,
  'authorName': author,
  'authorLabel': ?label,
  'quote': quote,
  'photoUrl': ?photo,
  'consentConfirmed': consent,
  'published': published,
  'sortOrder': order,
  'updatedAt': '2026-12-01T10:00:00Z',
};

/// Accueil public : chiffres de confiance et témoignages (lecture publique,
/// saisie par l'admin), avec le repli de langue du serveur.
class FakeLandingBackend {
  new(this.server, {this.stats, List<Map<String, Object?>>? testimonials}) {
    this.testimonials.addAll(testimonials ?? const []);
    final s = stats;
    if (s != null) {
      server.on('GET /api/v1/content/stats', (_) => jsonResponse(200, s));
    }
    server
      ..on('GET /api/v1/content/testimonials', (r) {
        final lang = r.uri.queryParameters['language'] ?? 'fr';
        List<Map<String, Object?>> pick(String l) => [
          for (final t in this.testimonials)
            if (t['published'] == true && t['language'] == l) t,
        ];
        final list = pick(lang).isNotEmpty ? pick(lang) : pick('fr');
        return jsonResponse(200, [
          for (final t in list)
            {...t}
              ..remove('consentConfirmed')
              ..remove('published')
              ..remove('sortOrder')
              ..remove('updatedAt'),
        ]);
      })
      ..on(
        'GET /api/v1/admin/content/testimonials',
        (_) => jsonResponse(200, this.testimonials),
      )
      ..on('POST /api/v1/admin/content/testimonials', (r) {
        final body = server.bodyOf(r);
        created.add(body);
        final failure = writeFailure;
        if (failure != null) return failure;
        final t = testimonialJson(
          't${this.testimonials.length + 1}',
          body['authorName']! as String,
          quote: body['quote']! as String,
          label: body['authorLabel'] as String?,
          kind: body['kind']! as String,
          language: body['language']! as String,
          photo: body['photoUrl'] as String?,
          consent: (body['consentConfirmed'] as bool?) ?? false,
          published: (body['published'] as bool?) ?? false,
        );
        this.testimonials.add(t);
        _registerWrites(t['id']! as String);
        return jsonResponse(201, t);
      });
    for (final t in this.testimonials.toList()) {
      _registerWrites(t['id']! as String);
    }
  }

  final FakeServer server;
  final Map<String, Object?>? stats;
  final List<Map<String, Object?>> testimonials = [];
  final List<Map<String, dynamic>> created = [];
  final List<Map<String, dynamic>> updated = [];
  final List<String> deleted = [];
  ResponseBody? writeFailure;

  void _registerWrites(String id) {
    server
      ..on('PUT /api/v1/admin/content/testimonials/$id', (r) {
        final body = server.bodyOf(r);
        updated.add(body);
        final failure = writeFailure;
        if (failure != null) return failure;
        final t = testimonials.firstWhere((x) => x['id'] == id)
          ..['quote'] = body['quote']
          ..['published'] = body['published']
          ..['consentConfirmed'] = body['consentConfirmed'];
        return jsonResponse(200, t);
      })
      ..on('DELETE /api/v1/admin/content/testimonials/$id', (_) {
        deleted.add(id);
        testimonials.removeWhere((x) => x['id'] == id);
        return jsonResponse(204, null);
      });
  }
}

/// Visiteur sans compte, avec l'accueil complet.
(FakeServer, FakeContentBackend, FakeLandingBackend) landingVisitor({
  Map<String, Object?>? stats,
  List<Map<String, Object?>>? testimonials,
}) {
  final (server, content) = visitorContent();
  return (
    server,
    content,
    FakeLandingBackend(server, stats: stats, testimonials: testimonials),
  );
}

/// Administrateur, avec la gestion des témoignages.
(FakeServer, FakeLandingBackend) adminLanding({
  List<Map<String, Object?>>? testimonials,
}) {
  final (server, _) = adminContent();
  return (server, FakeLandingBackend(server, testimonials: testimonials));
}
