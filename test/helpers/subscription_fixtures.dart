import 'package:dio/dio.dart';

import 'f2_fixtures.dart';
import 'fakes.dart';
import 'pump_yougc.dart';

Map<String, Object?> planJson(
  String id, {
  String name = 'Pro',
  num price = 29,
  num percent = 5,
  bool active = true,
  String? description,
}) => {
  'id': id,
  'code': 'plan-$id',
  'name': name,
  'description': description,
  'monthlyPrice': price,
  'currency': 'EUR',
  'commissionPercent': percent,
  'active': active,
  'sortOrder': 0,
};

/// Formules d'abonnement : catalogue (marque et admin), souscription d'une
/// période, relecture jusqu'à `ACTIVE`. Garde l'état en mémoire comme le vrai
/// serveur : payer change ce que la lecture suivante renvoie.
class FakeSubscriptionBackend {
  new(this.server, {num standardPercent = 15}) : standard = standardPercent {
    plans.addAll([
      planJson('p1', description: 'Pour les marques régulières'),
      planJson('p2', name: 'Studio', price: 79, percent: 3),
    ]);
    server
      ..on('GET /api/v1/subscription-plans', (_) {
        return jsonResponse(200, [
          for (final p in plans)
            if (p['active'] == true) p,
        ]);
      })
      ..on('GET /api/v1/brands/me/subscription', (_) {
        return jsonResponse(200, mine());
      })
      ..on('POST /api/v1/brands/me/subscription', (r) {
        keys.add(r.headers['Idempotency-Key'] as String?);
        bodies.add(server.bodyOf(r));
        final failure = startFailure;
        if (failure != null) return failure;
        final plan = plans.firstWhere((p) => p['id'] == bodies.last['planId']);
        pending = {
          'id': 's1',
          'planId': plan['id'],
          'planName': plan['name'],
          'status': 'PENDING',
          'price': plan['monthlyPrice'],
          'currency': 'EUR',
          'commissionPercent': plan['commissionPercent'],
        };
        return jsonResponse(200, {
          'subscriptionId': 's1',
          'paymentId': 'pay9',
          'paymentIntentId': 'pi_9',
          'clientSecret': 'secret_9',
          'amount': plan['monthlyPrice'],
          'currency': 'EUR',
          'status': 'PENDING',
        });
      })
      ..on('GET /api/v1/subscriptions/s1', (_) {
        reads++;
        // Le serveur ne dit « active » qu'après le webhook du paiement.
        final p = pending;
        if (p != null && reads >= activeAfterReads) {
          p
            ..['status'] = 'ACTIVE'
            ..['periodStart'] = '2026-12-11T10:00:00Z'
            ..['periodEnd'] = '2027-01-11T10:00:00Z';
          current = p;
          pending = null;
        }
        return jsonResponse(200, current ?? pending ?? {'id': 's1'});
      })
      ..on('GET /api/v1/admin/subscription-plans', (_) {
        return jsonResponse(200, plans);
      })
      ..on('POST /api/v1/admin/subscription-plans', (r) {
        final body = server.bodyOf(r);
        created.add(body);
        final failure = adminFailure;
        if (failure != null) return failure;
        final plan = planJson(
          'p${plans.length + 1}',
          name: body['name'] as String,
          price: body['monthlyPrice'] as num,
          percent: body['commissionPercent'] as num,
        );
        plans.add(plan);
        return jsonResponse(200, plan);
      })
      ..on('PUT /api/v1/admin/subscription-plans/p1', (r) {
        final body = server.bodyOf(r);
        updated.add(body);
        final plan = plans.first
          ..['name'] = body['name']
          ..['monthlyPrice'] = body['monthlyPrice']
          ..['commissionPercent'] = body['commissionPercent']
          ..['active'] = body['active'];
        return jsonResponse(200, plan);
      })
      ..on('GET /api/v1/admin/brand-subscriptions', (r) {
        final status = r.uri.queryParameters['status'];
        queries.add(status);
        return jsonResponse(
          200,
          pageJson([
            for (final s in adminRows)
              if (status == null || s['status'] == status) s,
          ]),
        );
      });
  }

  final FakeServer server;
  final num standard;
  final List<Map<String, Object?>> plans = [];
  final List<Map<String, dynamic>> bodies = [];
  final List<Map<String, dynamic>> created = [];
  final List<Map<String, dynamic>> updated = [];
  final List<String?> keys = [];
  final List<String?> queries = [];
  final List<Map<String, Object?>> adminRows = [];
  Map<String, Object?>? current;
  Map<String, Object?>? pending;
  ResponseBody? startFailure;
  ResponseBody? adminFailure;
  int reads = 0;
  int activeAfterReads = 1;

  /// Ce que le serveur calcule : taux de la période en cours, sinon standard.
  Map<String, Object?> mine() => {
    if (current != null) 'current': current,
    'effectiveCommissionPercent': current?['commissionPercent'] ?? standard,
    'standardCommissionPercent': standard,
  };
}

/// Marque abonnée à `p1` (période en cours).
FakeSubscriptionBackend subscribed(FakeSubscriptionBackend backend) {
  backend.current = {
    'id': 's0',
    'planId': 'p1',
    'planName': 'Pro',
    'status': 'ACTIVE',
    'price': 29,
    'currency': 'EUR',
    'commissionPercent': 5,
    'periodStart': '2026-12-01T10:00:00Z',
    'periodEnd': '2027-01-01T10:00:00Z',
  };
  return backend;
}

(FakeServer, FakeSubscriptionBackend) brandSubscription() {
  final server = brandServer();
  return (server, FakeSubscriptionBackend(server));
}

(FakeServer, FakeSubscriptionBackend) adminSubscription() {
  final server = serverFor('ADMIN');
  final backend = FakeSubscriptionBackend(server)
    ..adminRows.addAll([
      {
        'id': 's0',
        'brandId': 'b1',
        'companyName': 'Atelier Soleil',
        'planId': 'p1',
        'planName': 'Pro',
        'status': 'ACTIVE',
        'price': 29,
        'currency': 'EUR',
        'commissionPercent': 5,
        'periodStart': '2026-12-01T10:00:00Z',
        'periodEnd': '2027-01-01T10:00:00Z',
      },
      {
        'id': 's9',
        'brandId': 'b2',
        'companyName': 'Maison Lune',
        'planId': 'p2',
        'planName': 'Studio',
        'status': 'EXPIRED',
        'price': 79,
        'currency': 'EUR',
        'commissionPercent': 3,
        'periodStart': '2026-10-01T10:00:00Z',
        'periodEnd': '2026-11-01T10:00:00Z',
      },
    ]);
  return (server, backend);
}
