import 'fakes.dart';
import 'pump_yougc.dart';

/// Profil créateur complet renvoyé par `GET /creators/me` ou `/creators/{id}`.
Map<String, Object?> creatorJson({
  String id = 'c1',
  String verification = 'VERIFIED',
  List<Map<String, Object?>>? portfolio,
  List<Map<String, Object?>>? availability,
  String username = 'lea.m',
}) => {
  'id': id,
  'displayName': 'Léa Martin',
  'username': username,
  'bio': 'Photographe de mode basée à Lyon.',
  'primaryRole': 'PHOTOGRAPHER',
  'secondaryRoles': ['VIDEOGRAPHER'],
  'location': 'Lyon',
  'country': 'FR',
  'budgetTier': 'STANDARD',
  'rateMin': 150,
  'rateMax': 400.5,
  'currency': 'EUR',
  'available': true,
  'experienceYears': 5,
  'ratingAvg': 4.5,
  'ratingCount': 12,
  'tier': 'MICRO',
  'verificationStatus': verification,
  'portfolio':
      portfolio ??
      [
        {
          'id': 'p1',
          'mediaUrl': 'https://cdn.test/p1.jpg',
          'mediaType': 'IMAGE',
          'title': 'Shooting été',
          'position': 0,
        },
        {
          'id': 'p2',
          'mediaUrl': 'https://cdn.test/p2.mp4',
          'mediaType': 'VIDEO',
          'title': 'Making of',
          'position': 1,
        },
      ],
  'availability':
      availability ??
      [
        {'startDate': '2027-03-01', 'endDate': '2027-03-10', 'kind': 'BLOCKED'},
        {
          'startDate': '2027-04-01',
          'endDate': '2027-04-30',
          'kind': 'AVAILABLE',
        },
      ],
};

Map<String, Object?> summaryJson(
  int n, {
  String role = 'PHOTOGRAPHER',
  double rating = 4.5,
  int ratingCount = 12,
  bool available = true,
}) => {
  'id': 'c$n',
  'displayName': 'Créateur $n',
  'username': 'creator$n',
  'primaryRole': role,
  'location': 'Paris',
  'country': 'FR',
  'rateMin': 100,
  'rateMax': 250.5,
  'currency': 'EUR',
  'available': available,
  'ratingAvg': rating,
  'ratingCount': ratingCount,
  'tier': 'MICRO',
  'verificationStatus': 'VERIFIED',
};

Map<String, Object?> pageJson(
  List<Map<String, Object?>> content, {
  int page = 0,
  int? total,
  int size = 20,
}) => {
  'content': content,
  'page': page,
  'size': size,
  'totalElements': total ?? content.length,
  'totalPages': ((total ?? content.length) / size).ceil(),
};

/// Catalogue de départ.
FakeServer withCatalog(FakeServer server) => server
  ..on(
    'GET /api/v1/production-types',
    (_) => jsonResponse(200, [
      {
        'id': 't1',
        'name': 'Shooting mode',
        'category': 'PHOTO_PRODUCTION',
        'complexity': 'STANDARD',
        'description': 'Séance photo pour une collection.',
        'campaign': false,
        'active': true,
        'bookingModes': ['SUGGEST', 'BUILD'],
        'defaultRoles': [
          {'role': 'PHOTOGRAPHER', 'required': true, 'quantity': 1},
          {'role': 'MUA', 'required': false, 'quantity': 2},
        ],
      },
      {
        'id': 't2',
        'name': 'Campagne 360',
        'category': 'CAMPAIGN_PRODUCTION',
        'complexity': 'ADVANCED',
        'campaign': true,
        'active': true,
        'bookingModes': ['CURATED'],
        'defaultRoles': <Object?>[],
      },
    ]),
  )
  ..on(
    'GET /api/v1/campaign-sizes',
    (_) => jsonResponse(200, [
      {
        'id': 's1',
        'size': 'S',
        'minBudget': 1000,
        'maxBudget': 2500,
        'minPhotos': 5,
        'maxPhotos': 10,
        'minVideos': 0,
        'maxVideos': 0,
        'currency': 'EUR',
        'description': 'Petite campagne',
      },
    ]),
  )
  ..on(
    'GET /api/v1/rate-ranges',
    (_) => jsonResponse(200, [
      {
        'role': 'PHOTOGRAPHER',
        'budgetTier': 'BUDGET_FRIENDLY',
        'minRate': 100,
        'maxRate': 250,
        'currency': 'EUR',
      },
      {
        'role': 'PHOTOGRAPHER',
        'budgetTier': 'PREMIUM',
        'minRate': 600,
        'maxRate': 1500,
        'currency': 'EUR',
      },
    ]),
  );

/// Backend d'une marque avec créateurs, profil marque et catalogue.
FakeServer brandServer({int creators = 3}) {
  final server = withCatalog(serverFor('BRAND'))
    ..on('GET /api/v1/brands/me', (_) => jsonResponse(200, _brandJson))
    ..on('PUT /api/v1/brands/me', (r) => jsonResponse(200, _brandJson))
    ..on(
      'GET /api/v1/creators',
      (r) => jsonResponse(
        200,
        pageJson([for (var i = 0; i < creators; i++) summaryJson(i)]),
      ),
    )
    ..on('GET /api/v1/creators/c1', (_) => jsonResponse(200, creatorJson()));
  return server;
}

const _brandJson = <String, Object?>{
  'id': 'b1',
  'companyName': 'Acme',
  'industry': 'Mode',
  'website': 'https://acme.example',
  'description': 'Marque de vêtements.',
  'logoUrl': 'https://acme.example/logo.png',
  'location': 'Paris',
  'targetGeo': {'FR': 0.6, 'BE': 0.4},
  'targetAge': {'18-24': 1},
  'defaultBudget': 5000,
  'currency': 'EUR',
};

/// Backend d'un créateur (profil, portfolio, disponibilités).
FakeServer creatorServer({String verification = 'VERIFIED'}) =>
    serverFor('CREATOR', verification: verification)..on(
      'GET /api/v1/creators/me',
      (_) => jsonResponse(200, creatorJson(verification: verification)),
    );
