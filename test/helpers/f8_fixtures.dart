import 'package:dio/dio.dart';

import 'f2_fixtures.dart';
import 'f7_fixtures.dart';
import 'fakes.dart';
import 'pump_yougc.dart';

/// Envoi du produit du créateur de campagne `cc1`.
///
/// Reproduit les règles du serveur : le créateur saisit l'adresse, la marque
/// saisit transporteur + suivi (statut `SHIPPED`) ou signale `DELIVERED` /
/// `LOST`, le créateur confirme la réception (`RECEIVED`).
class FakeShippingBackend {
  new(this.server, this.ugc) {
    server
      ..on('GET /api/v1/ugc/campaign-creators/cc1/shipping', (_) {
        reads++;
        return jsonResponse(200, shipping);
      })
      ..on('PUT /api/v1/ugc/campaign-creators/cc1/shipping', (r) {
        final body = server.bodyOf(r);
        updates.add(body);
        final failure = updateFailure;
        if (failure != null) return failure;
        if (body['address'] != null) shipping['address'] = body['address'];
        if (body['carrier'] != null) {
          shipping
            ..['carrier'] = body['carrier']
            ..['trackingNumber'] = body['trackingNumber']
            ..['status'] = 'SHIPPED'
            ..['shippedAt'] = '2026-12-06T09:00:00Z';
        }
        if (body['status'] != null) shipping['status'] = body['status'];
        _syncOffer();
        return jsonResponse(200, shipping);
      })
      ..on('POST /api/v1/ugc/campaign-creators/cc1/shipping/received', (_) {
        receipts++;
        shipping
          ..['status'] = 'RECEIVED'
          ..['receivedAt'] = '2026-12-09T09:00:00Z';
        _syncOffer();
        return jsonResponse(200, shipping);
      });
  }

  final FakeServer server;
  final FakeUgcBackend ugc;

  int reads = 0;
  int receipts = 0;
  final List<Map<String, dynamic>> updates = [];
  ResponseBody? updateFailure;

  Map<String, Object?> shipping = {
    'campaignCreatorId': 'cc1',
    'status': 'TO_SHIP',
  };

  void _syncOffer() => ugc.offer['shippingStatus'] = shipping['status'];
}

/// Créateur dont l'offre `cc1` (acceptée) implique l'envoi d'un produit.
(FakeUgcBackend, FakeShippingBackend, FakeServer) creatorShipping({
  String status = 'TO_SHIP',
  String? address,
}) {
  final (ugc, server) = creatorUgc();
  ugc.offer
    ..['status'] = 'ACCEPTED'
    ..['shipsProduct'] = true
    ..['shippingStatus'] = status;
  final shipping = FakeShippingBackend(server, ugc)
    ..shipping = {
      'campaignCreatorId': 'cc1',
      'status': status,
      'address': ?address,
      if (status != 'TO_SHIP') 'carrier': 'Colissimo',
      if (status != 'TO_SHIP') 'trackingNumber': 'CP123',
    };
  return (ugc, shipping, server);
}

/// Marque dont la campagne `k1` expédie un produit au créateur `cc1`.
(FakeUgcBackend, FakeShippingBackend, FakeServer) brandShipping({
  String status = 'TO_SHIP',
  String? address,
}) {
  final (ugc, server) = brandUgc(status: 'ACTIVE');
  ugc.campaign['shipsProduct'] = true;
  final shipping = FakeShippingBackend(server, ugc)
    ..shipping = {
      'campaignCreatorId': 'cc1',
      'status': status,
      'address': ?address,
      if (status != 'TO_SHIP') 'carrier': 'Colissimo',
      if (status != 'TO_SHIP') 'trackingNumber': 'CP123',
    };
  return (ugc, shipping, server);
}

// ----------------------------------------------------------------- admin

/// Back-office : tableau de bord, créateurs, paiements, litiges, briefs sur
/// mesure, signalements, fichiers, audit, tarifs et paramètres.
class FakeAdminBackend {
  new(this.server) {
    server
      ..on('GET /api/v1/admin/dashboard', (_) => jsonResponse(200, dashboard))
      ..on('GET /api/v1/admin/creators', (r) {
        final status = r.uri.queryParameters['status'] ?? 'PENDING';
        return jsonResponse(
          200,
          pageJson([
            for (final c in creators)
              if (c['verificationStatus'] == status) c,
          ]),
        );
      })
      ..on('POST /api/v1/admin/creators/c1/verify', (r) {
        final body = server.bodyOf(r);
        verifications.add(body);
        creators[0]['verificationStatus'] = body['decision'];
        return jsonResponse(200, creators[0]);
      })
      ..on('PUT /api/v1/admin/creators/c2/withholding-exemption', (r) {
        final body = server.bodyOf(r);
        exemptions.add(body);
        creators[1]['withholdingExempt'] = body['exempt'];
        return jsonResponse(200, creators[1]);
      })
      ..on('GET /api/v1/admin/payments', (r) {
        final status = r.uri.queryParameters['status'];
        return jsonResponse(
          200,
          pageJson([
            for (final p in payments)
              if (status == null || p['status'] == status) p,
          ]),
        );
      })
      ..on('POST /api/v1/bookings/b1/refund', _refund)
      ..on('GET /api/v1/admin/disputes', (r) {
        final wanted = r.uri.queryParametersAll['status'] ?? const [];
        final flat = wanted.expand((s) => s.split(',')).toSet();
        return jsonResponse(
          200,
          pageJson([
            for (final d in disputes)
              if (flat.isEmpty || flat.contains(d['status'])) d,
          ]),
        );
      })
      ..on('POST /api/v1/admin/disputes/d1/review', (_) {
        reviews++;
        disputes[0]['status'] = 'UNDER_REVIEW';
        return jsonResponse(200, disputes[0]);
      })
      ..on('POST /api/v1/admin/disputes/d1/resolve', (r) {
        final body = server.bodyOf(r);
        resolutions.add(body);
        final failure = resolveFailure;
        if (failure != null) {
          // Un autre admin a tranché entre-temps.
          disputes[0]['status'] = 'RESOLVED_BRAND';
          return failure;
        }
        disputes[0]
          ..['status'] = switch (body['decision']) {
            'BRAND' => 'RESOLVED_BRAND',
            'CREATOR' => 'RESOLVED_CREATOR',
            _ => 'SPLIT',
          }
          ..['resolution'] = body['resolution'];
        return jsonResponse(200, disputes[0]);
      })
      ..on('POST /api/v1/admin/ugc/campaign-creators/cc9/refund', (r) {
        removals.add({
          'key': r.headers['Idempotency-Key'],
          ...server.bodyOf(r),
        });
        return jsonResponse(200, {
          'id': 'rf9',
          'amount': 400,
          'currency': 'EUR',
          'status': 'SUCCEEDED',
        });
      })
      ..on('GET /api/v1/admin/briefs', (r) {
        queries.add(r.uri.queryParameters);
        return jsonResponse(200, pageJson(briefs));
      })
      ..on('POST /api/v1/admin/briefs/br1/curated-teams', (r) {
        teams.add(server.bodyOf(r));
        return jsonResponse(201, {'id': 't1', 'briefId': 'br1'});
      })
      ..on('GET /api/v1/admin/reports', (r) {
        final status = r.uri.queryParameters['status'];
        return jsonResponse(
          200,
          pageJson([
            for (final x in reports)
              if (status == null || x['status'] == status) x,
          ]),
        );
      })
      ..on('POST /api/v1/admin/reports/rp1/resolve', (r) {
        final body = server.bodyOf(r);
        reportResolutions.add(body);
        reports[0]['status'] = body['action'] == 'DISMISS'
            ? 'DISMISSED'
            : 'ACTIONED';
        return jsonResponse(200, reports[0]);
      })
      ..on('GET /api/v1/admin/files', (r) {
        final status = r.uri.queryParameters['status'];
        return jsonResponse(
          200,
          pageJson([
            for (final f in files)
              if (status == null || f['scanStatus'] == status) f,
          ]),
        );
      })
      ..on('POST /api/v1/admin/files/f1/rescan', (_) {
        rescans++;
        files[0]['scanStatus'] = 'PENDING';
        return jsonResponse(200, files[0]);
      })
      ..on('GET /api/v1/admin/audit-logs', (r) {
        queries.add(r.uri.queryParameters);
        return jsonResponse(200, pageJson(audit));
      })
      ..on('GET /api/v1/rate-ranges', (_) => jsonResponse(200, rates))
      ..on('PUT /api/v1/admin/rate-ranges', (r) {
        rateUpdates.add(server.bodyOf(r));
        return jsonResponse(200, rates);
      })
      ..on('PUT /api/v1/admin/settings/platform_fee_percent', (r) {
        settingUpdates.add(server.bodyOf(r));
        return jsonResponse(200, {
          'key': 'platform_fee_percent',
          'value': server.bodyOf(r)['value'],
        });
      });
  }

  final FakeServer server;

  Map<String, Object?> dashboard = {
    'usersByType': {'BRAND': 12, 'CREATOR': 40, 'ADMIN': 1},
    'creatorsPendingVerification': 1,
    'bookingsByStatus': {'CONFIRMED': 3, 'COMPLETED': 7},
    'paymentsByStatus': {'ESCROWED': 2, 'RELEASED': 5},
    'escrowedAmount': 2400,
    'releasedAmount': 9100.5,
    'platformRevenue': 910.05,
    'refundedAmount': 150,
    'openDisputes': 2,
  };

  final List<Map<String, dynamic>> exemptions = [];

  List<Map<String, Object?>> creators = [
    {
      'id': 'c1',
      'userId': 'u1',
      'displayName': 'Inès Martin',
      'username': 'ines',
      'primaryRole': 'PHOTOGRAPHER',
      'country': 'FR',
      'budgetTier': 'STANDARD',
      'rateMin': 100,
      'rateMax': 300,
      'currency': 'EUR',
      'verificationStatus': 'PENDING',
    },
    {
      'id': 'c2',
      'userId': 'u2',
      'displayName': 'Hugo Roux',
      'username': 'hugo',
      'primaryRole': 'VIDEOGRAPHER',
      'country': 'FR',
      'verificationStatus': 'VERIFIED',
    },
  ];

  List<Map<String, Object?>> payments = [
    {
      'id': 'p1',
      'bookingId': 'b1',
      'brandId': 'br',
      'amount': 1200,
      'platformFee': 120,
      'currency': 'EUR',
      'status': 'ESCROWED',
      'paidAt': '2026-12-01T10:00:00Z',
      'escrowBalance': 1200,
    },
    {
      'id': 'p2',
      'bookingId': 'b2',
      'brandId': 'br',
      'amount': 800,
      'platformFee': 80,
      'currency': 'EUR',
      'status': 'RELEASED',
      'escrowBalance': 0,
    },
  ];

  List<Map<String, Object?>> disputes = [
    {
      'id': 'd1',
      'bookingId': 'b1',
      'openedBy': 'u1',
      'reason': 'Livraison incomplète',
      'status': 'OPEN',
      'createdAt': '2026-12-03T10:00:00Z',
    },
    {
      'id': 'd2',
      'campaignCreatorId': 'cc9',
      'openedBy': 'u2',
      'reason': 'Contenu non conforme',
      'status': 'UNDER_REVIEW',
      'createdAt': '2026-12-04T10:00:00Z',
    },
  ];

  List<Map<String, Object?>> briefs = [
    {
      'id': 'br1',
      'brandId': 'brand1',
      'objective': 'Lancement de la gamme',
      'location': 'Paris',
      'budgetTier': 'STANDARD',
      'budgetAmount': 3000,
      'bookingMode': 'CURATED',
      'status': 'SUBMITTED',
    },
  ];

  List<Map<String, Object?>> reports = [
    {
      'id': 'rp1',
      'reporterId': 'u1',
      'targetType': 'MESSAGE',
      'targetId': 'm1',
      'reason': 'SPAM',
      'details': 'Message répété',
      'status': 'OPEN',
      'contentPreview': 'Achetez vite',
    },
  ];

  List<Map<String, Object?>> files = [
    {
      'id': 'f1',
      'ownerId': 'u1',
      'mimeType': 'video/mp4',
      'sizeBytes': 5242880,
      'purpose': 'DELIVERY',
      'scanStatus': 'ERROR',
      'scanAttempts': 3,
      'createdAt': '2026-12-02T10:00:00Z',
    },
  ];

  List<Map<String, Object?>> audit = [
    {
      'id': 'a1',
      'actorId': 'admin-1234567',
      'action': 'DISPUTE_RESOLVED',
      'entityType': 'Dispute',
      'entityId': 'd1',
      'before': {'status': 'OPEN'},
      'after': {'status': 'RESOLVED_BRAND'},
      'createdAt': '2026-12-05T10:00:00Z',
    },
  ];

  List<Map<String, Object?>> rates = [
    {
      'role': 'PHOTOGRAPHER',
      'budgetTier': 'STANDARD',
      'minRate': 100,
      'maxRate': 300,
      'currency': 'EUR',
    },
  ];

  // Journal de ce que le serveur a reçu.
  final List<Map<String, dynamic>> verifications = [];
  final List<Map<String, dynamic>> resolutions = [];
  final List<Map<String, dynamic>> removals = [];
  final List<Map<String, dynamic>> teams = [];
  final List<Map<String, dynamic>> reportResolutions = [];
  final List<Map<String, dynamic>> rateUpdates = [];
  final List<Map<String, dynamic>> settingUpdates = [];
  final List<Map<String, String>> queries = [];
  int reviews = 0;
  int rescans = 0;

  /// Remboursements reçus : clé d'idempotence et corps.
  final List<({String? key, Map<String, dynamic> body})> refundCalls = [];

  /// Remboursements réellement appliqués (une clé rejouée n'en applique pas).
  final Map<String, Map<String, Object?>> _applied = {};
  ResponseBody? refundFailure;
  ResponseBody? resolveFailure;

  int get refundsApplied => _applied.length;

  ResponseBody _refund(RequestOptions r) {
    final key = r.headers['Idempotency-Key'] as String?;
    final body = server.bodyOf(r);
    refundCalls.add((key: key, body: body));
    final failure = refundFailure;
    if (failure != null) return failure;
    if (key == null) return problem(400, 'IDEMPOTENCY_KEY_REQUIRED');
    final done = _applied[key];
    if (done != null) return jsonResponse(200, done);
    final result = <String, Object?>{
      'id': 'rf${_applied.length + 1}',
      'amount': body['amount'] ?? 1200,
      'currency': 'EUR',
      'reason': body['reason'],
      'status': 'SUCCEEDED',
    };
    _applied[key] = result;
    payments[0]['escrowBalance'] = 0;
    payments[0]['status'] = 'REFUNDED';
    return jsonResponse(200, result);
  }
}

(FakeAdminBackend, FakeServer) adminBackend() {
  final server = serverFor('ADMIN');
  return (FakeAdminBackend(server), server);
}
