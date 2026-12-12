import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/preferences/app_preferences.dart';

import 'helpers/brand_public_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/ui_helpers.dart';

void main() {
  group('page publique d’une marque', () {
    testWidgets('affiche l’identité et les chiffres fournis par le serveur', (
      tester,
    ) async {
      final (server, _) = creatorSeesBrand();
      await openAt(tester, server, '/brands/b1');

      expect(text('Acme'), findsWidgets);
      expect(text('Mode · Tunis'), findsOneWidget);
      expect(text('Marque de prêt-à-porter tunisienne.'), findsOneWidget);
      expect(text('4.5 (3 avis)'), findsOneWidget);
      expect(text('4 missions publiées'), findsOneWidget);
      expect(text('2 missions pourvues'), findsOneWidget);
      expect(text('1 réservation terminée'), findsOneWidget);
      expect(
        text('Paie en moyenne en 6 heures après la réservation'),
        findsOneWidget,
      );
    });

    testWidgets('sans paiement : aucun délai inventé', (tester) async {
      final (server, _) = creatorSeesBrand(
        page: brandPublicJson(paid: 0, paymentHours: null, ratingCount: 0),
      );
      await openAt(tester, server, '/brands/b1');

      expect(
        text('Pas encore de paiement : aucun délai à afficher.'),
        findsOneWidget,
      );
      expect(text("Pas encore d'avis"), findsOneWidget);
    });

    testWidgets('l’historique des missions se charge page par page', (
      tester,
    ) async {
      final (server, _) = creatorSeesBrand();
      await openAt(tester, server, '/brands/b1');

      expect(text('Vidéo de lancement'), findsOneWidget);
      expect(text('Reels été'), findsNothing);

      await tapLabel(tester, 'Voir plus de missions');

      expect(text('Reels été'), findsOneWidget);
      expect(text('Voir plus de missions'), findsNothing);
    });

    testWidgets('un créateur ouvre une mission depuis la page', (tester) async {
      final (server, _) = creatorSeesBrand();
      await openAt(tester, server, '/brands/b1');

      await tapLabel(tester, 'Shooting lookbook printemps');

      expect(server.requests.any((r) => r.path == '/api/v1/jobs/j1'), isTrue);
    });

    testWidgets('depuis une mission, « Voir la marque » ouvre sa page', (
      tester,
    ) async {
      final (server, _) = creatorSeesBrand();
      await openAt(tester, server, '/creator/jobs/j1');

      await tapLabel(tester, 'Voir la marque');

      expect(text('Marque de prêt-à-porter tunisienne.'), findsOneWidget);
    });

    testWidgets('marque introuvable : message clair', (tester) async {
      final (server, backend) = creatorSeesBrand();
      backend.pageFailure = problem(404, 'RESOURCE_NOT_FOUND');
      await openAt(tester, server, '/brands/b1');

      expect(text('Marque introuvable.'), findsOneWidget);
    });

    testWidgets('erreur : « Réessayer » relit la page', (tester) async {
      final (server, backend) = creatorSeesBrand();
      backend.pageFailure = problem(500, 'INTERNAL');
      await openAt(tester, server, '/brands/b1');
      expect(text('Marque de prêt-à-porter tunisienne.'), findsNothing);

      backend.pageFailure = null;
      await tapLabel(tester, 'Réessayer');

      expect(text('Marque de prêt-à-porter tunisienne.'), findsOneWidget);
    });
  });

  group('page publique d’une marque — accessibilité', () {
    testWidgets('texte à 200 %', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final (server, _) = creatorSeesBrand();
      await openAt(tester, server, '/brands/b1');
      expect(tester.takeException(), isNull);
    });

    testWidgets('arabe à 150 %', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final prefs = MemoryPreferencesStore()..data['yougc.language'] = 'ar';
      final (server, _) = creatorSeesBrand();
      await openAt(
        tester,
        server,
        '/brands/b1',
        overrides: [preferencesStoreProvider.overrideWithValue(prefs)],
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('cibles tactiles et libellés', (tester) async {
      final semantics = tester.ensureSemantics();
      final (server, _) = creatorSeesBrand();
      await openAt(tester, server, '/brands/b1');
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      semantics.dispose();
    });
  });
}
