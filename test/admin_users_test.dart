import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/preferences/app_preferences.dart';

import 'helpers/admin_users_fixtures.dart';
import 'helpers/ui_helpers.dart';

/// Comptes, suspension, rôles d'administration et vérification par lot : le
/// serveur juge ; l'app saisit, envoie et affiche ce qu'il répond.
void main() {
  group('liste des comptes', () {
    testWidgets('affiche les comptes avec leur état et leur type', (
      tester,
    ) async {
      final (server, _) = adminUsers();
      await openAt(tester, server, '/admin/users');

      expect(text('Inès Martin'), findsOneWidget);
      expect(text('Acme Studio'), findsOneWidget);
      expect(text('Suspendu'), findsWidgets);
      expect(text('Super administrateur'), findsWidgets);
    });

    testWidgets('la recherche et les filtres sont envoyés au serveur', (
      tester,
    ) async {
      final (server, backend) = adminUsers();
      await openAt(tester, server, '/admin/users');

      await tester.enterText(find.byType(TextField).first, 'acme');
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();
      expect(backend.searches.last['q'], 'acme');
      expect(text('Acme Studio'), findsOneWidget);
      expect(text('Inès Martin'), findsNothing);

      await tester.enterText(find.byType(TextField).first, '');
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();
      await tapLabel(tester, 'Suspendu', first: true);
      expect(backend.searches.last['status'], 'SUSPENDED');
      expect(text('Hugo Roux'), findsOneWidget);
      expect(text('Inès Martin'), findsNothing);
    });

    testWidgets('aucun résultat : message vide', (tester) async {
      final (server, _) = adminUsers();
      await openAt(tester, server, '/admin/users');
      await tester.enterText(find.byType(TextField).first, 'zzz');
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();
      expect(
        text('Aucun compte ne correspond à cette recherche.'),
        findsOneWidget,
      );
    });
  });

  group('détail et suspension', () {
    testWidgets(
      'suspend avec un motif obligatoire puis l’historique le montre',
      (tester) async {
        final (server, backend) = adminUsers();
        await openAt(tester, server, '/admin/users/u1');

        await tapLabel(tester, 'Suspendre');
        // sans motif : la boîte refuse
        await tapLabel(tester, 'Suspendre');
        expect(text('Indiquez un motif.'), findsOneWidget);
        expect(backend.suspensions, isEmpty);

        await tester.enterText(
          find.widgetWithText(TextField, 'Motif (obligatoire)'),
          'Contenu illicite',
        );
        await tapLabel(tester, 'Suspendre');
        await tester.pumpAndSettle();

        expect(backend.suspensions.single['reason'], 'Contenu illicite');
        expect(text('Contenu illicite'), findsOneWidget);
        expect(text('Réactiver'), findsOneWidget);
      },
    );

    testWidgets('réactive un compte suspendu', (tester) async {
      final (server, backend) = adminUsers();
      await openAt(tester, server, '/admin/users/u3');

      expect(text('Fraude suspectée'), findsOneWidget);
      await tapLabel(tester, 'Réactiver');
      await tapLabel(tester, 'Réactiver');
      await tester.pumpAndSettle();

      expect(backend.reactivations.single['id'], 'u3');
      expect(text('Suspendre'), findsOneWidget);
    });

    testWidgets('pas de bouton pour son propre compte', (tester) async {
      final (server, _) = adminUsers();
      await openAt(tester, server, '/admin/users/a1');
      expect(text('Suspendre'), findsNothing);
      expect(text('Changer le rôle'), findsNothing);
    });

    testWidgets('le refus du serveur est expliqué, jamais le détail brut', (
      tester,
    ) async {
      final (server, backend) = adminUsers();
      await openAt(tester, server, '/admin/users/u3');
      // l'état change côté serveur pendant que l'écran est ouvert
      backend.users.firstWhere((u) => u['id'] == 'u3')['status'] = 'ACTIVE';
      await tapLabel(tester, 'Réactiver');
      await tapLabel(tester, 'Réactiver');
      await tester.pumpAndSettle();
      expect(text('Ce compte n’est pas suspendu.'), findsOneWidget);
    });
  });

  group('rôles d’administration', () {
    testWidgets('change le rôle d’un administrateur', (tester) async {
      final (server, backend) = adminUsers();
      await openAt(tester, server, '/admin/users/a2');

      await tapLabel(tester, 'Changer le rôle');
      await tester.tap(find.widgetWithText(ChoiceChip, 'Finance'));
      await tester.pump();
      expect(
        text(
          'Paiements, retraits, factures, abonnements, codes promo et litiges.',
        ),
        findsOneWidget,
      );
      await tapLabel(tester, 'Enregistrer');
      await tester.pumpAndSettle();

      expect(backend.roleChanges.single, {'id': 'a2', 'role': 'FINANCE'});
    });

    testWidgets('crée un administrateur : validation puis envoi', (
      tester,
    ) async {
      final (server, backend) = adminUsers();
      await openAt(tester, server, '/admin/admins/new');

      await tapLabel(tester, 'Enregistrer');
      expect(text('Ce champ est obligatoire.'), findsWidgets);
      expect(backend.created, isEmpty);

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Adresse e-mail'),
        'nouveau@test.com',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Mot de passe'),
        'Secret123',
      );
      await tester.ensureVisible(find.widgetWithText(ChoiceChip, 'Modération'));
      await tester.tap(find.widgetWithText(ChoiceChip, 'Modération'));
      await tester.pump();
      await tapLabel(tester, 'Enregistrer');
      await tester.pumpAndSettle();

      expect(backend.created.single['email'], 'nouveau@test.com');
      expect(backend.created.single['role'], 'MODERATION');
    });

    testWidgets('« Plus » masque les rubriques que le rôle ne couvre pas', (
      tester,
    ) async {
      final (server, _) = adminUsers(
        role: 'FINANCE',
        sections: const ['dashboard', 'payments', 'withdrawals'],
      );
      await openAt(tester, server, '/admin/more');

      expect(text('Votre rôle : Finance'), findsOneWidget);
      expect(text('Retraits'), findsOneWidget);
      expect(text('Comptes'), findsNothing);
      expect(text('Codes promo'), findsNothing);
    });

    testWidgets('la barre de navigation ne garde que les onglets du rôle', (
      tester,
    ) async {
      final (server, _) = adminUsers(
        role: 'FINANCE',
        sections: const ['dashboard', 'payments', 'disputes', 'withdrawals'],
      );
      await openAt(tester, server, '/admin/more');
      // barre du bas ou rail latéral selon la largeur : le libellé suffit
      expect(find.text('Paiements'), findsOneWidget);
      expect(find.text('Créateurs'), findsNothing);
    });

    testWidgets('sans réponse de /admin/me, tout reste affiché', (
      tester,
    ) async {
      final (server, _) = adminUsers();
      server.routes.remove('GET /api/v1/admin/me');
      await openAt(tester, server, '/admin/more');
      expect(text('Comptes'), findsOneWidget);
    });
  });

  group('vérification par lot', () {
    testWidgets('valide plusieurs créateurs et rapporte chaque échec', (
      tester,
    ) async {
      final (server, backend) = adminUsers();
      await openAt(tester, server, '/admin/creators');

      await tapLabel(tester, 'Tout sélectionner');
      expect(text('Sélection : 3'), findsOneWidget);

      await tapLabel(tester, 'Valider la sélection');
      await tapLabel(tester, 'Valider la sélection');
      await tester.pumpAndSettle();

      expect(backend.batches.single['creatorIds'], ['c1', 'c2', 'c3']);
      expect(backend.batches.single['decision'], 'VERIFIED');
      expect(text('Résultat du lot'), findsOneWidget);
      expect(text('2 traité(s), 1 en échec'), findsOneWidget);
      expect(find.textContaining('Zoé Lin'), findsWidgets);
    });

    testWidgets('refuser le lot exige un motif', (tester) async {
      final (server, backend) = adminUsers();
      await openAt(tester, server, '/admin/creators');

      await tapLabel(tester, 'Tout sélectionner');
      await tapLabel(tester, 'Refuser la sélection');
      await tapLabel(tester, 'Refuser la sélection');
      expect(text('Indiquez un motif.'), findsOneWidget);
      expect(backend.batches, isEmpty);
    });

    testWidgets('la sélection disparaît hors de l’onglet « en attente »', (
      tester,
    ) async {
      final (server, _) = adminUsers();
      await openAt(tester, server, '/admin/creators');
      await tapLabel(tester, 'Tout sélectionner');
      expect(text('Sélection : 3'), findsOneWidget);
      await tapLabel(tester, 'Profil validé', first: true);
      expect(text('Sélection : 3'), findsNothing);
    });
  });

  group('accessibilité', () {
    for (final path in [
      '/admin/users',
      '/admin/users/u3',
      '/admin/admins',
      '/admin/admins/new',
      '/admin/creators',
    ]) {
      for (final scale in [1.0, 2.0]) {
        testWidgets('$path à ${scale * 100} % : aucun débordement', (
          tester,
        ) async {
          tester.platformDispatcher.textScaleFactorTestValue = scale;
          addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
          final (server, _) = adminUsers();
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
      final (server, _) = adminUsers();
      await openAt(
        tester,
        server,
        '/admin/users',
        overrides: [preferencesStoreProvider.overrideWithValue(prefs)],
      );
      expect(find.text('الحسابات'), findsWidgets);
      expect(tester.takeException(), isNull);
    });
  });
}
