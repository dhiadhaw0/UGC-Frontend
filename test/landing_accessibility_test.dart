import 'dart:ui' show Size;

import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/app/router.dart';

import 'helpers/landing_fixtures.dart';
import 'helpers/pump_yougc.dart';
import 'helpers/ui_helpers.dart';

/// Accueil public : texte agrandi, petit écran, arabe (droite à gauche),
/// cibles tactiles — avec chiffres et témoignages affichés.
void main() {
  Future<void> open(WidgetTester tester, {String language = 'fr'}) async {
    final (server, _, _) = landingVisitor(
      stats: statsJson(funds: [('EUR', 48250), ('TND', 1200.5)]),
      testimonials: [
        testimonialJson('t1', 'Sana Ben Ali'),
        testimonialJson('t2', 'Karim Trabelsi', kind: 'CREATOR', label: null),
      ],
    );
    await pumpYouGc(
      tester,
      server: server,
      language: language,
      overrides: [landingFirstProvider.overrideWithValue(true)],
    );
  }

  testWidgets('texte à 200 % : aucun débordement', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await open(tester);
    expect(tester.takeException(), isNull);
  });

  testWidgets('écran de 320 dp : aucun débordement', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await open(tester);
    expect(tester.takeException(), isNull);
  });

  testWidgets('écran large (web) : aucun débordement', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await open(tester);
    expect(tester.takeException(), isNull);
    expect(text('Ils nous font confiance'), findsOneWidget);
  });

  testWidgets('arabe à 150 % : aucun débordement', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.5;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await open(tester, language: 'ar');
    expect(tester.takeException(), isNull);
  });

  testWidgets('cibles tactiles et contrôles nommés', (tester) async {
    final semantics = tester.ensureSemantics();
    await open(tester);

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    semantics.dispose();
  });
}
