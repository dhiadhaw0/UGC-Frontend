import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/preferences/app_preferences.dart';

import 'helpers/f2_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/pump_yougc.dart';
import 'helpers/ui_helpers.dart';

/// Mes gains (`GET /creators/me/earnings`) : tout vient du serveur.
void main() {
  Future<void> open(WidgetTester tester, FakeServer server, String path) =>
      openAt(
        tester,
        server,
        path,
        overrides: [
          preferencesStoreProvider.overrideWithValue(MemoryPreferencesStore()),
        ],
      );

  Map<String, dynamic> share(
    String id, {
    String status = 'RELEASED',
    String source = 'BOOKING',
    num amount = 500,
    num? fee = 75,
    num? net = 425,
  }) => {
    'splitId': id,
    'source': source,
    'bookingId': source == 'BOOKING' ? 'b-$id' : null,
    'campaignId': source == 'CAMPAIGN' ? 'k-$id' : null,
    'campaignName': source == 'CAMPAIGN' ? 'Lancement été' : null,
    'status': status,
    'amount': amount,
    'platformFee': fee,
    'netAmount': net,
    'currency': 'EUR',
    'releasedAt': status == 'RELEASED' ? '2026-12-01T10:00:00Z' : null,
    'createdAt': '2026-11-20T10:00:00Z',
  };

  Map<String, dynamic> view(
    List<Map<String, dynamic>> items, {
    int page = 0,
    int totalPages = 1,
  }) => {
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
      'content': items,
      'page': page,
      'size': 20,
      'totalElements': items.length,
      'totalPages': totalPages,
    },
  };

  testWidgets(
    'affiche les totaux et chaque part tels que le serveur les donne',
    (tester) async {
      final server = creatorServer()
        ..on(
          'GET /api/v1/creators/me/earnings',
          (_) => jsonResponse(
            200,
            view([
              share('s1'),
              share('s2', status: 'PENDING', amount: 300, fee: null, net: null),
              share('s3', source: 'CAMPAIGN'),
            ]),
          ),
        );

      await open(tester, server, '/creator/me/earnings');

      expect(text('Déjà reçu (net)'), findsOneWidget);
      expect(text('425,00'), findsWidgets);
      expect(text('Bloqué, à venir'), findsOneWidget);
      expect(text('300,00'), findsWidgets);
      expect(text('Commission retenue'), findsOneWidget);
      expect(find.text('Mission'), findsNWidgets(2));
      expect(text('Campagne : Lancement été'), findsOneWidget);
      // une part encore en séquestre n'a ni commission ni net (le serveur ne les donne pas)
      expect(text('Commission : 75,00'), findsNWidgets(2));
      expect(text('Net reçu : 425,00'), findsNWidgets(2));
    },
  );

  testWidgets('un pourboire est nommé comme tel', (tester) async {
    final server = creatorServer()
      ..on(
        'GET /api/v1/creators/me/earnings',
        (_) => jsonResponse(
          200,
          view([
            share('s1', source: 'GRATUITY')..['bookingId'] = 'b-s1',
          ]),
        ),
      );

    await open(tester, server, '/creator/me/earnings');

    expect(text('Pourboire ou bonus'), findsOneWidget);
    expect(find.text('Mission'), findsNothing);
  });

  testWidgets('aucun gain : message vide', (tester) async {
    final server = creatorServer()
      ..on(
        'GET /api/v1/creators/me/earnings',
        (_) => jsonResponse(200, {
          'totals': <Object>[],
          'items': {
            'content': <Object>[],
            'page': 0,
            'size': 20,
            'totalElements': 0,
            'totalPages': 0,
          },
        }),
      );

    await open(tester, server, '/creator/me/earnings');

    expect(
      text(
        'Aucun gain pour l’instant : une part apparaît dès qu’une marque a '
        'payé une mission.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('erreur : « Réessayer » relit', (tester) async {
    final server = creatorServer();
    var calls = 0;
    server.on('GET /api/v1/creators/me/earnings', (_) {
      calls++;
      return calls == 1
          ? problem(500, 'INTERNAL_ERROR')
          : jsonResponse(200, view([share('s1')]));
    });

    await open(tester, server, '/creator/me/earnings');
    await tapLabel(tester, 'Réessayer');

    expect(text('Déjà reçu (net)'), findsOneWidget);
  });

  testWidgets('« Voir plus » charge la page suivante sans doublon', (
    tester,
  ) async {
    final server = creatorServer();
    final pages = <String>[];
    server.on('GET /api/v1/creators/me/earnings', (r) {
      final page = r.uri.queryParameters['page'] ?? '0';
      final size = r.uri.queryParameters['size'];
      if (size != '1') pages.add(page);
      return jsonResponse(
        200,
        page == '0'
            ? view([share('s1')], totalPages: 2)
            : view(
                [share('s1'), share('s9', amount: 120, fee: 18, net: 102)],
                page: 1,
                totalPages: 2,
              ),
      );
    });

    await open(tester, server, '/creator/me/earnings');
    expect(text('Part : 500,00'), findsOneWidget);
    await tapLabel(tester, 'Voir plus');

    expect(pages, ['0', '1']);
    expect(text('Part : 500,00'), findsOneWidget); // pas de doublon
    expect(text('Part : 120,00'), findsOneWidget);
  });

  testWidgets('le profil créateur mène aux gains', (tester) async {
    final server = creatorServer()
      ..on(
        'GET /api/v1/creators/me/earnings',
        (_) => jsonResponse(200, view([share('s1')])),
      );

    await open(tester, server, '/creator/me');
    await tapLabel(tester, 'Mes gains');

    expect(text('Déjà reçu (net)'), findsOneWidget);
  });
}
