import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/app/router.dart';

import 'helpers/content_fixtures.dart';
import 'helpers/pump_yougc.dart';
import 'helpers/ui_helpers.dart';

/// Contenu public : texte agrandi, arabe (droite à gauche), cibles tactiles.
void main() {
  const publicPaths = [
    '/welcome',
    '/help',
    '/resources',
    '/resources/write-a-good-brief',
    '/legal/TERMS',
    '/metiers/PHOTOGRAPHER',
  ];

  Future<void> open(
    WidgetTester tester,
    String path, {
    String language = 'fr',
  }) async {
    final (server, _) = visitorContent();
    final h = await pumpYouGc(
      tester,
      server: server,
      language: language,
      overrides: [landingFirstProvider.overrideWithValue(true)],
    );
    h.go(path);
    await h.settle();
  }

  group('texte agrandi (200 %) : aucun débordement', () {
    for (final path in publicPaths) {
      testWidgets(path, (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = 2;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await open(tester, path);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('formulaire d’administration', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final (server, _) = adminContent();
      await openAt(tester, server, '/admin/content/new');
      expect(tester.takeException(), isNull);
    });
  });

  group('arabe (droite à gauche) : aucun débordement à 150 %', () {
    for (final path in publicPaths) {
      testWidgets(path, (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = 1.5;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await open(tester, path, language: 'ar');
        expect(tester.takeException(), isNull);
      });
    }
  });

  group('cibles tactiles et contrôles nommés', () {
    for (final path in ['/welcome', '/help', '/resources']) {
      testWidgets(path, (tester) async {
        final semantics = tester.ensureSemantics();
        await open(tester, path);

        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        semantics.dispose();
      });
    }
  });
}
