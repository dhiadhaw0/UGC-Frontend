import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/preferences/app_preferences.dart';

import 'helpers/f2_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/pump_yougc.dart';
import 'helpers/ui_helpers.dart';

/// Tableaux de bord de performance (`GET /brands/me/performance`,
/// `GET /creators/me/performance`) : tout vient du serveur, l'écran ne calcule rien.
void main() {
  Future<void> open(
    WidgetTester tester,
    FakeServer server,
    String path, {
    String? language,
  }) async {
    final prefs = MemoryPreferencesStore();
    if (language != null) prefs.data['yougc.language'] = language;
    await openAt(
      tester,
      server,
      path,
      overrides: [preferencesStoreProvider.overrideWithValue(prefs)],
    );
  }

  Map<String, dynamic> campaign(
    String id,
    String name,
    String status, {
    bool measured = true,
  }) => {
    'campaignId': id,
    'name': name,
    'status': status,
    'currency': 'EUR',
    'budgetTotal': 2000,
    'creatorsTotal': 3,
    'creatorsReporting': measured ? 2 : 0,
    'views': measured ? 30000 : 0,
    if (measured) ...{
      'engagementRate': 0.07,
      'reportedSpend': 400,
      'cpm': 13.33,
      'roi': 0.5,
    },
  };

  Map<String, dynamic> brandView() => {
    'bookings': {
      'total': 5,
      'active': 2,
      'completed': 2,
      'cancelled': 1,
      'disputed': 0,
    },
    'ugcCampaigns': 2,
    'spend': [
      {'currency': 'EUR', 'amount': 1200},
      {'currency': 'TND', 'amount': 300},
    ],
    'rating': {'average': 4.5, 'count': 12},
    'monthly': [
      {'month': '2026-10', 'currency': 'EUR', 'amount': 400, 'count': 1},
      {'month': '2026-11', 'currency': 'EUR', 'amount': 800, 'count': 2},
    ],
    'campaigns': [
      campaign('k1', 'Lancement été', 'COMPLETED'),
      campaign('k2', 'Campagne rentrée', 'ACTIVE', measured: false),
    ],
    'averageRoi': 0.5,
  };

  Map<String, dynamic> creatorView() => {
    'bookings': {
      'total': 4,
      'active': 1,
      'completed': 3,
      'cancelled': 0,
      'disputed': 0,
    },
    'ugcCampaignsDone': 2,
    'net': [
      {'currency': 'EUR', 'amount': 1450},
    ],
    'rating': {'average': 4.8, 'count': 6},
    'monthly': [
      {'month': '2026-11', 'currency': 'EUR', 'amount': 1450, 'count': 3},
    ],
    'ugcViews': 12500,
    'ugcEngagementRate': 0.052,
  };

  FakeServer brandWorld([Map<String, dynamic>? view]) => brandServer()
    ..on(
      'GET /api/v1/brands/me/performance',
      (_) => jsonResponse(200, view ?? brandView()),
    );

  FakeServer creatorWorld([Map<String, dynamic>? view]) => creatorServer()
    ..on(
      'GET /api/v1/creators/me/performance',
      (_) => jsonResponse(200, view ?? creatorView()),
    );

  group('marque', () {
    testWidgets('affiche dépenses, avis, historique et campagnes du serveur', (
      tester,
    ) async {
      await open(tester, brandWorld(), '/brand/performance');

      expect(text('Argent engagé'), findsNWidgets(2)); // une carte par devise
      expect(text('1 200,00'), findsOneWidget);
      expect(text('300,000'), findsOneWidget);
      expect(text('Avis reçus : 12'), findsOneWidget);
      expect(text('4,5'), findsOneWidget);
      expect(text('novembre 2026'), findsOneWidget);
      expect(text('octobre 2026'), findsOneWidget);
      expect(text('2 opération(s)'), findsOneWidget);
      expect(text('ROI moyen mesuré'), findsOneWidget);
      expect(text('Lancement été'), findsOneWidget);
      expect(text('Campagne rentrée'), findsOneWidget);
      expect(text('30 000'), findsOneWidget);
      expect(text('7 %'), findsOneWidget);
      expect(text('Contenus mesurés : 2 sur 3'), findsOneWidget);
      // la campagne sans contenu mesuré ne montre ni ROI ni CPM inventés
      expect(text('Pas encore de mesure'), findsOneWidget);
      expect(text('ROI estimé'), findsOneWidget);
    });

    testWidgets('sans historique : message vide, pas de chiffres', (
      tester,
    ) async {
      final empty = {
        'bookings': {
          'total': 0,
          'active': 0,
          'completed': 0,
          'cancelled': 0,
          'disputed': 0,
        },
        'ugcCampaigns': 0,
        'spend': <Object>[],
        'rating': {'count': 0},
        'monthly': <Object>[],
        'campaigns': <Object>[],
      };
      await open(tester, brandWorld(empty), '/brand/performance');

      expect(text('Aucune campagne UGC pour l’instant.'), findsOneWidget);
      expect(text('Argent engagé'), findsNothing);
    });

    testWidgets('une erreur propose Réessayer et recharge', (tester) async {
      var calls = 0;
      final server = brandServer()
        ..on('GET /api/v1/brands/me/performance', (_) {
          calls++;
          return calls == 1
              ? jsonResponse(500, {'status': 500, 'title': 'boom'})
              : jsonResponse(200, brandView());
        });
      await open(tester, server, '/brand/performance');

      expect(text('Lancement été'), findsNothing);
      await tapLabel(tester, 'Réessayer');

      expect(text('Lancement été'), findsOneWidget);
      expect(calls, 2);
    });

    testWidgets('sans historique mensuel, les campagnes restent listées', (
      tester,
    ) async {
      final view = brandView()..['monthly'] = <Object>[];
      await open(tester, brandWorld(view), '/brand/performance');

      expect(text('Aucun mouvement sur les 12 derniers mois.'), findsOneWidget);
      expect(text('Lancement été'), findsOneWidget);
    });

    testWidgets('la tuile de l’accueil ouvre le tableau de bord', (
      tester,
    ) async {
      await open(tester, brandWorld(), '/brand');

      await tapLabel(tester, 'Performance');

      expect(text('Lancement été'), findsOneWidget);
    });
  });

  group('créateur', () {
    testWidgets('affiche net versé, avis et résultats des contenus', (
      tester,
    ) async {
      await open(tester, creatorWorld(), '/creator/me/performance');

      expect(text('Net versé'), findsOneWidget);
      expect(text('1 450,00'), findsWidgets);
      expect(text('Après commission et retenue à la source.'), findsOneWidget);
      expect(text('Avis reçus : 6'), findsOneWidget);
      expect(text('4,8'), findsOneWidget);
      expect(text('Campagnes livrées'), findsOneWidget);
      expect(text('Vues de mes contenus'), findsOneWidget);
      expect(text('12 500'), findsOneWidget);
      expect(text('5,2 %'), findsOneWidget);
      expect(text('novembre 2026'), findsOneWidget);
    });

    testWidgets('sans mesure, les contenus ne montrent aucun chiffre', (
      tester,
    ) async {
      final view = creatorView()
        ..remove('ugcViews')
        ..remove('ugcEngagementRate');
      await open(tester, creatorWorld(view), '/creator/me/performance');

      expect(text('Résultats de mes contenus'), findsOneWidget);
      expect(text('Pas encore de mesure'), findsOneWidget);
      expect(text('Vues de mes contenus'), findsNothing);
    });

    testWidgets('la tuile de l’accueil ouvre le tableau de bord', (
      tester,
    ) async {
      await open(tester, creatorWorld(), '/creator');

      await tapLabel(tester, 'Performance');

      expect(text('Net versé'), findsOneWidget);
    });
  });

  group('accessibilité', () {
    final worlds = <(String, FakeServer Function(), String)>[
      ('marque', brandWorld, '/brand/performance'),
      ('créateur', creatorWorld, '/creator/me/performance'),
    ];

    for (final (who, world, path) in worlds) {
      testWidgets('$who : texte à 200 % sans débordement', (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = 2;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await open(tester, world(), path);
        expect(tester.takeException(), isNull);
      });

      testWidgets('$who : arabe à 150 % sans débordement', (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = 1.5;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await open(tester, world(), path, language: 'ar');
        expect(tester.takeException(), isNull);
      });

      testWidgets('$who : cibles tactiles et libellés', (tester) async {
        final semantics = tester.ensureSemantics();
        await open(tester, world(), path);

        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        semantics.dispose();
      });
    }
  });
}
