import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers/f2_fixtures.dart';
import 'helpers/pump_yougc.dart';
import 'helpers/ui_helpers.dart';

/// Accueils refondus (salutation, bandeau, grille de raccourcis, photos) :
/// texte à 200 %, arabe à 150 %, cibles tactiles et libellés.
void main() {
  profileMain();
  final homes = <String, FakeServer Function()>{
    '/brand': brandServer,
    '/creator': creatorServer,
  };

  for (final MapEntry(key: path, value: server) in homes.entries) {
    group('accueil $path', () {
      testWidgets('texte à 200 % : aucun débordement', (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = 2;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

        await openAt(tester, server(), path);

        expect(tester.takeException(), isNull);
      });

      testWidgets('cibles de 48 dp et contrôles nommés', (tester) async {
        final semantics = tester.ensureSemantics();
        await openAt(tester, server(), path);

        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        semantics.dispose();
      });

      testWidgets('petit écran (320 dp) : aucun débordement', (tester) async {
        tester.view.physicalSize = const Size(320, 640);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        await openAt(tester, server(), path);

        expect(tester.takeException(), isNull);
      });
    });
  }
}

/// Profil public d'un créateur (chiffres clés, barre d'actions fixe).
void profileMain() {
  group('profil public du créateur', () {
    testWidgets('texte à 200 % : aucun débordement', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      await openAt(tester, brandServer(), '/creators/c1');

      expect(tester.takeException(), isNull);
    });

    testWidgets('petit écran (320 dp) : aucun débordement', (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await openAt(tester, brandServer(), '/creators/c1');

      expect(tester.takeException(), isNull);
    });

    testWidgets('cibles de 48 dp et contrôles nommés', (tester) async {
      final semantics = tester.ensureSemantics();
      await openAt(tester, brandServer(), '/creators/c1');

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      semantics.dispose();
    });
  });
}
