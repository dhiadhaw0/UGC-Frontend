import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/preferences/app_preferences.dart';

import 'helpers/market_fixtures.dart';
import 'helpers/pump_yougc.dart';
import 'helpers/ui_helpers.dart';

/// Écrans de la place de marché : texte agrandi, arabe (droite à gauche),
/// cibles tactiles et contrôles nommés.
void main() {
  Future<void> open(
    WidgetTester tester,
    (FakeServer, FakeMarketBackend) world,
    String path, {
    String? language,
  }) async {
    final prefs = MemoryPreferencesStore();
    if (language != null) prefs.data['yougc.language'] = language;
    await openAt(
      tester,
      world.$1,
      path,
      overrides: [preferencesStoreProvider.overrideWithValue(prefs)],
    );
  }

  const brandPaths = [
    '/brand/jobs',
    '/brand/jobs/j1',
    '/brand/jobs/new',
    '/brand/gigs',
    '/brand/gigs/g1',
    '/brand/quotes',
    '/brand/quotes/q1',
    '/brand/quotes/new?creator=c1',
  ];
  const creatorPaths = [
    '/creator/jobs',
    '/creator/jobs/j1',
    '/creator/gigs',
    '/creator/gigs/new',
    '/creator/quotes/q1',
  ];

  group('texte agrandi (200 %) : aucun débordement', () {
    for (final path in brandPaths) {
      testWidgets('marque $path', (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = 2;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await open(tester, brandMarket(), path);
        expect(tester.takeException(), isNull);
      });
    }
    for (final path in creatorPaths) {
      testWidgets('créateur $path', (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = 2;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await open(tester, creatorMarket(), path);
        expect(tester.takeException(), isNull);
      });
    }
  });

  group('arabe (droite à gauche) : aucun débordement à 150 %', () {
    for (final path in [...brandPaths.take(5), '/brand/quotes/q1']) {
      testWidgets('marque $path', (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = 1.5;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await open(tester, brandMarket(), path, language: 'ar');
        expect(tester.takeException(), isNull);
      });
    }
    testWidgets('créateur /creator/gigs/new', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await open(tester, creatorMarket(), '/creator/gigs/new', language: 'ar');
      expect(tester.takeException(), isNull);
    });
  });

  group('cibles tactiles et libellés', () {
    for (final (world, path) in <((FakeServer, FakeMarketBackend), String)>[
      (brandMarket(), '/brand/jobs/j1'),
      (brandMarket(), '/brand/gigs/g1'),
      (brandMarket(), '/brand/quotes/q1'),
      (creatorMarket(), '/creator/jobs/j1'),
      (creatorMarket(), '/creator/gigs'),
    ]) {
      testWidgets(path, (tester) async {
        final semantics = tester.ensureSemantics();
        await open(tester, world, path);

        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        semantics.dispose();
      });
    }
  });
}
