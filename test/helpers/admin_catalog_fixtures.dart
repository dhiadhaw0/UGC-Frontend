import 'package:dio/dio.dart';

import 'fakes.dart';
import 'pump_yougc.dart';

/// Catalogue en écriture et lecture des paramètres : état en mémoire, mêmes
/// refus que le serveur sur les cas testés (nom pris, campagne en BUILD,
/// chevauchement de budgets).
class FakeAdminCatalogBackend {
  new(this.server) {
    server
      ..on('GET /api/v1/rate-ranges', (_) => jsonResponse(200, <Object?>[]))
      ..on('GET /api/v1/admin/settings', (_) => jsonResponse(200, settings))
      ..on('PUT /api/v1/admin/settings/platform_fee_percent', (r) {
        final body = server.bodyOf(r);
        settingWrites.add(body);
        settings.firstWhere(
          (s) => s['key'] == 'platform_fee_percent',
        )['value'] = body['value'];
        return jsonResponse(200, {
          'key': 'platform_fee_percent',
          'value': body['value'],
        });
      })
      ..on(
        'GET /api/v1/admin/production-types',
        (_) => jsonResponse(200, types),
      )
      ..on('POST /api/v1/admin/production-types', (r) {
        final body = server.bodyOf(r);
        typeWrites.add(body);
        final failure = _check(body, null);
        if (failure != null) return failure;
        final view = _view('t${types.length + 1}', body);
        types.add(view);
        return jsonResponse(201, view);
      })
      ..on('PUT /api/v1/admin/production-types/t1', (r) {
        final body = server.bodyOf(r);
        typeWrites.add({'id': 't1', ...body});
        final failure = _check(body, 't1');
        if (failure != null) return failure;
        types[0] = _view('t1', body, campaign: types[0]['campaign']! as bool);
        return jsonResponse(200, types[0]);
      })
      ..on('GET /api/v1/admin/campaign-sizes', (_) => jsonResponse(200, sizes))
      ..on('PUT /api/v1/admin/campaign-sizes/s1', (r) {
        final body = server.bodyOf(r);
        sizeWrites.add(body);
        if ((body['maxBudget']! as num) > 3000) {
          return problem(422, 'CAMPAIGN_SIZE_OVERLAP');
        }
        sizes[0] = {'id': 's1', 'size': 'S', ...body};
        return jsonResponse(200, sizes[0]);
      });
  }

  final FakeServer server;
  final List<Map<String, dynamic>> settingWrites = [];
  final List<Map<String, dynamic>> typeWrites = [];
  final List<Map<String, dynamic>> sizeWrites = [];

  final List<Map<String, Object?>> settings = [
    {
      'key': 'platform_fee_percent',
      'value': '10',
      'description': 'Commission',
      'updatedAt': '2026-12-01T10:00:00Z',
    },
    {
      'key': 'ugc_min_creators',
      'value': '3',
      'description': 'Minimum',
      'updatedAt': '2026-12-01T10:00:00Z',
    },
  ];

  final List<Map<String, Object?>> types = [
    {
      'id': 't1',
      'name': 'Portrait',
      'category': 'PHOTO_PRODUCTION',
      'complexity': 'SIMPLE',
      'description': 'Portraits',
      'campaign': false,
      'active': true,
      'bookingModes': ['BUILD', 'SUGGEST'],
      'defaultRoles': [
        {'role': 'PHOTOGRAPHER', 'required': true, 'quantity': 1},
      ],
    },
    {
      'id': 't2',
      'name': 'Campagne signature',
      'category': 'CAMPAIGN_PRODUCTION',
      'complexity': 'ADVANCED',
      'campaign': true,
      'active': false,
      'bookingModes': ['SUGGEST'],
      'defaultRoles': [
        {'role': 'PHOTOGRAPHER', 'required': true, 'quantity': 2},
      ],
    },
  ];

  final List<Map<String, Object?>> sizes = [
    {
      'id': 's1',
      'size': 'S',
      'minBudget': 1000,
      'maxBudget': 2500,
      'minPhotos': 5,
      'maxPhotos': 10,
      'minVideos': 0,
      'maxVideos': 1,
      'description': 'Petite campagne',
      'currency': 'EUR',
      'roles': [
        {'role': 'PHOTOGRAPHER', 'quantity': 1},
      ],
    },
  ];

  ResponseBody? _check(Map<String, dynamic> body, String? self) {
    final name = (body['name']! as String).toLowerCase();
    if (types.any(
      (t) => t['id'] != self && (t['name']! as String).toLowerCase() == name,
    )) {
      return problem(409, 'PRODUCTION_TYPE_NAME_TAKEN');
    }
    final modes = (body['bookingModes']! as List).cast<String>();
    if (body['category'] == 'CAMPAIGN_PRODUCTION' && modes.contains('BUILD')) {
      return problem(422, 'PRODUCTION_TYPE_CAMPAIGN_MODE');
    }
    return null;
  }

  Map<String, Object?> _view(
    String id,
    Map<String, dynamic> body, {
    bool? campaign,
  }) => {
    'id': id,
    'name': body['name'],
    'category': body['category'],
    'complexity': body['complexity'],
    'description': body['description'],
    'campaign': campaign ?? body['category'] == 'CAMPAIGN_PRODUCTION',
    'active': body['active'],
    'bookingModes': body['bookingModes'],
    'defaultRoles': body['defaultRoles'],
  };
}

(FakeServer, FakeAdminCatalogBackend) adminCatalog() {
  final server = serverFor('ADMIN');
  return (server, FakeAdminCatalogBackend(server));
}
