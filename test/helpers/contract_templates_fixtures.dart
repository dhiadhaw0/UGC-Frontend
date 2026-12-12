import 'package:dio/dio.dart';

import 'fakes.dart';
import 'pump_yougc.dart';

/// Modèles de contrat (administration) avec état en mémoire. Reproduit les
/// règles du serveur : variable inconnue = 422, code + langue déjà pris = 409.
class FakeTemplatesBackend {
  new(this.server) {
    server
      ..on(
        'GET /api/v1/admin/contract-templates',
        (_) => jsonResponse(200, [for (final t in templates) _view(t)]),
      )
      ..on('POST /api/v1/admin/contract-templates', (r) {
        final body = server.bodyOf(r);
        calls.add(('create', body));
        final failure = _check(body, null);
        if (failure != null) return failure;
        templates.add({'id': 't${++seq}', ...body});
        return jsonResponse(201, _view(templates.last));
      });
    for (var n = 1; n <= 6; n++) {
      final id = 't$n';
      server
        ..on('PUT /api/v1/admin/contract-templates/$id', (r) {
          final body = server.bodyOf(r);
          calls.add(('update', {'id': id, ...body}));
          final failure = _check(body, id);
          if (failure != null) return failure;
          final i = templates.indexWhere((t) => t['id'] == id);
          templates[i] = {...templates[i], ...body};
          return jsonResponse(200, _view(templates[i]));
        })
        ..on('DELETE /api/v1/admin/contract-templates/$id', (_) {
          calls.add(('delete', {'id': id}));
          templates.removeWhere((t) => t['id'] == id);
          return jsonResponse(204, null);
        });
    }
  }

  final FakeServer server;
  final templates = <Map<String, Object?>>[];
  final calls = <(String, Map<String, dynamic>)>[];
  int seq = 0;

  static const _known = {
    'BRAND_NAME',
    'CREATOR_NAME',
    'BOOKING_TITLE',
    'USAGE_SCOPES',
    'TERRITORY',
    'USAGE_DURATION',
    'EXCLUSIVITY',
    'FEE',
    'DATE',
  };

  ResponseBody? _check(Map<String, dynamic> body, String? selfId) {
    final text = body['body'] as String;
    final unknown = RegExp(r'\{\{\s*([A-Z_]+)\s*\}\}')
        .allMatches(text)
        .map((m) => m.group(1)!)
        .where((v) => !_known.contains(v));
    if (unknown.isNotEmpty) return problem(422, 'TEMPLATE_UNKNOWN_VARIABLE');
    final taken = templates.any(
      (t) =>
          t['id'] != selfId &&
          t['code'] == body['code'] &&
          t['language'] == body['language'],
    );
    return taken ? problem(409, 'TEMPLATE_ALREADY_EXISTS') : null;
  }

  Map<String, Object?> _view(Map<String, Object?> t) => {
    'id': t['id'],
    'code': t['code'],
    'language': t['language'],
    'title': t['title'],
    'body': t['body'],
    'active': t['active'] ?? true,
  };

  void seed(
    String title, {
    String code = 'USAGE_RIGHTS',
    String language = 'fr',
    bool active = true,
  }) {
    templates.add({
      'id': 't${++seq}',
      'code': code,
      'language': language,
      'title': title,
      'body': 'Contrat entre {{BRAND_NAME}} et {{CREATOR_NAME}} pour {{BOOKING_TITLE}}.',
      'active': active,
    });
  }
}
