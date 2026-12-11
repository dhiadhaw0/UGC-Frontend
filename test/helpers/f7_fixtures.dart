import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:yougc/core/storage/file_save_service.dart';

import 'f2_fixtures.dart';
import 'fakes.dart';
import 'pump_yougc.dart';

/// Enregistrement de fichier factice : garde ce qu'on lui donne.
class FakeFileSave implements FileSaveService {
  final List<({String fileName, Uint8List bytes, String mimeType})> saved = [];
  bool result = true;

  @override
  Future<bool> save({
    required String fileName,
    required Uint8List bytes,
    required String mimeType,
  }) async {
    saved.add((fileName: fileName, bytes: bytes, mimeType: mimeType));
    return result;
  }
}

Map<String, Object?> campaignJson({
  String status = 'SETUP',
  String name = 'Lancement été',
  int creators = 10,
  Object? budget = 5000,
}) => {
  'id': 'k1',
  'brandId': 'br1',
  'name': name,
  'objective': 'UGC_CREATION',
  'productType': 'Crème solaire',
  'productDescription': 'SPF 50, texture légère.',
  'status': status,
  'targetReach': 100000,
  'budgetTotal': budget,
  'currency': 'EUR',
  'expectedCreators': creators,
  'tone': 'Fun',
  'platforms': ['TIKTOK'],
  'targetCountries': ['FR'],
  'formats': ['Vidéo verticale'],
  'shipsProduct': false,
  'createdAt': '2026-12-01T10:00:00Z',
};

Map<String, Object?> campaignCreatorJson(
  String id,
  String name, {
  String status = 'ACCEPTED',
  Object? price = 400,
}) => {
  'id': id,
  'campaignId': 'k1',
  'creatorId': 'cr-$id',
  'displayName': name,
  'status': status,
  'price': price,
  'estimatedViews': 20000,
  'brandFitScore': 0.87,
  'deliveryDeadline': '2026-12-20T10:00:00Z',
};

Map<String, Object?> deliverableJson(
  String id, {
  String type = 'DRAFT',
  String status = 'PENDING',
  String scan = 'CLEAN',
  int revisions = 0,
  String? comment,
}) => {
  'id': id,
  'campaignCreatorId': 'cc1',
  'type': type,
  'fileUrl': scan == 'CLEAN' ? 'https://files.test/$id' : null,
  'mediaType': 'VIDEO',
  'sizeBytes': 4096,
  'status': status,
  'revisionCount': revisions,
  'maxRevisions': 2,
  'reviewComment': comment,
  'uploadedAt': '2026-12-04T10:00:00Z',
  'scanStatus': scan,
};

Map<String, Object?> campaignPaymentJson(String status) => {
  'id': 'cp1',
  'campaignId': 'k1',
  'amount': 400,
  'platformFee': 40,
  'currency': 'EUR',
  'status': status,
  'paidAt': status == 'PENDING' ? null : '2026-12-05T10:00:00Z',
  'escrowBalance': 400,
  'splits': [
    {
      'id': 's1',
      'campaignCreatorId': 'cc1',
      'creatorId': 'cr-cc1',
      'amount': 360,
      'platformFee': 40,
      'status': 'PENDING',
    },
  ],
};

Map<String, Object?> offerJson({
  String status = 'PENDING',
  String? expiresAt = '2026-12-12T10:00:00Z',
}) => {
  'campaignCreatorId': 'cc1',
  'campaignId': 'k1',
  'campaignName': 'Lancement été',
  'brandName': 'Acme',
  'objective': 'UGC_CREATION',
  'productType': 'Crème solaire',
  'tone': 'Fun',
  'briefText': 'Montrez la crème au quotidien.',
  'briefGuidelines': 'Pas de promesse médicale.',
  'price': 400,
  'status': status,
  'shipsProduct': false,
  'offeredAt': '2026-12-05T10:00:00Z',
  'offerExpiresAt': expiresAt,
  'deliveryDeadline': '2026-12-20T10:00:00Z',
};

/// Simule le backend des campagnes UGC : une campagne `k1`, ses créateurs
/// (`cc1` accepté, `cc2` en attente), brief, présélection, offres, paiement,
/// contenus, statistiques et, côté créateur, ses offres et son profil UGC.
class FakeUgcBackend {
  new(this.server) {
    server
      ..on('POST /api/v1/ugc/campaigns/estimate', _estimate)
      ..on('POST /api/v1/ugc/campaigns', _create)
      ..on('PUT /api/v1/ugc/campaigns/k1', _update)
      ..on('GET /api/v1/ugc/campaigns/k1', (_) => jsonResponse(200, campaign))
      ..on('GET /api/v1/ugc/campaigns', (_) {
        return jsonResponse(
          200,
          pageJson([
            {
              'id': 'k1',
              'name': campaign['name'],
              'objective': campaign['objective'],
              'status': campaign['status'],
              'budgetTotal': campaign['budgetTotal'],
              'expectedCreators': campaign['expectedCreators'],
            },
          ]),
        );
      })
      ..on('POST /api/v1/ugc/campaigns/k1/cancel', _cancel)
      ..on('GET /api/v1/ugc/campaigns/k1/history', (_) => jsonResponse(200, []))
      ..on(
        'GET /api/v1/ugc/taxonomy',
        (_) => jsonResponse(200, {
          'categories': [
            {'id': 'cat1', 'name': 'Beauté'},
          ],
          'tags': [
            {'id': 't1', 'type': 'FORMAT', 'value': 'Unboxing'},
            {'id': 't2', 'type': 'TONE', 'value': 'Humoristique'},
          ],
        }),
      )
      ..on('GET /api/v1/ugc/campaigns/k1/brief', (_) {
        final b = brief;
        return b == null
            ? problem(404, 'RESOURCE_NOT_FOUND')
            : jsonResponse(200, b);
      })
      ..on('POST /api/v1/ugc/campaigns/k1/brief/generate', (_) {
        generations++;
        brief = {
          'id': 'br-$generations',
          'campaignId': 'k1',
          'text': 'Brief généré numéro $generations',
          'tone': 'Fun',
          'guidelines': 'Soyez naturel.',
          'deliverables': [
            {'format': 'Vidéo verticale', 'count': 2, 'durationSeconds': 30},
          ],
          'generatedBy': 'AI',
          'updatedAt': '2026-12-01T10:0$generations:00Z',
        };
        return jsonResponse(200, brief);
      })
      ..on('PUT /api/v1/ugc/campaigns/k1/brief', _saveBrief)
      ..on('GET /api/v1/ugc/campaigns/k1/shortlist', (_) {
        return jsonResponse(200, {
          'campaignId': 'k1',
          'expectedCreators': 10,
          'entries': shortlist,
          'scoredBy': 'ai',
        });
      })
      ..on('POST /api/v1/ugc/campaigns/k1/shortlist/confirm', _confirm)
      ..on('POST /api/v1/ugc/campaigns/k1/offers', _offers)
      ..on('GET /api/v1/ugc/campaigns/k1/creators', (_) {
        return jsonResponse(200, pageJson(creators));
      })
      ..on('GET /api/v1/ugc/campaigns/k1/dashboard', (_) {
        return jsonResponse(200, _dashboard());
      })
      ..on('POST /api/v1/ugc/campaigns/k1/pay', _pay)
      ..on('GET /api/v1/ugc/campaigns/k1/payment', _payment)
      ..on('GET /api/v1/ugc/campaigns/k1/insights', (_) {
        return jsonResponse(200, insights);
      })
      ..on('GET /api/v1/ugc/campaigns/k1/report', (r) {
        reports.add(r.uri.queryParameters['format'] ?? '');
        return ResponseBody.fromBytes(
          [37, 80, 68, 70],
          200,
          headers: {
            Headers.contentTypeHeader: ['application/pdf'],
          },
        );
      })
      ..on('GET /api/v1/ugc/campaign-creators/cc1/deliverables', (_) {
        return jsonResponse(200, deliverables);
      })
      ..on('POST /api/v1/ugc/campaign-creators/cc1/uploads/presign', (r) {
        presigns++;
        presignBodies.add(server.bodyOf(r));
        final key = 'ugc/cc1/file$presigns.mp4';
        return jsonResponse(200, {
          'uploadUrl': 'https://storage.test/yougc/$key?sig=$presigns',
          'method': 'PUT',
          'headers': {'Content-Type': 'video/mp4'},
          'storageKey': key,
          'expiresAt': '2026-12-05T11:00:00Z',
        });
      })
      ..on('PUT https://storage.test/yougc/ugc/cc1/*', (r) {
        puts.add(r);
        return jsonResponse(200, null);
      })
      ..on('POST /api/v1/ugc/campaign-creators/cc1/deliverables', (r) {
        final body = server.bodyOf(r);
        submits.add(body);
        final failure = submitFailure;
        if (failure != null) return failure;
        deliverables.add(
          deliverableJson(
            'd${deliverables.length + 1}',
            type: body['type'] as String,
            scan: 'PENDING',
          ),
        );
        return jsonResponse(201, deliverables.last);
      })
      ..on('POST /api/v1/ugc/campaign-creators/cc1/insights', (r) {
        insightBodies.add(server.bodyOf(r));
        final failure = insightFailure;
        if (failure != null) return failure;
        return jsonResponse(201, {
          'id': 'i1',
          'campaignCreatorId': 'cc1',
          'postUrl': server.bodyOf(r)['postUrl'],
          'views': server.bodyOf(r)['views'],
        });
      })
      ..on('GET /api/v1/ugc/campaign-creators/cc1/insights', (_) {
        return jsonResponse(200, <Object?>[]);
      })
      // Aucun litige tant qu'un test n'en pose pas (le serveur répond par une liste vide).
      ..on(
        'GET /api/v1/ugc/campaign-creators/cc1/disputes',
        (_) => jsonResponse(200, <Object>[]),
      )
      ..on(
        'GET /api/v1/ugc/campaign-creators/cc2/disputes',
        (_) => jsonResponse(200, <Object>[]),
      )
      ..on('GET /api/v1/ugc/offers', (_) {
        return jsonResponse(200, pageJson([offer]));
      })
      ..on('GET /api/v1/ugc/offers/cc1', (_) {
        offerReads++;
        return jsonResponse(200, offer);
      })
      ..on('POST /api/v1/ugc/offers/cc1/accept', (_) {
        accepts++;
        final failure = acceptFailure;
        if (failure != null) return failure;
        offer['status'] = 'ACCEPTED';
        return jsonResponse(200, offer);
      })
      ..on('POST /api/v1/ugc/offers/cc1/decline', (_) {
        declines++;
        offer['status'] = 'DECLINED';
        return jsonResponse(200, offer);
      })
      ..on('GET /api/v1/creators/me/ugc-profile', (_) {
        final p = profile;
        return p == null
            ? problem(404, 'RESOURCE_NOT_FOUND')
            : jsonResponse(200, p);
      })
      ..on('PUT /api/v1/creators/me/ugc-profile', (r) {
        profileBodies.add(server.bodyOf(r));
        profile = {
          'id': 'p1',
          'creatorId': 'c1',
          'tier': 'MICRO',
          ...server.bodyOf(r),
        };
        return jsonResponse(200, profile);
      });
    for (final id in ['d1', 'd2']) {
      server
        ..on('POST /api/v1/ugc/deliverables/$id/approve', (_) {
          approvals.add(id);
          final failure = approveFailure;
          if (failure != null) return failure;
          final d = deliverables.firstWhere((d) => d['id'] == id);
          d['status'] = 'APPROVED';
          return jsonResponse(200, d);
        })
        ..on('POST /api/v1/ugc/deliverables/$id/request-revision', (r) {
          revisions.add(server.bodyOf(r));
          final d = deliverables.firstWhere((d) => d['id'] == id);
          d['status'] = 'REVISION';
          d['revisionCount'] = ((d['revisionCount'] as int?) ?? 0) + 1;
          d['reviewComment'] = server.bodyOf(r)['comment'];
          return jsonResponse(200, d);
        });
    }
  }

  final FakeServer server;

  Map<String, Object?> campaign = campaignJson();
  Map<String, Object?>? brief;
  int generations = 0;

  List<Map<String, Object?>> creators = [
    campaignCreatorJson('cc1', 'Léa'),
    campaignCreatorJson('cc2', 'Tom', status: 'PENDING', price: 350),
  ];

  List<Map<String, Object?>> shortlist = [
    {
      'creatorId': 'cr1',
      'displayName': 'Inès',
      'handle': 'ines',
      'platform': 'TIKTOK',
      'tier': 'MICRO',
      'avgViews': 25000,
      'engagementRate': 0.05,
      'pricePerVideo': 400,
      'brandFitScore': 0.91,
      'estimatedViews': 20000,
    },
    {
      'creatorId': 'cr2',
      'displayName': 'Hugo',
      'handle': 'hugo',
      'platform': 'INSTAGRAM',
      'tier': 'NANO',
      'avgViews': 8000,
      'engagementRate': 0.07,
      'pricePerVideo': 150,
      'brandFitScore': 0.72,
      'estimatedViews': 6000,
    },
  ];

  List<Map<String, Object?>> deliverables = [deliverableJson('d1')];

  Map<String, Object?> insights = {
    'campaignId': 'k1',
    'campaignName': 'Lancement été',
    'creatorsTotal': 2,
    'creatorsReporting': 1,
    'views': 12345,
    'likes': 800,
    'engagementRate': 0.0654,
    'cpm': 12.5,
    'estimatedMediaValue': 1500,
    'roi': 2.5,
    'ranking': [
      {
        'rank': 1,
        'campaignCreatorId': 'cc1',
        'displayName': 'Léa',
        'status': 'PAID',
        'views': 12345,
        'engagementRate': 0.0654,
        'cpm': 12.5,
      },
    ],
  };

  Map<String, Object?> offer = offerJson();

  /// Lectures de l'offre seule (`GET /ugc/offers/cc1`).
  int offerReads = 0;
  Map<String, Object?>? profile;

  /// Réponses successives de `GET /payment` (la dernière est répétée) ;
  /// `null` = 404 (pas de dépôt).
  final List<Map<String, Object?>?> paymentSeq = [null];
  final List<FutureOr<ResponseBody> Function(RequestOptions)> payBehavior = [];

  // ----- observation
  final List<Map<String, dynamic>> estimates = [];
  final List<Map<String, dynamic>> creates = [];
  final List<Map<String, dynamic>> updates = [];
  final List<Map<String, dynamic>> briefSaves = [];
  final List<Map<String, dynamic>> confirms = [];
  final List<Map<String, dynamic>> offerSends = [];
  final List<Map<String, dynamic>> cancels = [];
  final List<String> payKeys = [];
  final List<String> approvals = [];
  final List<Map<String, dynamic>> revisions = [];
  final List<Map<String, dynamic>> submits = [];
  final List<Map<String, dynamic>> presignBodies = [];
  final List<Map<String, dynamic>> insightBodies = [];
  final List<Map<String, dynamic>> profileBodies = [];
  final List<RequestOptions> puts = [];
  final List<String> reports = [];
  int presigns = 0;
  int accepts = 0;
  int declines = 0;

  // ----- pannes à injecter
  ResponseBody? briefFailure;
  ResponseBody? confirmFailure;
  ResponseBody? approveFailure;
  ResponseBody? submitFailure;
  ResponseBody? insightFailure;
  ResponseBody? acceptFailure;

  // ----------------------------------------------------------- assistant

  ResponseBody _estimate(RequestOptions r) {
    final body = server.bodyOf(r);
    estimates.add(body);
    // Règle du faux serveur : 500 € et 10 000 vues par créateur.
    int creatorsOf() {
      if (body['expectedCreators'] != null) {
        return body['expectedCreators'] as int;
      }
      if (body['budgetTotal'] != null) {
        return (body['budgetTotal'] as num) ~/ 500;
      }
      return (body['targetReach'] as int) ~/ 10000;
    }

    final n = creatorsOf();
    return jsonResponse(200, {
      'expectedCreators': n,
      'budgetTotal': n * 500,
      'estimatedReach': n * 10000,
      'avgPricePerVideo': 500,
      'avgViewsPerVideo': 10000,
      'basedOnCreatorPool': true,
    });
  }

  ResponseBody _create(RequestOptions r) {
    creates.add(server.bodyOf(r));
    campaign = {
      ...campaignJson(),
      'name': server.bodyOf(r)['name'],
      'expectedCreators': server.bodyOf(r)['expectedCreators'],
    };
    return jsonResponse(201, campaign);
  }

  ResponseBody _update(RequestOptions r) {
    updates.add(server.bodyOf(r));
    if (campaign['status'] != 'SETUP') {
      return problem(409, 'CAMPAIGN_NOT_EDITABLE');
    }
    campaign = {...campaign, 'name': server.bodyOf(r)['name']};
    return jsonResponse(200, campaign);
  }

  ResponseBody _cancel(RequestOptions r) {
    cancels.add(server.bodyOf(r));
    campaign['status'] = 'CANCELLED';
    return jsonResponse(200, campaign);
  }

  // --------------------------------------------------------------- brief

  ResponseBody _saveBrief(RequestOptions r) {
    briefSaves.add(server.bodyOf(r));
    final failure = briefFailure;
    if (failure != null) return failure;
    brief = {
      ...?brief,
      'id': 'br-manual',
      'campaignId': 'k1',
      'generatedBy': 'MANUAL',
      'updatedAt': '2026-12-02T10:00:00Z',
      ...server.bodyOf(r),
    };
    return jsonResponse(200, brief);
  }

  // ---------------------------------------------- présélection et offres

  ResponseBody _confirm(RequestOptions r) {
    confirms.add(server.bodyOf(r));
    final failure = confirmFailure;
    if (failure != null) return failure;
    campaign['status'] = 'MATCHING';
    return jsonResponse(200, creators);
  }

  ResponseBody _offers(RequestOptions r) {
    offerSends.add(server.bodyOf(r));
    return jsonResponse(202, {'queued': 1, 'alreadyQueuedOrSent': 0});
  }

  Map<String, Object?> _dashboard() => {
    'campaignId': 'k1',
    'status': campaign['status'],
    'expectedCreators': 10,
    'budgetTotal': 5000,
    'committedAmount': 400,
    'escrowedAmount': 0,
    'releasedAmount': 0,
    'targetReach': 100000,
    'estimatedReach': 80000,
    'creatorsByStatus': {'ACCEPTED': 1, 'PENDING': 1},
    'offersQueued': 1,
    'offersSent': 1,
    'contentsToReview': 1,
    'progressPercent': 25,
  };

  // ------------------------------------------------------------ paiement

  FutureOr<ResponseBody> _pay(RequestOptions r) {
    payKeys.add(
      (r.headers['Idempotency-Key'] ?? r.headers['idempotency-key'] ?? '')
          as String,
    );
    if (payBehavior.isNotEmpty) return payBehavior.removeAt(0)(r);
    return jsonResponse(200, {
      'paymentId': 'cp1',
      'paymentIntentId': 'pi_k1',
      'clientSecret': 'pi_k1_secret_x',
      'amount': 400,
      'currency': 'EUR',
      'status': 'PENDING',
    });
  }

  ResponseBody _payment(RequestOptions r) {
    final current = paymentSeq.length > 1
        ? paymentSeq.removeAt(0)
        : paymentSeq.first;
    if (current == null) return problem(404, 'NO_PAYMENT');
    if (current['status'] == 'ESCROWED') campaign['status'] = 'ACTIVE';
    return jsonResponse(200, current);
  }
}

/// Backend d'une marque avec une campagne.
(FakeUgcBackend, FakeServer) brandUgc({String status = 'SETUP'}) {
  final server = brandServer();
  final backend = FakeUgcBackend(server)
    ..campaign = campaignJson(status: status);
  return (backend, server);
}

/// Backend d'un créateur avec une offre.
(FakeUgcBackend, FakeServer) creatorUgc() {
  final server = creatorServer();
  return (FakeUgcBackend(server), server);
}
