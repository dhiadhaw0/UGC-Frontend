import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/preferences/app_preferences.dart';

import 'helpers/onboarding_fixtures.dart';
import 'helpers/ui_helpers.dart';

/// Accueil guidé : la checklist du serveur s'affiche sur les accueils, sans
/// jamais les bloquer.
void main() {
  group('accueil créateur', () {
    testWidgets('affiche les étapes du serveur et ouvre celle à faire', (
      tester,
    ) async {
      final (server, backend) = creatorOnboarding();
      await openAt(tester, server, '/creator');

      expect(text('Pour bien démarrer'), findsOneWidget);
      expect(text('1 sur 5 étapes faites'), findsWidgets);
      expect(text('Complétez votre profil'), findsOneWidget);
      expect(text('Ajoutez votre portfolio'), findsOneWidget);
      expect(text('Indiquez vos tarifs'), findsOneWidget);
      expect(text('Configurez votre paiement'), findsOneWidget);
      expect(backend.calls, greaterThan(0));

      await tapLabel(tester, 'Ajoutez votre portfolio');
      await tester.pumpAndSettle();
      expect(text('Portfolio'), findsWidgets);
      expect(text('Pour bien démarrer'), findsNothing);
    });

    testWidgets('rien quand tout est fait', (tester) async {
      final done = creatorOnboarding(
        steps: {
          'PROFILE': true,
          'PORTFOLIO': true,
          'RATES': true,
          'PAYOUT': true,
          'VERIFIED': true,
        },
      );
      await openAt(tester, done.$1, '/creator');
      expect(text('Pour bien démarrer'), findsNothing);
    });

    testWidgets("une erreur du serveur ne bloque pas l'accueil", (
      tester,
    ) async {
      final (server, backend) = creatorOnboarding()..$2.failing = true;
      await openAt(tester, server, '/creator');
      expect(text('Pour bien démarrer'), findsNothing);
      expect(backend.calls, greaterThan(0));
      expect(tester.takeException(), isNull);
    });

    testWidgets(
      'un créateur en attente de validation voit aussi la checklist',
      (tester) async {
        final (server, _) = creatorOnboarding(verification: 'PENDING');
        await openAt(tester, server, '/creator');

        expect(text('Profil en cours de validation'), findsOneWidget);
        expect(text('Pour bien démarrer'), findsOneWidget);
        expect(text('Ajoutez votre portfolio'), findsOneWidget);
      },
    );
  });

  group('accueil marque', () {
    testWidgets('propose le profil, le premier projet et le paiement', (
      tester,
    ) async {
      final (server, _) = brandOnboarding();
      await openAt(tester, server, '/brand');

      expect(text('Pour bien démarrer'), findsOneWidget);
      expect(text('0 sur 3 étapes faites'), findsWidgets);
      expect(text('Présentez votre marque'), findsOneWidget);
      expect(text('Lancez votre premier projet'), findsOneWidget);
      expect(text('Réglez en séquestre'), findsOneWidget);
    });
  });

  group('accessibilité', () {
    for (final scale in [1.0, 2.0]) {
      testWidgets('texte à ${scale * 100} % : aucun débordement', (
        tester,
      ) async {
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        final (server, _) = brandOnboarding();
        await openAt(tester, server, '/brand');
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('arabe : titre traduit, pas de débordement', (tester) async {
      final prefs = MemoryPreferencesStore()..data['yougc.language'] = 'ar';
      final (server, _) = creatorOnboarding();
      await openAt(
        tester,
        server,
        '/creator',
        overrides: [preferencesStoreProvider.overrideWithValue(prefs)],
      );
      expect(find.textContaining('للبدء'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
