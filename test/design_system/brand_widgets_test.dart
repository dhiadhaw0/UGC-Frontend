import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';

import '../helpers/pump_app.dart';

double _contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final hi = la > lb ? la : lb;
  final lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}

void main() {
  group('palette jaune / beige / noir', () {
    test('le texte sur un bouton jaune se lit (AA)', () {
      for (final theme in [AppTheme.light, AppTheme.dark]) {
        final s = theme.colorScheme;
        expect(_contrast(s.onPrimary, s.primary), greaterThanOrEqualTo(4.5));
      }
    });

    test('le jaune « texte » se lit sur la surface, clair et sombre (AA)', () {
      expect(
        _contrast(
          SemanticColors.light.accent,
          AppTheme.light.colorScheme.surface,
        ),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        _contrast(
          SemanticColors.dark.accent,
          AppTheme.dark.colorScheme.surface,
        ),
        greaterThanOrEqualTo(4.5),
      );
    });

    test('le noir se lit sur chaque jaune du bandeau (AA)', () {
      for (final yellow in [...AppPalette.yellows, AppPalette.lemon]) {
        expect(_contrast(AppPalette.ink, yellow), greaterThanOrEqualTo(4.5));
      }
    });

    test('le fond clair est beige, le fond sombre est noir chaud', () {
      expect(AppTheme.light.colorScheme.surface, AppPalette.linen);
      expect(AppTheme.dark.colorScheme.surface, AppPalette.night);
      expect(AppTheme.light.colorScheme.primary, AppPalette.sun);
    });
  });

  group('InitialsAvatar', () {
    testWidgets('prénom et nom : deux initiales', (tester) async {
      await tester.pumpApp(const InitialsAvatar(name: 'léa martin'));
      expect(find.text('LM'), findsOneWidget);
    });

    testWidgets('un seul mot : une initiale ; vide : « ? »', (tester) async {
      await tester.pumpApp(const InitialsAvatar(name: 'Sana'));
      expect(find.text('S'), findsOneWidget);
      await tester.pumpApp(const InitialsAvatar(name: '  '));
      expect(find.text('?'), findsOneWidget);
    });
  });

  group('ActionTile', () {
    testWidgets('touche, libellé et cible tactile suffisante', (tester) async {
      var taps = 0;
      await tester.pumpApp(
        ActionTile(
          icon: Icons.add,
          label: 'Nouvelle production',
          subtitle: 'Un brief en cinq minutes',
          onTap: () => taps++,
        ),
      );
      expect(find.text('Un brief en cinq minutes'), findsOneWidget);
      expect(tester.getSize(find.byType(ActionTile)).height, greaterThan(48));

      await tester.tap(find.text('Nouvelle production'));
      expect(taps, 1);
    });
  });

  group('Reveal et CountUpText', () {
    testWidgets('Reveal : le contenu apparaît (animation finie)', (
      tester,
    ) async {
      await tester.pumpApp(const Reveal(index: 2, child: Text('Bonjour')));
      await tester.pumpAndSettle();

      final fade = tester.widget<FadeTransition>(
        find.descendant(
          of: find.byType(Reveal),
          matching: find.byType(FadeTransition),
        ),
      );
      expect(fade.opacity.value, 1);
      expect(find.text('Bonjour'), findsOneWidget);
    });

    testWidgets('« réduire les animations » : visible tout de suite', (
      tester,
    ) async {
      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(disableAnimations: true);
      addTearDown(
        tester.platformDispatcher.clearAccessibilityFeaturesTestValue,
      );

      await tester.pumpApp(const Reveal(index: 3, child: Text('Bonjour')));

      final fade = tester.widget<FadeTransition>(
        find.descendant(
          of: find.byType(Reveal),
          matching: find.byType(FadeTransition),
        ),
      );
      expect(fade.opacity.value, 1);
    });

    testWidgets('CountUpText monte jusqu’à la valeur', (tester) async {
      await tester.pumpApp(const CountUpText(value: 7));
      await tester.pumpAndSettle();
      expect(find.text('7'), findsOneWidget);
    });
  });

  group('HeroBanner', () {
    testWidgets('titre, sous-titre et action', (tester) async {
      await tester.pumpApp(
        const HeroBanner(
          title: 'Mes productions',
          subtitle: 'Lancez votre prochain contenu',
          header: HeroHeader(),
          actions: [Text('Action')],
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Mes productions'), findsOneWidget);
      expect(find.text('Lancez votre prochain contenu'), findsOneWidget);
      expect(find.text('Action'), findsOneWidget);
      expect(find.text('YouGC'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('texte à 200 % : aucun débordement', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      await tester.pumpApp(
        const SingleChildScrollView(
          child: HeroBanner(
            title: 'Mes productions',
            subtitle: 'Lancez votre prochain contenu en quelques minutes',
            header: HeroHeader(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    });
  });

  group('ProfileHeader', () {
    testWidgets('nom, identifiant, sous-titre et pastille', (tester) async {
      await tester.pumpApp(
        const ProfileHeader(
          name: 'Sana Ben Ali',
          handle: '@sana',
          subtitle: 'Photographe · Tunis',
          badge: Text('Profil validé'),
        ),
      );

      expect(find.text('Sana Ben Ali'), findsOneWidget);
      expect(find.text('@sana'), findsOneWidget);
      expect(find.text('Photographe · Tunis'), findsOneWidget);
      expect(find.text('Profil validé'), findsOneWidget);
      expect(find.text('SA'), findsOneWidget);
    });

    testWidgets('texte à 200 % : aucun débordement', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      await tester.pumpApp(
        const SingleChildScrollView(
          child: ProfileHeader(
            name: 'Sana Ben Ali',
            handle: '@sana',
            subtitle: 'Photographe · Tunis',
          ),
        ),
      );

      expect(tester.takeException(), isNull);
    });
  });

  group('StepProgress', () {
    testWidgets('un segment par étape, libellé lu par les lecteurs d’écran', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      await tester.pumpApp(
        const StepProgress(
          total: 5,
          current: 2,
          semanticLabel: 'En production',
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.descendant(
          of: find.byType(StepProgress),
          matching: find.byType(FractionallySizedBox),
        ),
        findsNWidgets(5),
      );
      expect(find.bySemanticsLabel('En production'), findsOneWidget);
      // Aucun texte visible : le statut est déjà écrit dans la pastille.
      expect(
        find.descendant(
          of: find.byType(StepProgress),
          matching: find.byType(Text),
        ),
        findsNothing,
      );
      semantics.dispose();
    });
  });
}
