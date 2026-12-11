import 'dart:async';

import 'package:dio/dio.dart';
import 'package:yougc/core/api/date_query_interceptor.dart';

import 'f2_fixtures.dart';
import 'fakes.dart';
import 'pump_yougc.dart';

/// Types de production du parcours F3 : une production classique (tous les
/// modes) et une campagne (suggestions seulement).
List<Map<String, Object?>> f3Types() => [
  {
    'id': 't1',
    'name': 'Shooting mode',
    'category': 'PHOTO_PRODUCTION',
    'complexity': 'STANDARD',
    'campaign': false,
    'active': true,
    'bookingModes': ['SUGGEST', 'BUILD', 'CURATED'],
    'defaultRoles': [
      {'role': 'PHOTOGRAPHER', 'required': true, 'quantity': 1},
    ],
  },
  {
    'id': 't2',
    'name': 'Campagne 360',
    'category': 'CAMPAIGN_PRODUCTION',
    'complexity': 'ADVANCED',
    'campaign': true,
    'active': true,
    'bookingModes': ['SUGGEST'],
    'defaultRoles': <Object?>[],
  },
];

/// Tarifs « serveur » des créateurs du panier (le front n'additionne rien).
const Map<String, num> _rates = {'c0': 100, 'c1': 200.5, 'c2': 300};

Map<String, Object?> teamJson(
  String id,
  String tier,
  num total, {
  String status = 'PENDING',
  String generatedBy = 'RULES',
  String? name,
  List<Map<String, Object?>>? members,
}) => {
  'id': id,
  'briefId': 'b1',
  'name': name ?? 'Équipe $tier',
  'description': 'Description serveur',
  'totalCost': total,
  'currency': 'EUR',
  'budgetTier': tier,
  'status': status,
  'generatedBy': generatedBy,
  'score': 0.8,
  'members':
      members ??
      [
        {
          'creatorId': 'c0',
          'displayName': 'Créateur 0',
          'role': 'PHOTOGRAPHER',
          'rate': total,
          'ratingAvg': 4.5,
          'ratingCount': 3,
        },
      ],
};

/// Simule le backend du Smart Brief, des propositions et du booking : un seul
/// brief `b1`, ses validations (422 par champ), son matching et l'idempotence.
class FakeBriefBackend {
  new({this.minBudget = 1200}) {
    server = brandServer()
      ..on('GET /api/v1/production-types', (_) => jsonResponse(200, f3Types()))
      ..on('POST /api/v1/briefs', _create)
      ..on('PUT /api/v1/briefs/b1', _update)
      ..on('POST /api/v1/briefs/b1/submit', _submit)
      ..on('GET /api/v1/briefs/b1', (_) => jsonResponse(200, brief))
      ..on('GET /api/v1/briefs', (_) => jsonResponse(200, _list()))
      ..on(
        'GET /api/v1/briefs/b1/suggested-teams',
        (_) => jsonResponse(200, teams),
      )
      ..on(
        'GET /api/v1/briefs/b1/campaign-proposals',
        (_) => jsonResponse(200, proposals),
      )
      ..on('POST /api/v1/briefs/b1/team', _basket)
      ..on('POST /api/v1/bookings', _createBooking)
      ..on('GET /api/v1/bookings/bk1', (_) => jsonResponse(200, bookingJson()));
    for (final id in ['t1', 't2', 't3', 't9']) {
      server.on('POST /api/v1/briefs/b1/suggested-teams/$id/select', (_) {
        selects.add(id);
        if (selectResponse != null) return selectResponse!;
        for (final t in teams) {
          t['status'] = t['id'] == id ? 'ACCEPTED' : 'REJECTED';
        }
        return jsonResponse(200, teams.firstWhere((t) => t['id'] == id));
      });
    }
    for (final id in ['p1', 'p2']) {
      server.on('POST /api/v1/briefs/b1/campaign-proposals/$id/select', (_) {
        selects.add(id);
        for (final p in proposals) {
          p['status'] = p['id'] == id ? 'ACCEPTED' : 'REJECTED';
        }
        return jsonResponse(200, proposals.firstWhere((p) => p['id'] == id));
      });
    }
  }

  late final FakeServer server;

  /// Budget minimal d'une production classique (règle serveur simulée).
  final num minBudget;

  Map<String, Object?> brief = {};
  bool exists = false;

  /// Statut du brief après la soumission (MATCHED : propositions prêtes).
  String afterSubmit = 'MATCHED';

  List<Map<String, Object?>> teams = [
    teamJson('t1', 'BUDGET_FRIENDLY', 1500),
    teamJson('t2', 'STANDARD', 2400),
    teamJson('t3', 'PREMIUM', 4200),
  ];
  List<Map<String, Object?>> proposals = [
    {
      'id': 'p1',
      'briefId': 'b1',
      'campaignSize': 'M',
      'name': 'Campagne M — Standard',
      'budgetTier': 'STANDARD',
      'totalCost': 5200,
      'currency': 'EUR',
      'deliverablesDescription': '6 photos et 3 vidéos courtes',
      'status': 'PENDING',
    },
    {
      'id': 'p2',
      'briefId': 'b1',
      'campaignSize': 'M',
      'name': 'Campagne M — Premium',
      'budgetTier': 'PREMIUM',
      'totalCost': 7400,
      'currency': 'EUR',
      'deliverablesDescription': '10 photos et 5 vidéos',
      'status': 'PENDING',
    },
  ];

  // ----- observation
  final List<String> selects = [];
  final List<String> bookingKeys = [];
  final List<Map<String, dynamic>> bookingBodies = [];
  int bookings = 0;

  // ----- pannes à injecter
  ResponseBody? selectResponse;

  /// Réponses successives de `POST /bookings` (vide : succès).
  final List<FutureOr<ResponseBody> Function(RequestOptions)> bookingBehavior =
      [];

  /// Budget restant renvoyé par le panier (règle serveur simulée).
  num basketBudget = 5000;
  ResponseBody? basketFailure;
  final List<List<Map<String, dynamic>>> basketCalls = [];

  // ---------------------------------------------------------------- brief

  void seedBrief(Map<String, Object?> fields) {
    exists = true;
    brief = {
      'id': 'b1',
      'brandId': 'br1',
      'currency': 'EUR',
      'status': 'DRAFT',
      ...fields,
    };
  }

  Map<String, dynamic> _json(RequestOptions r) => server.bodyOf(r);

  /// `2027-03-05T00:00:00.000` → `2027-03-05` (le serveur renvoie un LocalDate).
  static Object? _normalize(String key, Object? value) =>
      (key.startsWith('timeline') && value is String && value.length > 10)
      ? value.substring(0, 10)
      : value;

  void _merge(Map<String, dynamic> body) {
    body.forEach((k, v) => brief[k] = _normalize(k, v));
    brief['updatedAt'] = '2026-12-01T10:00:00Z';
  }

  ResponseBody _create(RequestOptions r) {
    exists = true;
    brief = {
      'id': 'b1',
      'brandId': 'br1',
      'currency': 'EUR',
      'status': 'DRAFT',
      'createdAt': '2026-12-01T10:00:00Z',
    };
    _merge(_json(r));
    return jsonResponse(201, brief);
  }

  ResponseBody _update(RequestOptions r) {
    if (brief['status'] != 'DRAFT') return problem(409, 'BRIEF_NOT_EDITABLE');
    _merge(_json(r));
    final start = brief['timelineStart'] as String?;
    final end = brief['timelineEnd'] as String?;
    if (start != null && end != null && end.compareTo(start) < 0) {
      return problem(
        422,
        'BRIEF_INVALID',
        errors: [
          {
            'field': 'timelineEnd',
            'code': 'DATES_INCONSISTENT',
            'message': 'timelineEnd must not be before timelineStart',
          },
        ],
      );
    }
    return jsonResponse(200, brief);
  }

  ResponseBody _submit(RequestOptions r) {
    final errors = <Map<String, String>>[];
    for (final f in [
      'objective',
      'style',
      'location',
      'timelineStart',
      'timelineEnd',
      'budgetTier',
      'budgetAmount',
      'bookingMode',
    ]) {
      final v = brief[f];
      if (v == null || (v is String && v.isEmpty)) {
        errors.add({
          'field': f,
          'code': 'FIELD_REQUIRED',
          'message': '$f is required',
        });
      }
    }
    final start = brief['timelineStart'] as String?;
    final today = formatIsoDate(DateTime.now());
    if (start != null && start.compareTo(today) < 0) {
      errors.add({
        'field': 'timelineStart',
        'code': 'DATE_IN_PAST',
        'message': 'timelineStart must not be in the past',
      });
    }
    final amount = brief['budgetAmount'] as num?;
    if (amount != null &&
        brief['productionTypeId'] == 't1' &&
        amount < minBudget) {
      errors.add({
        'field': 'budgetAmount',
        'code': 'BUDGET_TOO_LOW',
        'message': 'minimum $minBudget EUR',
      });
    }
    if (errors.isNotEmpty) {
      return problem(422, 'BRIEF_INVALID', errors: errors);
    }
    brief['status'] = afterSubmit;
    return jsonResponse(200, brief);
  }

  Map<String, Object?> _list() => {
    'content': exists ? [brief] : <Object?>[],
    'page': 0,
    'size': 20,
    'totalElements': exists ? 1 : 0,
    'totalPages': exists ? 1 : 0,
  };

  // -------------------------------------------------------------- panier

  ResponseBody _basket(RequestOptions r) {
    if (basketFailure != null) return basketFailure!;
    final members = (_json(r)['members'] as List).cast<Map<String, dynamic>>();
    basketCalls.add(members);
    num total = 0;
    for (final m in members) {
      total += _rates[m['creatorId']] ?? 0;
    }
    final remaining = basketBudget - total;
    final team = teamJson(
      't9',
      'STANDARD',
      total,
      name: 'Your team (BUILD)',
      members: [
        for (final m in members)
          {
            'creatorId': m['creatorId'],
            'displayName':
                'Créateur ${(m['creatorId'] as String).substring(1)}',
            'role': m['role'],
            'rate': _rates[m['creatorId']],
          },
      ],
    );
    teams = [team];
    return jsonResponse(200, {
      'team': team,
      'briefBudget': basketBudget,
      'remaining': remaining,
      'withinBudget': remaining >= 0,
    });
  }

  // ------------------------------------------------------------- booking

  Map<String, Object?> bookingJson() => {
    'id': 'bk1',
    'briefId': 'b1',
    'status': 'PENDING',
    'totalCost': 2400,
    'currency': 'EUR',
    'members': [
      {
        'id': 'm1',
        'creatorId': 'c0',
        'displayName': 'Créateur 0',
        'role': 'PHOTOGRAPHER',
        'rate': 2400,
        'inviteStatus': 'INVITED',
        'expiresAt': '2026-12-03T10:00:00Z',
      },
    ],
  };

  FutureOr<ResponseBody> _createBooking(RequestOptions r) {
    final key =
        (r.headers['Idempotency-Key'] ?? r.headers['idempotency-key'])
            as String?;
    bookingKeys.add(key ?? '');
    bookingBodies.add(_json(r));
    if (bookingBehavior.isNotEmpty) {
      return bookingBehavior.removeAt(0)(r);
    }
    bookings++;
    return jsonResponse(201, bookingJson());
  }
}
