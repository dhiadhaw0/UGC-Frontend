import 'package:dio/dio.dart';

import 'content_fixtures.dart';
import 'enrichment_fixtures.dart';
import 'f2_fixtures.dart';
import 'fakes.dart';
import 'onboarding_fixtures.dart';
import 'pump_yougc.dart';
import 'review_fixtures.dart';
import 'wallet_fixtures.dart';

/// Accueil du créateur : les compléments du serveur (`GET /creators/me/home`)
/// et tout ce que l'accueil relit déjà (performance, gains, portefeuille,
/// offres, missions, agenda, avis, profil enrichi, conseils).
///
/// Chaque faux renvoie la vue qu'on lui donne : le serveur calcule tout.
class FakeCreatorHomeBackend {
  new(
    this.server, {
    Map<String, Object?>? home,
    String walletMode = 'WALLET',
    Map<String, bool>? onboardingSteps,
  }) : view = home ?? defaultHome() {
    server
      ..on(
        'GET /api/v1/creators/me/home',
        (_) => failure ?? jsonResponse(200, view),
      )
      ..on(
        'GET /api/v1/creators/me/performance',
        (_) => jsonResponse(200, performance),
      )
      ..on(
        'GET /api/v1/creators/me/earnings',
        (_) => jsonResponse(200, earnings),
      )
      ..on('GET /api/v1/ugc/offers', (_) => jsonResponse(200, pageJson(offers)))
      ..on('GET /api/v1/jobs', (r) {
        jobSearches.add(r.uri.queryParameters);
        return jsonResponse(200, pageJson(jobs));
      })
      ..on('GET /api/v1/calendar', (r) {
        calendarRequests.add(r.uri.queryParameters);
        return jsonResponse(200, calendarItems);
      });
    wallet = FakeWalletBackend(server, mode: walletMode)..available = 20;
    content = FakeContentBackend(server);
    reviews = FakeReviewBackend(server, reviews: [...defaultReviews]);
    enrichment = FakeEnrichmentBackend(server, initial: defaultEnrichment());
    onboarding = FakeOnboardingBackend(
      server,
      steps: {
        'PROFILE': true,
        'PORTFOLIO': true,
        'RATES': false,
        'PAYOUT': true,
        'VERIFIED': true,
        ...?onboardingSteps,
      },
    );
  }

  final FakeServer server;
  Map<String, Object?> view;
  ResponseBody? failure;
  late final FakeWalletBackend wallet;
  late final FakeContentBackend content;
  late final FakeReviewBackend reviews;
  late final FakeEnrichmentBackend enrichment;
  late final FakeOnboardingBackend onboarding;

  final jobSearches = <Map<String, dynamic>>[];
  final calendarRequests = <Map<String, dynamic>>[];

  Map<String, Object?> performance = {
    'bookings': {
      'total': 4,
      'active': 1,
      'completed': 3,
      'cancelled': 0,
      'disputed': 0,
    },
    'ugcCampaignsDone': 2,
    'net': [
      {'currency': 'EUR', 'amount': 425},
    ],
    'rating': {'average': 4.5, 'count': 12},
    'monthly': [
      {'month': '2026-10', 'currency': 'EUR', 'amount': 125, 'count': 1},
      {'month': '2026-12', 'currency': 'EUR', 'amount': 300, 'count': 2},
    ],
  };

  Map<String, Object?> earnings = {
    'totals': [
      {
        'currency': 'EUR',
        'inEscrow': 300,
        'released': 425,
        'platformFees': 75,
        'refunded': 0,
      },
    ],
    'items': {
      'content': <Object?>[],
      'page': 0,
      'size': 20,
      'totalElements': 0,
      'totalPages': 0,
    },
  };

  /// Livraison en retard de 2 jours, livraison demain, offre qui expire demain.
  List<Map<String, Object?>> offers = [
    {
      'campaignCreatorId': 'cc1',
      'campaignName': 'Lancement été',
      'status': 'ACCEPTED',
      'deliveryDeadline': '2026-12-11T10:00:00',
    },
    {
      'campaignCreatorId': 'cc3',
      'campaignName': 'Campagne hiver',
      'status': 'ACCEPTED',
      'deliveryDeadline': '2026-12-14T10:00:00',
    },
    {
      'campaignCreatorId': 'cc2',
      'campaignName': 'Campagne rentrée',
      'status': 'PENDING',
      'offerExpiresAt': '2026-12-14T18:00:00Z',
    },
  ];

  List<Map<String, Object?>> jobs = [
    {
      'id': 'j1',
      'brandName': 'Atelier Acme',
      'title': 'Photographe produit',
      'requiredRole': 'PHOTOGRAPHER',
      'budgetMin': 300,
      'budgetMax': 600,
      'currency': 'EUR',
      'applyUntil': '2026-12-20T10:00:00',
      'status': 'OPEN',
    },
  ];

  List<Map<String, Object?>> calendarItems = [
    {
      'kind': 'TASK',
      'id': 't1',
      'bookingId': 'bk1',
      'title': 'Préparer le moodboard',
      'date': '2026-12-14',
      'allDay': true,
    },
    {
      'kind': 'MEETING',
      'id': 'm1',
      'bookingId': 'bk1',
      'bookingTitle': 'Shooting printemps',
      'title': 'Point de cadrage',
      'date': '2026-12-15',
      'startsAt': '2026-12-15T14:00:00Z',
      'durationMinutes': 30,
    },
  ];

  static final List<Map<String, Object?>> defaultReviews = [
    publicReview(
      id: 'r1',
      rating: 4,
      comment: 'Livraison rapide et soignée',
      canReply: true,
    ),
  ];

  static Map<String, Object?> defaultEnrichment() => enrichmentJson(
    stats: {
      'completedBookings': 8,
      'finishedBookings': 9,
      'successPercent': 89,
      'respondedInvitations': 5,
      'avgResponseHours': 3,
    },
    badges: ['VERIFIED', 'FAST_RESPONDER'],
  );

  static Map<String, Object?> defaultHome() => {
    'profileViewsLast7Days': 12,
    'estimatedValidationDays': 3,
  };
}

/// Un créateur validé avec l'accueil complet.
(FakeServer, FakeCreatorHomeBackend) creatorHome({
  Map<String, Object?>? home,
  String walletMode = 'WALLET',
  Map<String, bool>? onboardingSteps,
  String verification = 'VERIFIED',
}) {
  final server = creatorServer(verification: verification);
  return (
    server,
    FakeCreatorHomeBackend(
      server,
      home: home,
      walletMode: walletMode,
      onboardingSteps: onboardingSteps,
    ),
  );
}
