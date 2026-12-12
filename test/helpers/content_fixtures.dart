import 'package:dio/dio.dart';

import 'fakes.dart';
import 'pump_yougc.dart';

/// Page de contenu telle que le serveur la renvoie.
Map<String, Object?> contentJson(
  String kind,
  String slug,
  String language,
  String title, {
  String body = '## Section\n\nUn paragraphe.\n\n- un point',
  String? summary,
  String? category,
  int order = 100,
  bool published = true,
}) => {
  'id': '$kind-$slug-$language',
  'kind': kind,
  'slug': slug,
  'language': language,
  'title': title,
  'summary': ?summary,
  'body': body,
  'category': ?category,
  'sortOrder': order,
  'published': published,
  'publishedAt': '2026-12-01T10:00:00Z',
  'updatedAt': '2026-12-01T10:00:00Z',
};

/// Contenu public et administration, avec le repli de langue du serveur
/// (langue demandée, sinon français) gardé en mémoire.
class FakeContentBackend {
  new(this.server) {
    server
      ..on('GET /api/v1/content/pages', (r) {
        final kind = r.uri.queryParameters['kind'];
        final lang = r.uri.queryParameters['language'] ?? 'fr';
        final bySlug = <String, Map<String, Object?>>{};
        for (final p in pages) {
          if (p['kind'] == kind &&
              p['published'] == true &&
              p['language'] == 'fr') {
            bySlug[p['slug']! as String] = p;
          }
        }
        for (final p in pages) {
          if (p['kind'] == kind &&
              p['published'] == true &&
              p['language'] == lang) {
            bySlug[p['slug']! as String] = p;
          }
        }
        return jsonResponse(200, [
          for (final p in bySlug.values)
            {...p}
              ..remove('body')
              ..remove('published')
              ..remove('updatedAt'),
        ]);
      })
      ..on('GET http://api.test/api/v1/content/pages/*', (r) {
        listReads++;
        final parts = r.uri.pathSegments;
        final kind = parts[parts.length - 2];
        final slug = parts.last;
        final lang = r.uri.queryParameters['language'] ?? 'fr';
        Map<String, Object?>? find(String l) => pages
            .where(
              (p) =>
                  p['kind'] == kind &&
                  p['slug'] == slug &&
                  p['language'] == l &&
                  p['published'] == true,
            )
            .firstOrNull;
        final page = find(lang) ?? find('fr');
        return page == null
            ? problem(404, 'RESOURCE_NOT_FOUND')
            : jsonResponse(200, page);
      })
      ..on('GET /api/v1/admin/content/pages', (_) => jsonResponse(200, pages))
      ..on('POST /api/v1/admin/content/pages', (r) {
        final body = server.bodyOf(r);
        created.add(body);
        final failure = writeFailure;
        if (failure != null) return failure;
        final page = contentJson(
          body['kind']! as String,
          body['slug']! as String,
          body['language']! as String,
          body['title']! as String,
          body: body['body']! as String,
          published: (body['published'] as bool?) ?? true,
        );
        pages.add(page);
        return jsonResponse(201, page);
      });
    for (final p in pages.toList()) {
      _registerWrites(p['id']! as String);
    }
  }

  final FakeServer server;
  final List<Map<String, Object?>> pages = [
    contentJson('LEGAL', 'TERMS', 'fr', 'Conditions d’utilisation'),
    contentJson('LEGAL', 'PRIVACY', 'fr', 'Politique de confidentialité'),
    contentJson(
      'FAQ',
      'how-escrow-works',
      'fr',
      'Comment fonctionne le séquestre ?',
      body: 'Les fonds restent bloqués jusqu’à la validation.',
      category: 'PAYMENT',
    ),
    contentJson(
      'FAQ',
      'get-verified',
      'fr',
      'Comment être vérifié ?',
      body: 'Envoyez vos justificatifs.',
      category: 'CREATORS',
    ),
    contentJson(
      'ARTICLE',
      'write-a-good-brief',
      'fr',
      'Écrire un bon brief',
      summary: 'Les cinq éléments d’un brief clair.',
    ),
    contentJson(
      'ARTICLE',
      'write-a-good-brief',
      'en',
      'Write a good brief',
      summary: 'The five parts of a clear brief.',
    ),
    contentJson(
      'ROLE_PAGE',
      'PHOTOGRAPHER',
      'fr',
      'Photographe',
      summary: 'Des images qui vendent.',
    ),
  ];

  final List<Map<String, dynamic>> created = [];
  final List<Map<String, dynamic>> updated = [];
  final List<String> deleted = [];
  ResponseBody? writeFailure;
  int listReads = 0;

  void _registerWrites(String id) {
    server
      ..on('PUT /api/v1/admin/content/pages/$id', (r) {
        final body = server.bodyOf(r);
        updated.add(body);
        final failure = writeFailure;
        if (failure != null) return failure;
        final page = pages.firstWhere((p) => p['id'] == id)
          ..['title'] = body['title']
          ..['body'] = body['body']
          ..['published'] = body['published'];
        return jsonResponse(200, page);
      })
      ..on('DELETE /api/v1/admin/content/pages/$id', (_) {
        deleted.add(id);
        pages.removeWhere((p) => p['id'] == id);
        return jsonResponse(204, null);
      });
  }
}

/// Visiteur sans compte.
(FakeServer, FakeContentBackend) visitorContent() {
  final server = serverFor('BRAND');
  return (server, FakeContentBackend(server));
}

(FakeServer, FakeContentBackend) adminContent() {
  final server = serverFor('ADMIN');
  return (server, FakeContentBackend(server));
}
