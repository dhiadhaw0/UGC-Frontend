import 'package:dio/dio.dart';

import 'f2_fixtures.dart';
import 'fakes.dart';
import 'pump_yougc.dart';

/// Créateur tel que le serveur le résume dans les vues de la place de marché.
Map<String, Object?> marketCreator({
  String id = 'c1',
  String name = 'Lina Photo',
}) => {
  'id': id,
  'displayName': name,
  'username': 'lina',
  'primaryRole': 'PHOTOGRAPHER',
  'ratingAvg': 4.8,
  'ratingCount': 12,
};

/// Backend de la place de marché : missions, candidatures, services, devis.
///
/// Garde l'état en mémoire : une action change ce que les lectures suivantes
/// renvoient, comme le vrai serveur. Les requêtes sont lisibles via [server].
class FakeMarketBackend {
  new(this.server) {
    server
      // ------------------------------------------------------- missions
      ..on('GET /api/v1/jobs/mine', (_) => jsonResponse(200, pageJson(jobs)))
      ..on('GET /api/v1/jobs', (r) {
        jobSearches.add(r.uri.queryParameters);
        return jsonResponse(200, pageJson(jobs));
      })
      ..on('POST /api/v1/jobs', (r) {
        final body = server.bodyOf(r);
        createdJobs.add(body);
        final job = {
          'id': 'j${jobs.length + 1}',
          'brandName': 'Acme',
          'status': 'OPEN',
          'applicationCount': 0,
          'currency': 'EUR',
          ...body,
        };
        jobs.add(job);
        return jsonResponse(200, job);
      })
      ..on('GET /api/v1/jobs/j1', (_) => jsonResponse(200, jobs.first))
      ..on(
        'GET /api/v1/jobs/j1/applications',
        (_) => jsonResponse(200, applications),
      )
      ..on('POST /api/v1/jobs/j1/applications', (r) {
        final body = server.bodyOf(r);
        applyBodies.add(body);
        final failure = applyFailure;
        if (failure != null) return failure;
        final application = {
          'id': 'a9',
          'jobId': 'j1',
          'jobTitle': jobs.first['title'],
          'status': 'SUBMITTED',
          'currency': 'EUR',
          ...body,
        };
        jobs.first['myApplication'] = application;
        return jsonResponse(200, application);
      })
      ..on('POST /api/v1/job-applications/a1/shortlist', (_) {
        _setApplication('a1', 'SHORTLISTED');
        return jsonResponse(200, _application('a1'));
      })
      ..on('POST /api/v1/job-applications/a2/reject', (_) {
        _setApplication('a2', 'REJECTED');
        return jsonResponse(200, _application('a2'));
      })
      ..on('POST /api/v1/job-applications/a1/accept', (r) {
        hireKeys.add('${r.headers['Idempotency-Key']}');
        if (hireFailures > 0) {
          hireFailures--;
          return problem(503, 'SERVICE_UNAVAILABLE');
        }
        _setApplication('a1', 'ACCEPTED');
        _application('a1')['bookingId'] = 'bk1';
        jobs.first['status'] = 'FILLED';
        return jsonResponse(200, _application('a1'));
      })
      // ------------------------------------------------------- services
      ..on('GET /api/v1/gigs', (r) {
        gigSearches.add(r.uri.queryParameters);
        return jsonResponse(200, pageJson([gig]));
      })
      ..on('GET /api/v1/gigs/g1', (_) => jsonResponse(200, gig))
      ..on('POST /api/v1/gigs/g1/orders', (r) {
        final body = server.bodyOf(r);
        orders.add({...body, 'key': r.headers['Idempotency-Key']});
        return jsonResponse(200, {
          'id': 'o1',
          'gigId': 'g1',
          'packageId': body['packageId'],
          'bookingId': 'bk2',
          'price': 150,
          'currency': 'EUR',
          'deliveryDays': 3,
        });
      })
      ..on('GET /api/v1/creators/me/gigs', (_) {
        return jsonResponse(200, pageJson([gig]));
      })
      ..on('POST /api/v1/gigs', (r) {
        final body = server.bodyOf(r);
        createdGigs.add(body);
        return jsonResponse(200, {
          'id': 'g2',
          'status': 'DRAFT',
          'currency': 'EUR',
          ...body,
          'packages': [
            for (final (i, p) in (body['packages'] as List).indexed)
              {'id': 'p$i', 'currency': 'EUR', ...(p as Map<String, dynamic>)},
          ],
        });
      })
      ..on('GET /api/v1/gigs/g2', (_) => jsonResponse(200, createdGig()))
      // ---------------------------------------------------------- devis
      ..on('GET /api/v1/quotes', (_) => jsonResponse(200, pageJson([quote])))
      ..on('GET /api/v1/quotes/q1', (_) => jsonResponse(200, quote))
      ..on('POST /api/v1/quotes', (r) {
        final body = server.bodyOf(r);
        requestedQuotes.add(body);
        return jsonResponse(200, {
          ...quote,
          'id': 'q1',
          'status': 'REQUESTED',
          'title': body['title'],
          'description': body['description'],
          'conversationId': 'cv1',
        });
      })
      ..on('POST /api/v1/quotes/q1/offer', (r) {
        final body = server.bodyOf(r);
        offers.add(body);
        quote
          ..['status'] = 'OFFERED'
          ..['price'] = body['price']
          ..['deliveryDays'] = body['deliveryDays'];
        return jsonResponse(200, quote);
      })
      ..on('POST /api/v1/quotes/q1/accept', (r) {
        acceptKeys.add('${r.headers['Idempotency-Key']}');
        quote
          ..['status'] = 'ACCEPTED'
          ..['bookingId'] = 'bk3';
        return jsonResponse(200, quote);
      })
      ..on('POST /api/v1/quotes/q1/decline', (_) {
        quote['status'] = 'DECLINED';
        return jsonResponse(200, quote);
      })
      ..on('GET /api/v1/creators/c1', (_) => jsonResponse(200, creatorJson()));
  }

  final FakeServer server;

  final List<Map<String, Object?>> jobs = [
    {
      'id': 'j1',
      'brandId': 'b1',
      'brandName': 'Acme',
      'title': 'Shooting lookbook printemps',
      'description': 'Douze looks en studio, retouches comprises.',
      'requiredRole': 'PHOTOGRAPHER',
      'budgetMin': 400,
      'budgetMax': 900,
      'currency': 'EUR',
      'remote': false,
      'location': 'Paris',
      'status': 'OPEN',
      'applicationCount': 2,
    },
  ];

  final List<Map<String, Object?>> applications = [
    {
      'id': 'a1',
      'jobId': 'j1',
      'jobTitle': 'Shooting lookbook printemps',
      'creator': marketCreator(),
      'price': 800,
      'currency': 'EUR',
      'deliveryDays': 10,
      'message': 'Je livre sous dix jours.',
      'status': 'SUBMITTED',
    },
    {
      'id': 'a2',
      'jobId': 'j1',
      'jobTitle': 'Shooting lookbook printemps',
      'creator': marketCreator(id: 'c2', name: 'Marc Image'),
      'price': 500,
      'currency': 'EUR',
      'deliveryDays': 20,
      'message': 'Mon tarif est plus bas.',
      'status': 'SUBMITTED',
    },
  ];

  final Map<String, Object?> gig = {
    'id': 'g1',
    'creator': marketCreator(),
    'title': 'Portrait corporate',
    'description': 'Séance de 45 minutes, dix photos retouchées.',
    'role': 'PHOTOGRAPHER',
    'status': 'ACTIVE',
    'fromPrice': 150,
    'currency': 'EUR',
    'ordersCount': 4,
    'packages': [
      {
        'id': 'pk1',
        'tier': 'BASIC',
        'name': 'Essentiel',
        'description': 'Cinq photos retouchées.',
        'price': 150,
        'currency': 'EUR',
        'deliveryDays': 3,
        'revisions': 1,
      },
      {
        'id': 'pk2',
        'tier': 'PREMIUM',
        'name': 'Complet',
        'description': 'Vingt photos et un reel.',
        'price': 400,
        'currency': 'EUR',
        'deliveryDays': 7,
        'revisions': 3,
      },
    ],
  };

  final Map<String, Object?> quote = {
    'id': 'q1',
    'brandName': 'Acme',
    'creator': marketCreator(),
    'title': 'Vidéo produit',
    'description': 'Une vidéo de trente secondes pour notre nouveau sac.',
    'status': 'REQUESTED',
    'currency': 'EUR',
    'conversationId': 'cv1',
  };

  // Ce que le serveur a reçu.
  final List<Map<String, dynamic>> createdJobs = [];
  final List<Map<String, dynamic>> applyBodies = [];
  final List<Map<String, dynamic>> createdGigs = [];
  final List<Map<String, dynamic>> requestedQuotes = [];
  final List<Map<String, dynamic>> offers = [];
  final List<Map<String, Object?>> orders = [];
  final List<Map<String, String>> jobSearches = [];
  final List<Map<String, String>> gigSearches = [];
  final List<String> hireKeys = [];
  final List<String> acceptKeys = [];

  /// Nombre de réponses 503 à servir avant de laisser passer l'embauche.
  int hireFailures = 0;
  ResponseBody? applyFailure;

  Map<String, Object?> _application(String id) =>
      applications.firstWhere((a) => a['id'] == id);

  void _setApplication(String id, String status) =>
      _application(id)['status'] = status;

  Map<String, Object?> createdGig() => {
    'id': 'g2',
    'status': 'DRAFT',
    'creator': marketCreator(),
    ...createdGigs.last,
    'packages': [
      for (final (i, p) in (createdGigs.last['packages'] as List).indexed)
        {'id': 'p$i', 'currency': 'EUR', ...(p as Map<String, dynamic>)},
    ],
  };
}

/// Serveur d'une marque avec la place de marché.
(FakeServer, FakeMarketBackend) brandMarket() {
  final server = brandServer();
  return (server, FakeMarketBackend(server));
}

/// Serveur d'un créateur avec la place de marché.
(FakeServer, FakeMarketBackend) creatorMarket() {
  final server = creatorServer();
  return (server, FakeMarketBackend(server));
}
