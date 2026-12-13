import 'package:dio/dio.dart';

import 'collections_fixtures.dart';
import 'fakes.dart';
import 'pump_yougc.dart';
import 'rewards_fixtures.dart';
import 'subscription_fixtures.dart';

/// Accueil de la marque : la synthèse du serveur (`GET /brands/me/home`), plus
/// tout ce que l'accueil lit déjà (recommandations, performance, offres).
/// Le serveur calcule tout ; le faux renvoie la vue qu'on lui donne.
class FakeBrandHomeBackend {
  new(this.server, {Map<String, Object?>? home})
    : view = home ?? defaultHome() {
    server
      ..on(
        'GET /api/v1/brands/me/home',
        (_) => failure ?? jsonResponse(200, view),
      )
      ..on(
        'GET /api/v1/brands/me/performance',
        (_) => jsonResponse(200, performance),
      );
  }

  final FakeServer server;
  Map<String, Object?> view;
  ResponseBody? failure;

  Map<String, Object?> performance = {
    'bookings': {
      'total': 5,
      'active': 2,
      'completed': 2,
      'cancelled': 1,
      'disputed': 0,
    },
    'ugcCampaigns': 1,
    'spend': [
      {'currency': 'EUR', 'amount': 1200},
    ],
    'rating': {'average': 4.5, 'count': 12},
    'monthly': <Object?>[],
    'campaigns': <Object?>[],
  };

  static Map<String, Object?> defaultHome() => {
    'todo': {
      'deliveriesToReview': 2,
      'contentsToReview': 1,
      'applicationsToReview': 3,
      'quotesOffered': 1,
      'bookingsToPay': 1,
      'contractsToSign': 1,
      'meetingsNext24h': 2,
    },
    'nextDeadline': {
      'kind': 'MEETING',
      'itemId': 'm1',
      'bookingId': 'bk1',
      'bookingTitle': 'Shooting printemps',
      'title': 'Point de cadrage',
      'date': '2026-12-13',
      'startsAt': '2026-12-13T14:00:00Z',
    },
    'escrow': [
      {'currency': 'EUR', 'amount': 540},
    ],
    'escrowPayments': 3,
    'liveCampaign': {
      'id': 'k1',
      'name': 'Lancement été',
      'status': 'ACTIVE',
      'currency': 'EUR',
      'budgetTotal': 720,
      'committedAmount': 600,
      'committedPercent': 83,
      'budgetAlert': true,
      'creatorsExpected': 3,
      'creatorsDelivered': 2,
      'creatorsReporting': 2,
      'views': 30000,
      'roi': 0.5,
      'engagementRate': 0.07,
    },
    'bestContent': {
      'campaignId': 'k1',
      'campaignName': 'Lancement été',
      'campaignCreatorId': 'cc2',
      'creatorName': 'Léa Martin',
      'views': 20000,
      'engagementRate': 0.03,
      'postUrl': 'https://www.tiktok.com/@lea/video/1',
    },
  };

  /// Une marque sans rien en attente ni campagne.
  static Map<String, Object?> emptyHome() => {
    'todo': {
      'deliveriesToReview': 0,
      'contentsToReview': 0,
      'applicationsToReview': 0,
      'quotesOffered': 0,
      'bookingsToPay': 0,
      'contractsToSign': 0,
      'meetingsNext24h': 0,
    },
    'escrow': <Object?>[],
    'escrowPayments': 0,
  };
}

/// Une marque connectée avec l'accueil complet : synthèse, recommandations,
/// récemment vus, offres et abonnement.
(FakeServer, FakeBrandHomeBackend, FakeCollectionsBackend) brandHome({
  Map<String, Object?>? home,
}) {
  final (server, collections) = brandCollections();
  FakeRewardsBackend(server);
  FakeSubscriptionBackend(server);
  return (server, FakeBrandHomeBackend(server, home: home), collections);
}
