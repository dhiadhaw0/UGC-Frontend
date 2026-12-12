import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/preferences/app_preferences.dart';

import 'helpers/pump_yougc.dart';
import 'helpers/support_fixtures.dart';
import 'helpers/ui_helpers.dart';

/// Support : texte agrandi, arabe (droite à gauche), cibles tactiles.
void main() {
  (FakeServer, FakeSupportBackend) world({bool admin = false}) {
    final w = admin ? adminSupport() : brandSupport();
    w.$2
      ..seed('t1', 'Paiement bloqué', category: 'PAYMENT')
      ..seed('t2', 'Médiation', category: 'MEDIATION', bookingId: 'bk1');
    return w;
  }

  Future<void> open(
    WidgetTester tester,
    String path, {
    bool admin = false,
    String? language,
  }) async {
    final prefs = MemoryPreferencesStore();
    if (language != null) prefs.data['yougc.language'] = language;
    await openAt(
      tester,
      world(admin: admin).$1,
      path,
      overrides: [preferencesStoreProvider.overrideWithValue(prefs)],
    );
  }

  const paths = [
    '/support',
    '/support/new',
    '/support/new?category=MEDIATION&booking=bk1',
    '/support/tickets/t1',
    '/support/tickets/t2',
  ];

  group('texte agrandi (200 %) : aucun débordement', () {
    for (final path in paths) {
      testWidgets(path, (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = 2;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await open(tester, path);
        expect(tester.takeException(), isNull);
      });
    }
    testWidgets('file de l’équipe', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await open(tester, '/admin/support', admin: true);
      expect(tester.takeException(), isNull);
    });
  });

  group('arabe (droite à gauche) : aucun débordement à 150 %', () {
    for (final path in paths) {
      testWidgets(path, (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = 1.5;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await open(tester, path, language: 'ar');
        expect(tester.takeException(), isNull);
      });
    }
  });

  group('cibles tactiles et contrôles nommés', () {
    for (final path in ['/support', '/support/new', '/support/tickets/t1']) {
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
