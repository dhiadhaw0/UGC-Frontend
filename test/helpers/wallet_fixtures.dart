import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import 'f2_fixtures.dart';
import 'fakes.dart';
import 'pump_yougc.dart';

/// Portefeuille du créateur et file de retraits de l'admin.
///
/// Garde l'état en mémoire : une action change ce que les lectures suivantes
/// renvoient, comme le vrai serveur. Les requêtes sont lisibles via le serveur.
class FakeWalletBackend {
  new(this.server, {this.mode = 'STRIPE', this.stripeReady = true}) {
    server
      ..on('GET /api/v1/creators/me/wallet', (_) => jsonResponse(200, wallet()))
      ..on(
        'GET /api/v1/creators/me/wallet/entries',
        (_) => jsonResponse(200, pageJson(entries)),
      )
      ..on('PUT /api/v1/creators/me/wallet/payout-mode', (r) {
        final next = server.bodyOf(r)['mode'] as String;
        if (next == 'STRIPE' && !stripeReady) {
          return problem(422, 'STRIPE_ACCOUNT_NOT_READY');
        }
        mode = next;
        return jsonResponse(200, wallet());
      })
      ..on('PUT /api/v1/creators/me/wallet/bank-account', (r) {
        final body = server.bodyOf(r);
        savedBanks.add(body);
        final number = '${body['accountNumber']}';
        bank = {
          'holderName': body['holderName'],
          'bankName': body['bankName'],
          'accountLast4': number.substring(number.length - 4),
        };
        return jsonResponse(200, wallet());
      })
      ..on('POST /api/v1/creators/me/wallet/withdrawals', _withdraw)
      ..on(
        'GET /api/v1/creators/me/wallet/withdrawals',
        (_) => jsonResponse(200, pageJson(withdrawals)),
      )
      ..on('POST /api/v1/creators/me/wallet/withdrawals/w1/cancel', (_) {
        final w = withdrawals.first;
        w['status'] = 'CANCELLED';
        available += (w['amount']! as num).toDouble();
        return jsonResponse(200, w);
      })
      ..on('GET /api/v1/admin/withdrawals/export', (r) {
        exportQueries.add(r.uri.queryParameters['status']);
        return ResponseBody.fromBytes(
          Uint8List.fromList(utf8.encode('id,status\r\nw1,REQUESTED\r\n')),
          200,
          headers: {
            Headers.contentTypeHeader: ['text/csv; charset=UTF-8'],
          },
        );
      })
      ..on('GET /api/v1/admin/withdrawals', (r) {
        final status = r.uri.queryParameters['status'];
        adminQueries.add(status);
        return jsonResponse(
          200,
          pageJson([
            for (final w in withdrawals)
              if (status == null || w['status'] == status) w,
          ]),
        );
      })
      ..on('POST /api/v1/admin/withdrawals/w1/paid', (r) {
        paidBodies.add(server.bodyOf(r));
        final w = withdrawals.first;
        w['status'] = 'PAID';
        w['reference'] = paidBodies.last['reference'];
        return jsonResponse(200, w);
      })
      ..on('POST /api/v1/admin/withdrawals/w1/reject', (r) {
        rejectBodies.add(server.bodyOf(r));
        final w = withdrawals.first;
        w['status'] = 'REJECTED';
        w['adminNote'] = rejectBodies.last['reason'];
        return jsonResponse(200, w);
      });
  }

  final FakeServer server;
  String mode;
  bool stripeReady;
  double available = 120;
  num minWithdrawal = 0;
  Map<String, Object?>? bank;

  final List<Map<String, Object?>> entries = [
    {
      'id': 'e1',
      'kind': 'CREDIT_RELEASE',
      'amount': 120,
      'currency': 'EUR',
      'description': 'Séance photo',
      'createdAt': '2026-12-05T10:00:00Z',
    },
  ];
  final List<Map<String, Object?>> withdrawals = [];
  final List<Map<String, dynamic>> savedBanks = [];
  final List<Map<String, dynamic>> paidBodies = [];
  final List<Map<String, dynamic>> rejectBodies = [];
  final List<String?> adminQueries = [];
  final List<String?> exportQueries = [];
  final List<String?> withdrawKeys = [];

  Map<String, Object?>? get open {
    for (final w in withdrawals) {
      if (w['status'] == 'REQUESTED') return w;
    }
    return null;
  }

  double get pending => [
    for (final w in withdrawals)
      if (w['status'] == 'REQUESTED') (w['amount']! as num).toDouble(),
  ].fold(0, (a, b) => a + b);

  Map<String, Object?> wallet() => {
    'payoutMode': mode,
    'stripeReady': stripeReady,
    'minWithdrawal': minWithdrawal,
    'balances': [
      {'currency': 'EUR', 'available': available, 'pending': pending},
    ],
    'bankAccount': bank,
    'openWithdrawal': open,
  };

  ResponseBody _withdraw(RequestOptions r) {
    withdrawKeys.add(r.headers['Idempotency-Key'] as String?);
    final body = server.bodyOf(r);
    final amount = (body['amount'] as num).toDouble();
    if (open != null) return problem(409, 'WITHDRAWAL_ALREADY_OPEN');
    if (bank == null) return problem(422, 'BANK_ACCOUNT_REQUIRED');
    if (amount < minWithdrawal) {
      return problem(422, 'WITHDRAWAL_BELOW_MINIMUM');
    }
    if (amount > available) return problem(422, 'INSUFFICIENT_BALANCE');
    available -= amount;
    final w = <String, Object?>{
      'id': 'w1',
      'creatorId': 'c1',
      'creatorName': 'Léa Martin',
      'amount': amount,
      'currency': body['currency'],
      'status': 'REQUESTED',
      'holderName': bank!['holderName'],
      'bankName': bank!['bankName'],
      'accountLast4': bank!['accountLast4'],
      'accountNumber': 'TN5900000000000000001234',
      'createdAt': '2026-12-06T10:00:00Z',
    };
    withdrawals.insert(0, w);
    return jsonResponse(200, w);
  }
}

/// Serveur d'un créateur avec son portefeuille.
(FakeServer, FakeWalletBackend) creatorWallet({
  String mode = 'STRIPE',
  bool stripeReady = true,
}) {
  final server = creatorServer();
  return (
    server,
    FakeWalletBackend(server, mode: mode, stripeReady: stripeReady),
  );
}

/// Serveur d'un admin avec la file de retraits (une demande en attente).
(FakeServer, FakeWalletBackend) adminWallet() {
  final server = serverFor('ADMIN');
  final backend = FakeWalletBackend(server, mode: 'WALLET')
    ..bank = {
      'holderName': 'Léa Martin',
      'bankName': 'Banque X',
      'accountLast4': '1234',
    }
    ..available = 20
    ..withdrawals.add({
      'id': 'w1',
      'creatorId': 'c1',
      'creatorName': 'Léa Martin',
      'amount': 100,
      'currency': 'EUR',
      'status': 'REQUESTED',
      'holderName': 'Léa Martin',
      'bankName': 'Banque X',
      'accountLast4': '1234',
      'accountNumber': 'TN5900000000000000001234',
      'createdAt': '2026-12-06T10:00:00Z',
    });
  return (server, backend);
}

/// Pourboires d'une réservation `bk1` (par-dessus un serveur de marque).
class FakeGratuityBackend {
  new(this.server) {
    server
      ..on('GET /api/v1/bookings/bk1/gratuities', (_) {
        return jsonResponse(200, gratuities);
      })
      ..on('POST /api/v1/bookings/bk1/gratuities', (r) {
        keys.add(r.headers['Idempotency-Key'] as String?);
        final body = server.bodyOf(r);
        bodies.add(body);
        final failure = startFailure;
        if (failure != null) return failure;
        gratuities.add({
          'id': 'g1',
          'bookingId': 'bk1',
          'creatorId': body['creatorId'],
          'creatorName': body['creatorId'] == 'c2'
              ? 'Karim Benali'
              : 'Léa Martin',
          'kind': body['kind'],
          'amount': body['amount'],
          'currency': 'EUR',
          'message': body['message'],
          'status': 'PENDING',
          'createdAt': '2026-12-07T10:00:00Z',
        });
        return jsonResponse(200, {
          'gratuityId': 'g1',
          'paymentId': 'pay9',
          'paymentIntentId': 'pi_9',
          'clientSecret': 'secret_9',
          'amount': body['amount'],
          'currency': 'EUR',
          'status': 'PENDING',
        });
      })
      ..on('GET /api/v1/gratuities/g1', (_) {
        reads++;
        // Le serveur ne dit « versé » qu'après le webhook du paiement.
        if (reads >= paidAfterReads) gratuities.last['status'] = 'PAID';
        return jsonResponse(200, gratuities.last);
      });
  }

  final FakeServer server;
  final List<Map<String, Object?>> gratuities = [];
  final List<Map<String, dynamic>> bodies = [];
  final List<String?> keys = [];
  ResponseBody? startFailure;
  int reads = 0;
  int paidAfterReads = 1;
}

Map<String, Object?> retainerJson(
  String id, {
  String status = 'PROPOSED',
  List<Map<String, Object?>> cycles = const [],
  String? endedReason,
}) => {
  'id': id,
  'brandId': 'br1',
  'brandName': 'Acme',
  'creatorId': 'c1',
  'creatorName': 'Léa Martin',
  'title': 'Contenu mensuel',
  'description': 'Quatre posts par mois',
  'monthlyAmount': 600,
  'currency': 'EUR',
  'deliveryDays': 10,
  'startDate': '2027-01-05',
  'endDate': null,
  'status': status,
  'nextCycleOn': status == 'ACTIVE' ? '2027-02-05' : null,
  'endedReason': endedReason,
  'createdAt': '2026-12-08T10:00:00Z',
  'cycles': cycles,
};

/// Engagements mensuels (une proposition `r1`, par-dessus un serveur donné).
class FakeRetainerBackend {
  new(this.server, {String status = 'PROPOSED'}) {
    retainers.add(retainerJson('r1', status: status));
    server
      ..on('GET /api/v1/retainers', (r) {
        final status = r.uri.queryParameters['status'];
        return jsonResponse(
          200,
          pageJson([
            for (final x in retainers)
              if (status == null || x['status'] == status) x,
          ]),
        );
      })
      ..on('POST /api/v1/retainers', (r) {
        final body = server.bodyOf(r);
        proposed.add(body);
        final created = retainerJson('r2')
          ..['title'] = body['title']
          ..['monthlyAmount'] = body['monthlyAmount'];
        retainers.add(created);
        return jsonResponse(200, created);
      })
      ..on('GET /api/v1/retainers/r1', (_) => jsonResponse(200, _one('r1')))
      ..on('GET /api/v1/retainers/r2', (_) => jsonResponse(200, _one('r2')))
      ..on('POST /api/v1/retainers/r1/accept', (_) {
        final r = _one('r1');
        r['status'] = 'ACTIVE';
        r['nextCycleOn'] = '2027-02-05';
        r['cycles'] = [
          {'dueOn': '2027-01-05', 'bookingId': 'bk7'},
        ];
        actions.add('accept');
        return jsonResponse(200, r);
      })
      ..on('POST /api/v1/retainers/r1/decline', (_) {
        _one('r1')['status'] = 'DECLINED';
        actions.add('decline');
        return jsonResponse(200, _one('r1'));
      })
      ..on('POST /api/v1/retainers/r1/end', (r) {
        endBodies.add(server.bodyOf(r));
        _one('r1')
          ..['status'] = 'ENDED'
          ..['endedReason'] = endBodies.last['reason'];
        actions.add('end');
        return jsonResponse(200, _one('r1'));
      });
  }

  final FakeServer server;
  final List<Map<String, Object?>> retainers = [];
  final List<Map<String, dynamic>> proposed = [];
  final List<Map<String, dynamic>> endBodies = [];
  final List<String> actions = [];

  Map<String, Object?> _one(String id) =>
      retainers.firstWhere((r) => r['id'] == id);
}
