import 'package:dio/dio.dart';

import 'f2_fixtures.dart';
import 'fakes.dart';
import 'market_fixtures.dart';
import 'pump_yougc.dart';

/// Page publique d'une marque telle que le serveur la renvoie.
Map<String, Object?> brandPublicJson({
  int ratingCount = 3,
  double ratingAvg = 4.5,
  int published = 4,
  int filled = 2,
  int completed = 1,
  int paid = 1,
  int? paymentHours = 6,
}) => {
  'id': 'b1',
  'companyName': 'Acme',
  'industry': 'Mode',
  'website': 'https://acme.test',
  'description': 'Marque de prêt-à-porter tunisienne.',
  'location': 'Tunis',
  'ratingAvg': ratingAvg,
  'ratingCount': ratingCount,
  'stats': {
    'publishedJobs': published,
    'filledJobs': filled,
    'completedBookings': completed,
    'paidBookings': paid,
    'avgPaymentHours': ?paymentHours,
  },
};

Map<String, Object?> publicJob(String id, String title, String status) => {
  'id': id,
  'brandId': 'b1',
  'brandName': 'Acme',
  'title': title,
  'requiredRole': 'PHOTOGRAPHER',
  'budgetMin': 400,
  'budgetMax': 900,
  'currency': 'EUR',
  'remote': true,
  'status': status,
};

/// Backend de la page publique de la marque `b1` (missions : 2 par page).
class FakeBrandPublicBackend {
  new(this.server, {required this.page, required this.jobs}) {
    server
      ..on(
        'GET /api/v1/brands/b1/public',
        (_) => pageFailure ?? jsonResponse(200, page),
      )
      ..on('GET /api/v1/brands/b1/jobs', (r) {
        final index = int.parse(r.uri.queryParameters['page'] ?? '0');
        final from = index * 2;
        final slice = from >= jobs.length
            ? <Map<String, Object?>>[]
            : jobs.sublist(from, (from + 2).clamp(0, jobs.length));
        return jsonResponse(
          200,
          pageJson(slice, page: index, total: jobs.length, size: 2),
        );
      })
      ..on(
        'GET /api/v1/brands/b1/reviews',
        (_) => jsonResponse(200, pageJson([])),
      );
  }

  final FakeServer server;
  final Map<String, Object?> page;
  final List<Map<String, Object?>> jobs;
  ResponseBody? pageFailure;
}

/// Un créateur connecté qui consulte la marque `b1`.
(FakeServer, FakeBrandPublicBackend) creatorSeesBrand({
  Map<String, Object?>? page,
  List<Map<String, Object?>>? jobs,
}) {
  final (server, _) = creatorMarket();
  return (
    server,
    FakeBrandPublicBackend(
      server,
      page: page ?? brandPublicJson(),
      jobs:
          jobs ??
          [
            publicJob('j1', 'Shooting lookbook printemps', 'OPEN'),
            publicJob('j2', 'Vidéo de lancement', 'FILLED'),
            publicJob('j3', 'Reels été', 'FILLED'),
          ],
    ),
  );
}
