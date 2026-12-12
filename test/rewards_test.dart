import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/preferences/app_preferences.dart';

import 'helpers/rewards_fixtures.dart';
import 'helpers/ui_helpers.dart';

/// Codes promo et parrainage : des remises de commission, calculées et jugées
/// par le serveur ; l'app saisit un code et affiche ce qu'on lui donne.
void main() {
  Future<void> typeInto(WidgetTester tester, String label, String value) async {
    await tester.enterText(find.widgetWithText(TextFormField, label), value);
    await tester.pump();
  }

  group('marque', () {
    testWidgets('affiche le taux appliqué, mon code et la récompense', (
      tester,
    ) async {
      final (server, _) = brandRewards();
      await openAt(tester, server, '/brand/rewards');

      expect(text('Offres et parrainage'), findsWidgets);
      expect(text('Commission appliquée'), findsOneWidget);
      expect(text('10 %'), findsWidgets);
      expect(find.text('K7M2QPXA'), findsOneWidget);
      expect(text('commission à 1,5 %'), findsOneWidget);
      expect(text('2 marques parrainées, 1 récompensées'), findsOneWidget);
      expect(text('Aucune remise pour le moment.'), findsOneWidget);
    });

    testWidgets('un code promo activé baisse le taux appliqué', (tester) async {
      final (server, backend) = brandRewards();
      await openAt(tester, server, '/brand/rewards');

      await typeInto(tester, 'Code promo', 'LANCE');
      await tapLabel(tester, 'Activer le code');

      expect(backend.redeemed, ['LANCE']);
      expect(text('Code activé.'), findsOneWidget);
      expect(text('3 %'), findsWidgets);
      expect(text('En cours'), findsOneWidget);
      expect(text('Aucune remise pour le moment.'), findsNothing);
    });

    testWidgets('le refus du serveur est affiché, jamais le détail brut', (
      tester,
    ) async {
      final (server, _) = brandRewards();
      await openAt(tester, server, '/brand/rewards');

      await typeInto(tester, 'Code promo', 'BAD');
      await tapLabel(tester, 'Activer le code');
      expect(text('Ce code promo n’existe pas.'), findsOneWidget);

      await typeInto(tester, 'Code promo', 'USED');
      await tapLabel(tester, 'Activer le code');
      expect(text('Vous avez déjà utilisé ce code.'), findsOneWidget);

      await typeInto(tester, 'Code promo', 'OVER');
      await tapLabel(tester, 'Activer le code');
      expect(
        text('Ce code a atteint son nombre maximum d’utilisations.'),
        findsOneWidget,
      );
    });

    testWidgets('un code vide est refusé sans appel réseau', (tester) async {
      final (server, backend) = brandRewards();
      await openAt(tester, server, '/brand/rewards');

      await tapLabel(tester, 'Activer le code');

      expect(text('Ce champ est obligatoire.'), findsOneWidget);
      expect(backend.redeemed, isEmpty);
    });

    testWidgets('déclarer son parrain, puis le formulaire disparaît', (
      tester,
    ) async {
      final (server, backend) = brandRewards();
      await openAt(tester, server, '/brand/rewards');

      await typeInto(tester, 'Code du parrain', 'abcd2345');
      await tapLabel(tester, 'Valider');

      expect(backend.referralsApplied, ['abcd2345']);
      expect(text('Parrain enregistré.'), findsOneWidget);
      expect(text('Vous avez déjà un parrain.'), findsOneWidget);
      expect(
        find.widgetWithText(TextFormField, 'Code du parrain'),
        findsNothing,
      );
    });

    testWidgets('parrainage trop tardif : message du serveur traduit', (
      tester,
    ) async {
      final (server, _) = brandRewards();
      await openAt(tester, server, '/brand/rewards');

      await typeInto(tester, 'Code du parrain', 'LATE');
      await tapLabel(tester, 'Valider');

      expect(
        text('Un code de parrainage se saisit avant le premier paiement.'),
        findsOneWidget,
      );
    });

    testWidgets('sans récompense configurée, le dit clairement', (
      tester,
    ) async {
      final (server, backend) = brandRewards();
      backend.rewardEnabled = false;
      await openAt(tester, server, '/brand/rewards');

      expect(
        text('Le parrainage n’offre pas de récompense pour le moment.'),
        findsOneWidget,
      );
    });

    testWidgets("l'accueil marque mène à l'écran", (tester) async {
      final (server, _) = brandRewards();
      await openAt(tester, server, '/brand');

      await tapLabel(tester, 'Offres et parrainage');

      expect(text('Commission appliquée'), findsOneWidget);
    });
  });

  group('admin', () {
    testWidgets('liste les codes avec leurs utilisations', (tester) async {
      final (server, backend) = adminRewards();
      backend
        ..seedPromo('p1', 'LANCEMENT', max: 10)
        ..seedPromo('p2', 'ANCIEN', active: false);
      await openAt(tester, server, '/admin/promo-codes');

      expect(text('LANCEMENT'), findsOneWidget);
      expect(text('1 sur 10 utilisations'), findsOneWidget);
      expect(text('1 utilisations'), findsOneWidget);
      expect(text('Désactivé'), findsOneWidget);
    });

    testWidgets('« Plus » mène aux codes promo', (tester) async {
      final (server, _) = adminRewards();
      await openAt(tester, server, '/admin/more');

      await tapLabel(tester, 'Codes promo');

      expect(text('Nouveau code'), findsOneWidget);
    });

    testWidgets('crée un code : validation locale puis envoi', (tester) async {
      final (server, backend) = adminRewards();
      await openAt(tester, server, '/admin/promo-codes/new');

      await tapLabel(tester, 'Enregistrer');
      expect(text('Ce champ est obligatoire.'), findsWidgets);
      expect(backend.created, isEmpty);

      await typeInto(tester, 'Code', 'ete-2027');
      await typeInto(tester, 'Nom', 'Été');
      await typeInto(tester, 'Commission appliquée (%)', '2,5');
      await typeInto(tester, 'Durée de la remise (jours)', '45');
      await tapLabel(tester, 'Enregistrer');

      expect(backend.created, hasLength(1));
      final sent = backend.created.single;
      expect(sent['code'], 'ete-2027');
      expect(sent['durationDays'], 45);
      expect(sent['commissionPercent'], 2.5);
      expect(sent['maxRedemptions'], isNull);
    });

    testWidgets('un code déjà pris est signalé', (tester) async {
      final (server, backend) = adminRewards();
      backend.seedPromo('p1', 'LANCEMENT');
      await openAt(tester, server, '/admin/promo-codes/new');

      await typeInto(tester, 'Code', 'LANCEMENT');
      await typeInto(tester, 'Nom', 'Doublon');
      await typeInto(tester, 'Commission appliquée (%)', '2');
      await typeInto(tester, 'Durée de la remise (jours)', '10');
      await tapLabel(tester, 'Enregistrer');

      expect(text('Ce code existe déjà.'), findsOneWidget);
    });

    testWidgets('modifier un code : le code reste figé', (tester) async {
      final (server, backend) = adminRewards();
      backend.seedPromo('p1', 'LANCEMENT');
      await openAt(tester, server, '/admin/promo-codes/p1');

      final field = tester.widget<TextField>(
        find.descendant(
          of: find.widgetWithText(TextFormField, 'Code'),
          matching: find.byType(TextField),
        ),
      );
      expect(field.enabled, isFalse);

      await typeInto(tester, 'Nom', 'Renommé');
      await tapLabel(tester, 'Enregistrer');

      expect(backend.updated, hasLength(1));
      expect(backend.updated.single['name'], 'Renommé');
      expect(backend.updated.single['active'], isTrue);
    });

    testWidgets('liste des parrainages', (tester) async {
      final (server, backend) = adminRewards();
      backend.referralRows.addAll([
        {
          'id': 'r1',
          'referrerCompany': 'Atelier',
          'referredCompany': 'Boutique',
          'status': 'REWARDED',
          'createdAt': '2026-12-01T10:00:00Z',
          'rewardedAt': '2026-12-05T10:00:00Z',
        },
        {
          'id': 'r2',
          'referrerCompany': 'Atelier',
          'referredCompany': 'Studio',
          'status': 'PENDING',
          'createdAt': '2026-12-02T10:00:00Z',
        },
      ]);
      await openAt(tester, server, '/admin/referrals');

      expect(text('Atelier a parrainé Boutique'), findsOneWidget);
      expect(text('Récompensé'), findsOneWidget);
      expect(text('En attente'), findsOneWidget);
    });
  });

  group('accessibilité', () {
    for (final path in [
      '/brand/rewards',
      '/admin/promo-codes',
      '/admin/promo-codes/new',
    ]) {
      for (final scale in [1.0, 2.0]) {
        testWidgets('$path à ${scale * 100} % : aucun débordement', (
          tester,
        ) async {
          tester.platformDispatcher.textScaleFactorTestValue = scale;
          addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
          final (server, backend) = path.startsWith('/admin')
              ? adminRewards()
              : brandRewards();
          backend.seedPromo('p1', 'LANCEMENT', max: 10);
          await openAt(tester, server, path);
          expect(tester.takeException(), isNull);
        });
      }
    }

    testWidgets('arabe : titre traduit, pas de débordement à 150 %', (
      tester,
    ) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final prefs = MemoryPreferencesStore()..data['yougc.language'] = 'ar';
      final (server, _) = brandRewards();
      await openAt(
        tester,
        server,
        '/brand/rewards',
        overrides: [preferencesStoreProvider.overrideWithValue(prefs)],
      );
      expect(find.text('العروض والإحالة'), findsWidgets);
      expect(tester.takeException(), isNull);
    });
  });
}
