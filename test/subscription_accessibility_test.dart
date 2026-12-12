import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/preferences/app_preferences.dart';

import 'helpers/pump_yougc.dart';
import 'helpers/subscription_fixtures.dart';
import 'helpers/ui_helpers.dart';

/// Abonnement de la marque et formules de l'admin : texte agrandi, arabe
/// (droite à gauche), cibles tactiles et contrôles nommés.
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

  FakeServer brandWorld() => subscribed(brandSubscription().$2).server;
  FakeServer adminWorld() => adminSubscription().$1;

  final worlds = <(String, FakeServer Function(), String)>[
    ('marque', brandWorld, '/brand/subscription'),
    ('admin', adminWorld, '/admin/subscription-plans'),
    ('admin', adminWorld, '/admin/subscription-plans/p1'),
    ('admin', adminWorld, '/admin/subscription-plans/new'),
    ('admin', adminWorld, '/admin/brand-subscriptions'),
  ];

  group('texte agrandi (200 %) : aucun débordement', () {
    for (final (who, world, path) in worlds) {
      testWidgets('$who $path', (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = 2;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await open(tester, world(), path);
        expect(tester.takeException(), isNull);
      });
    }
  });

  group('arabe (droite à gauche) : aucun débordement à 150 %', () {
    for (final (who, world, path) in worlds) {
      testWidgets('$who $path', (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = 1.5;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await open(tester, world(), path, language: 'ar');
        expect(tester.takeException(), isNull);
      });
    }
  });

  group('cibles tactiles et libellés', () {
    for (final (who, world, path) in worlds) {
      testWidgets('$who $path', (tester) async {
        final semantics = tester.ensureSemantics();
        await open(tester, world(), path);

        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        semantics.dispose();
      });
    }
  });
}
