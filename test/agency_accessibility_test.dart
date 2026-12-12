import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/preferences/app_preferences.dart';

import 'helpers/agency_fixtures.dart';
import 'helpers/pump_yougc.dart';
import 'helpers/ui_helpers.dart';

/// Écrans du mode agence : texte agrandi, arabe (droite à gauche),
/// cibles tactiles et contrôles nommés.
void main() {
  /// Un créateur dans l'agence « Studio Lune » (propriétaire, un versement).
  (FakeServer, FakeAgencyBackend) inAgency() {
    final world = creatorAgency(agency: luneAgency());
    world.$2.payouts.add(lunePayout());
    return world;
  }

  /// Un créateur sans agence, avec une invitation en attente.
  (FakeServer, FakeAgencyBackend) withoutAgency() {
    final world = creatorAgency();
    world.$2.invitations.add(luneInvitation());
    return world;
  }

  Future<void> open(
    WidgetTester tester,
    (FakeServer, FakeAgencyBackend) world,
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

  const memberPaths = [
    '/creator/agency',
    '/creator/agency/shares',
    '/creator/agency/edit',
    '/creator/agency/invite',
    '/creator/agency/payouts',
  ];

  group('texte agrandi (200 %) : aucun débordement', () {
    for (final path in memberPaths) {
      testWidgets(path, (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = 2;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await open(tester, inAgency(), path);
        expect(tester.takeException(), isNull);
      });
    }
    testWidgets('sans agence (création + invitations)', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await open(tester, withoutAgency(), '/creator/agency');
      expect(tester.takeException(), isNull);
    });
  });

  group('arabe (droite à gauche) : aucun débordement à 150 %', () {
    for (final path in memberPaths) {
      testWidgets(path, (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = 1.5;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await open(tester, inAgency(), path, language: 'ar');
        expect(tester.takeException(), isNull);
      });
    }
    testWidgets('sans agence (création + invitations)', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await open(tester, withoutAgency(), '/creator/agency', language: 'ar');
      expect(tester.takeException(), isNull);
    });
  });

  group('cibles tactiles et libellés', () {
    for (final (build, path)
        in <((FakeServer, FakeAgencyBackend) Function(), String)>[
          (inAgency, '/creator/agency'),
          (inAgency, '/creator/agency/shares'),
          (inAgency, '/creator/agency/payouts'),
          (withoutAgency, '/creator/agency'),
        ]) {
      testWidgets(path, (tester) async {
        final semantics = tester.ensureSemantics();
        await open(tester, build(), path);

        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        semantics.dispose();
      });
    }
  });
}
