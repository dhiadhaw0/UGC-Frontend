import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/preferences/app_preferences.dart';

import 'helpers/f2_fixtures.dart';
import 'helpers/f9_fixtures.dart';
import 'helpers/pump_yougc.dart';
import 'helpers/ui_helpers.dart';

void main() {
  late FakeServer server;

  setUp(() {
    server = brandServer();
    FakeAccountBackend(server);
  });

  Future<void> open(WidgetTester tester, String path) async {
    await openAt(
      tester,
      server,
      path,
      overrides: [
        preferencesStoreProvider.overrideWithValue(MemoryPreferencesStore()),
      ],
    );
  }

  group('texte agrandi (réglage système à 200 %)', () {
    for (final path in ['/settings', '/settings/account']) {
      testWidgets('$path : aucun débordement', (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = 2;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

        await open(tester, path);

        expect(tester.takeException(), isNull);
      });
    }
  });

  group('cibles tactiles et libellés', () {
    testWidgets('réglages : cibles de 48 dp et contrôles nommés', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      await open(tester, '/settings');

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      semantics.dispose();
    });

    testWidgets('mon compte : cibles de 48 dp et contrôles nommés', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      await open(tester, '/settings/account');

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      semantics.dispose();
    });
  });
}
