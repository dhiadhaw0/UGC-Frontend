import 'fakes.dart';
import 'pump_yougc.dart';

/// Codes promo et parrainage : état gardé en mémoire (taux, remises, codes,
/// parrainages). Le serveur calcule tout ; la fausse version applique la même
/// logique minimale pour que les écrans relisent un état cohérent.
class FakeRewardsBackend {
  new(this.server) {
    server
      ..on('GET /api/v1/brands/me/rewards', (_) => jsonResponse(200, _view()))
      ..on('POST /api/v1/brands/me/promo-codes/redeem', (r) {
        final code = (server.bodyOf(r)['code']! as String).trim();
        redeemed.add(code);
        final failure = switch (code) {
          'BAD' => problem(404, 'PROMO_CODE_NOT_FOUND'),
          'USED' => problem(409, 'PROMO_CODE_ALREADY_USED'),
          'OVER' => problem(409, 'PROMO_CODE_EXHAUSTED'),
          _ => null,
        };
        if (failure != null) return failure;
        applied = 3;
        grants.add({
          'id': 'g${grants.length + 1}',
          'source': 'PROMO',
          'commissionPercent': 3,
          'startsAt': '2026-12-12T10:00:00Z',
          'endsAt': '2027-01-11T10:00:00Z',
          'active': true,
        });
        return jsonResponse(200, _view());
      })
      ..on('POST /api/v1/brands/me/referral/apply', (r) {
        final code = (server.bodyOf(r)['code']! as String).trim();
        referralsApplied.add(code);
        if (code == 'NOPE') return problem(404, 'REFERRAL_CODE_NOT_FOUND');
        if (code == 'LATE') return problem(409, 'REFERRAL_TOO_LATE');
        referred = true;
        return jsonResponse(200, _view());
      })
      ..on('GET /api/v1/admin/promo-codes', (_) => jsonResponse(200, promos))
      ..on('POST /api/v1/admin/promo-codes', (r) {
        final body = server.bodyOf(r);
        created.add(body);
        final code = (body['code']! as String).toUpperCase();
        if (promos.any((p) => p['code'] == code)) {
          return problem(409, 'PROMO_CODE_TAKEN');
        }
        final promo = _promo('p${promos.length + 1}', code, body);
        promos.add(promo);
        return jsonResponse(200, promo);
      })
      ..on('PUT /api/v1/admin/promo-codes/p1', (r) {
        final body = server.bodyOf(r);
        updated.add(body);
        final i = promos.indexWhere((p) => p['id'] == 'p1');
        promos[i] = _promo('p1', promos[i]['code']! as String, body);
        return jsonResponse(200, promos[i]);
      })
      ..on(
        'GET /api/v1/admin/referrals',
        (_) => jsonResponse(200, referralRows),
      );
  }

  final FakeServer server;
  num applied = 10;
  num standard = 10;
  bool referred = false;
  bool rewardEnabled = true;
  final List<Map<String, Object?>> grants = [];
  final List<Map<String, Object?>> promos = [];
  final List<Map<String, Object?>> referralRows = [];
  final List<String> redeemed = [];
  final List<String> referralsApplied = [];
  final List<Map<String, dynamic>> created = [];
  final List<Map<String, dynamic>> updated = [];

  Map<String, Object?> _promo(
    String id,
    String code,
    Map<String, dynamic> body,
  ) => {
    'id': id,
    'code': code,
    'name': body['name'],
    'commissionPercent': body['commissionPercent'],
    'durationDays': body['durationDays'],
    'validFrom': body['validFrom'],
    'validUntil': body['validUntil'],
    'maxRedemptions': body['maxRedemptions'],
    'redemptions': 0,
    'active': body['active'] ?? true,
  };

  Map<String, Object?> _view() => {
    'appliedPercent': applied,
    'standardPercent': standard,
    'grants': grants,
    'referral': {
      'code': 'K7M2QPXA',
      'referred': referred,
      'rewardEnabled': rewardEnabled,
      'rewardPercent': 1.5,
      'rewardDays': 30,
      'referredCount': 2,
      'rewardedCount': 1,
    },
  };

  void seedPromo(String id, String code, {bool active = true, int? max}) =>
      promos.add({
        'id': id,
        'code': code,
        'name': 'Lancement',
        'commissionPercent': 3,
        'durationDays': 30,
        'maxRedemptions': max,
        'redemptions': 1,
        'active': active,
      });
}

(FakeServer, FakeRewardsBackend) brandRewards() {
  final server = serverFor('BRAND');
  return (server, FakeRewardsBackend(server));
}

(FakeServer, FakeRewardsBackend) adminRewards() {
  final server = serverFor('ADMIN');
  return (server, FakeRewardsBackend(server));
}
