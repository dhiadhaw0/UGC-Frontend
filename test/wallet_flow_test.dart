import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/storage/file_save_service.dart';
import 'package:yougc/design_system/components/form_widgets.dart';

import 'helpers/f7_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/ui_helpers.dart';
import 'helpers/wallet_fixtures.dart';

/// Dans la boîte de dialogue ouverte : le n-ième champ de saisie.
Finder _dialogField(int index) => find
    .descendant(of: find.byType(AlertDialog), matching: find.byType(TextField))
    .at(index);

void main() {
  group('portefeuille — créateur', () {
    testWidgets('affiche le solde du serveur et le mode actuel', (
      tester,
    ) async {
      final (server, _) = creatorWallet();
      await openAt(tester, server, '/creator/me/wallet');

      expect(text('Mon portefeuille'), findsWidgets);
      expect(text('120,00'), findsOneWidget);
      expect(
        text('virées automatiquement sur votre compte Stripe'),
        findsOneWidget,
      );
    });

    testWidgets('passer au portefeuille envoie le mode et relit', (
      tester,
    ) async {
      final (server, wallet) = creatorWallet();
      await openAt(tester, server, '/creator/me/wallet');

      await tapLabel(tester, 'Portefeuille');

      expect(server.lastBody('PUT /api/v1/creators/me/wallet/payout-mode'), {
        'mode': 'WALLET',
      });
      expect(wallet.mode, 'WALLET');
      expect(text('Vos parts sont ajoutées à votre solde'), findsOneWidget);
    });

    testWidgets('revenir à Stripe sans compte actif : le serveur refuse', (
      tester,
    ) async {
      final (server, wallet) = creatorWallet(
        mode: 'WALLET',
        stripeReady: false,
      );
      await openAt(tester, server, '/creator/me/wallet');

      await tapLabel(tester, 'Compte Stripe');

      expect(wallet.mode, 'WALLET');
      expect(
        text('Votre compte Stripe n’est pas encore actif'),
        findsOneWidget,
      );
      // Le détail anglais du serveur n'est jamais affiché.
      expect(text('English detail'), findsNothing);
    });

    testWidgets('enregistrer le compte bancaire', (tester) async {
      final (server, wallet) = creatorWallet(mode: 'WALLET');
      await openAt(tester, server, '/creator/me/wallet');
      expect(text('Aucun compte enregistré.'), findsOneWidget);

      await tapLabel(tester, 'Ajouter mon compte');
      await tester.enterText(_dialogField(0), 'Léa Martin');
      await tester.enterText(_dialogField(1), 'Banque X');
      await tester.enterText(_dialogField(2), 'TN5900000000000000001234');
      await tapLabel(tester, 'Enregistrer');

      expect(wallet.savedBanks.single, {
        'holderName': 'Léa Martin',
        'bankName': 'Banque X',
        'accountNumber': 'TN5900000000000000001234',
      });
      expect(text('Compte se terminant par 1234'), findsOneWidget);
    });

    testWidgets('le titulaire et le numéro sont obligatoires', (tester) async {
      final (server, wallet) = creatorWallet(mode: 'WALLET');
      await openAt(tester, server, '/creator/me/wallet');

      await tapLabel(tester, 'Ajouter mon compte');
      await tapLabel(tester, 'Enregistrer');

      expect(wallet.savedBanks, isEmpty);
      expect(find.byType(AlertDialog), findsOneWidget);
    });

    testWidgets('retirer : demande, solde retenu, annulation', (tester) async {
      final (server, wallet) = creatorWallet(mode: 'WALLET');
      wallet.bank = {
        'holderName': 'Léa Martin',
        'bankName': 'Banque X',
        'accountLast4': '1234',
      };
      await openAt(tester, server, '/creator/me/wallet');

      await tapLabel(tester, 'Demander un retrait');
      await tester.enterText(_dialogField(0), '50');
      await tapLabel(tester, 'Demander un retrait');

      final request = server
          .to('POST /api/v1/creators/me/wallet/withdrawals')
          .single;
      expect(server.bodyOf(request), {'amount': 50, 'currency': 'EUR'});
      expect(wallet.withdrawKeys.single, isNotEmpty);
      expect(text('Retrait de 50,00'), findsOneWidget);
      expect(text('70,00'), findsOneWidget);

      await tapLabel(tester, 'Annuler la demande');
      await tapLabel(tester, 'Annuler la demande');

      expect(
        server.to('POST /api/v1/creators/me/wallet/withdrawals/w1/cancel'),
        hasLength(1),
      );
      expect(text('120,00'), findsOneWidget);
      expect(text('Retrait de'), findsNothing);
    });

    testWidgets('un retrait trop grand : message du serveur, pas de demande', (
      tester,
    ) async {
      final (server, wallet) = creatorWallet(mode: 'WALLET');
      wallet.bank = {
        'holderName': 'Léa Martin',
        'bankName': null,
        'accountLast4': '1234',
      };
      await openAt(tester, server, '/creator/me/wallet');

      await tapLabel(tester, 'Demander un retrait');
      await tester.enterText(_dialogField(0), '500');
      await tapLabel(tester, 'Demander un retrait');

      expect(text('Votre solde est insuffisant'), findsOneWidget);
      expect(wallet.withdrawals, isEmpty);
    });

    testWidgets('sans compte bancaire le retrait est grisé', (tester) async {
      final (server, _) = creatorWallet(mode: 'WALLET');
      await openAt(tester, server, '/creator/me/wallet');

      expect(
        text('Enregistrez d’abord votre compte bancaire.'),
        findsOneWidget,
      );
      expect(isEnabled(tester, 'Demander un retrait'), isFalse);
    });

    testWidgets('historique : mouvements puis retraits', (tester) async {
      final (server, wallet) = creatorWallet(mode: 'WALLET');
      await openAt(tester, server, '/creator/me/wallet/history');

      expect(text('Part libérée'), findsOneWidget);
      expect(text('120,00'), findsOneWidget);

      await tapLabel(tester, 'Retraits');
      expect(text('Aucun retrait pour l’instant.'), findsOneWidget);
      expect(wallet.withdrawals, isEmpty);
    });

    testWidgets('l’accueil masque le rappel Stripe en mode portefeuille', (
      tester,
    ) async {
      for (final mode in ['STRIPE', 'WALLET']) {
        final (server, _) = creatorWallet(mode: mode);
        server.on(
          'GET /api/v1/creators/me/payout-account',
          (_) => jsonResponse(200, {
            'onboardingStatus': 'NOT_STARTED',
            'chargesEnabled': false,
            'payoutsEnabled': false,
            'detailsSubmitted': false,
          }),
        );
        await openAt(tester, server, '/creator');
        expect(
          text('Compte de paiement à configurer'),
          mode == 'STRIPE' ? findsOneWidget : findsNothing,
          reason: mode,
        );
      }
    });
  });

  group('retraits — admin', () {
    testWidgets('marquer payé exige la référence du virement', (tester) async {
      final (server, wallet) = adminWallet();
      await openAt(tester, server, '/admin/withdrawals');

      expect(text('Léa Martin'), findsWidgets);
      expect(text('100,00'), findsOneWidget);
      // L'admin voit le numéro complet pour faire le virement.
      expect(text('TN5900000000000000001234'), findsOneWidget);

      await tapLabel(tester, 'Marquer comme viré');
      await tapLabel(tester, 'Marquer comme viré');
      expect(text('Indiquez la référence du virement.'), findsOneWidget);
      expect(wallet.paidBodies, isEmpty);

      await tester.enterText(_dialogField(0), 'VIR-2026-1');
      await tapLabel(tester, 'Marquer comme viré');

      expect(wallet.paidBodies.single['reference'], 'VIR-2026-1');
      // La file « en attente » est relue : plus rien à traiter.
      expect(text('Aucun retrait dans cette liste.'), findsOneWidget);
    });

    testWidgets('refuser exige un motif et le transmet', (tester) async {
      final (server, wallet) = adminWallet();
      await openAt(tester, server, '/admin/withdrawals');

      await tapLabel(tester, 'Refuser');
      await tapLabel(tester, 'Refuser');
      expect(text('Indiquez le motif du refus.'), findsOneWidget);

      await tester.enterText(_dialogField(0), 'IBAN incorrect');
      await tapLabel(tester, 'Refuser');

      expect(wallet.rejectBodies.single['reason'], 'IBAN incorrect');
      expect(text('Aucun retrait dans cette liste.'), findsOneWidget);
    });

    testWidgets('le filtre « Viré » relit la liste par statut', (tester) async {
      final (server, wallet) = adminWallet();
      wallet.withdrawals.first['status'] = 'PAID';
      await openAt(tester, server, '/admin/withdrawals');
      expect(text('Aucun retrait dans cette liste.'), findsOneWidget);

      await tapLabel(tester, 'Viré');

      expect(wallet.adminQueries, contains('PAID'));
      expect(text('100,00'), findsOneWidget);
    });

    testWidgets(
      'l’export CSV enregistre le fichier du serveur, filtre compris',
      (tester) async {
        final (server, wallet) = adminWallet();
        final saver = FakeFileSave();
        await openAt(
          tester,
          server,
          '/admin/withdrawals',
          overrides: [fileSaveServiceProvider.overrideWithValue(saver)],
        );

        await tester.tap(find.byTooltip('Exporter en CSV'));
        await tester.pumpAndSettle();

        expect(wallet.exportQueries, ['REQUESTED']);
        expect(saver.saved.single.fileName, 'withdrawals.csv');
        expect(saver.saved.single.mimeType, 'text/csv');
        expect(
          String.fromCharCodes(saver.saved.single.bytes),
          startsWith('id,status'),
        );
        expect(text('Export enregistré.'), findsOneWidget);
      },
    );

    testWidgets('annuler l’enregistrement de l’export : ni succès ni échec', (
      tester,
    ) async {
      final (server, _) = adminWallet();
      final saver = FakeFileSave()..result = false;
      await openAt(
        tester,
        server,
        '/admin/withdrawals',
        overrides: [fileSaveServiceProvider.overrideWithValue(saver)],
      );

      await tester.tap(find.byTooltip('Exporter en CSV'));
      await tester.pumpAndSettle();

      expect(saver.saved, hasLength(1));
      expect(text('Export enregistré.'), findsNothing);
      expect(
        tester.widget<FailureBanner>(find.byType(FailureBanner)).failure,
        isNull,
      );
    });

    testWidgets('« Plus » mène aux retraits', (tester) async {
      final (server, _) = adminWallet();
      await openAt(tester, server, '/admin/more');

      await tapLabel(tester, 'Retraits');

      expect(text('Aucun retrait dans cette liste.'), findsNothing);
      expect(server.to('GET /api/v1/admin/withdrawals'), isNotEmpty);
    });
  });
}
