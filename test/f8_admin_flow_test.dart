import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers/f2_fixtures.dart';
import 'helpers/f8_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/ui_helpers.dart';

void main() {
  group('tableau de bord et navigation', () {
    testWidgets("indicateurs du serveur, rien de calculé par l'app", (
      tester,
    ) async {
      final (_, server) = adminBackend();
      await openAt(tester, server, '/admin');

      expect(text('Administration'), findsOneWidget);
      expect(text('Fonds en séquestre'), findsOneWidget);
      expect(text('2 400,00 €'), findsOneWidget);
      expect(text('9 100,50 €'), findsOneWidget);
      expect(text('910,05 €'), findsOneWidget);
      expect(text('Créateur : 40'), findsOneWidget);
      expect(text('Confirmé : 3'), findsOneWidget);
    });

    testWidgets('le menu latéral ouvre les écrans admin', (tester) async {
      final (_, server) = adminBackend();
      await openAt(tester, server, '/admin');

      await tapLabel(tester, 'Litiges');
      expect(text('Livraison incomplète'), findsOneWidget);

      await tapLabel(tester, 'Paiements');
      expect(text('Réservation b1'), findsOneWidget);

      await tapLabel(tester, 'Plus');
      expect(text("Journal d'audit"), findsOneWidget);
      expect(text('Réglages'), findsOneWidget);
    });

    testWidgets('échec du tableau de bord : message, puis « Réessayer »', (
      tester,
    ) async {
      final (admin, server) = adminBackend();
      server.on(
        'GET /api/v1/admin/dashboard',
        (_) => problem(500, 'INTERNAL_ERROR'),
      );
      await openAt(tester, server, '/admin');

      expect(find.textContaining('English detail'), findsNothing);
      expect(text('Fonds en séquestre'), findsNothing);

      server.on(
        'GET /api/v1/admin/dashboard',
        (_) => jsonResponse(200, admin.dashboard),
      );
      await tapLabel(tester, 'Réessayer');
      expect(text('Fonds en séquestre'), findsOneWidget);
    });
  });

  group('créateurs', () {
    testWidgets('valider un profil en attente', (tester) async {
      final (admin, server) = adminBackend();
      await openAt(tester, server, '/admin/creators');

      expect(text('Inès Martin'), findsOneWidget);
      expect(text('100,00 € – 300,00 €'), findsOneWidget);

      await tapLabel(tester, 'Valider');
      expect(text('Valider ce créateur ?'), findsOneWidget);
      await tapLabel(tester, 'Valider');

      expect(admin.verifications.single, {'decision': 'VERIFIED'});
      expect(text('Inès Martin'), findsNothing);
      expect(text('Aucun créateur dans cet état.'), findsOneWidget);
    });

    testWidgets('refuser exige un motif', (tester) async {
      final (admin, server) = adminBackend();
      final h = await openAt(tester, server, '/admin/creators');

      await tapLabel(tester, 'Refuser');
      await tapLabel(tester, 'Refuser');
      expect(text('Indiquez un motif.'), findsOneWidget);
      expect(admin.verifications, isEmpty);

      await h.type('Motif du refus', 'Portfolio insuffisant');
      await tapLabel(tester, 'Refuser');

      expect(admin.verifications.single, {
        'decision': 'REJECTED',
        'reason': 'Portfolio insuffisant',
      });
    });
  });

  group('paiements et remboursements', () {
    testWidgets("remboursement total : clé d'idempotence, rien de calculé", (
      tester,
    ) async {
      final (admin, server) = adminBackend();
      await openAt(tester, server, '/admin/payments');

      expect(text('Montant : 1 200,00 €'), findsOneWidget);
      // Seul le paiement en séquestre est remboursable.
      expect(find.text('Rembourser'), findsOneWidget);

      await tapLabel(tester, 'Rembourser');
      await tapLabel(tester, 'Confirmer le remboursement');

      final call = admin.refundCalls.single;
      expect(call.key, isNotEmpty);
      expect(call.body.containsKey('amount'), isFalse, reason: 'total');
      expect(admin.refundsApplied, 1);
      expect(text('Remboursement Effectué : 1 200,00 €'), findsOneWidget);
      // Relu : le paiement est remboursé, plus de bouton.
      expect(find.text('Rembourser'), findsNothing);
    });

    testWidgets('montant partiel envoyé tel que saisi, invalide refusé', (
      tester,
    ) async {
      final (admin, server) = adminBackend();
      final h = await openAt(tester, server, '/admin/payments');

      await tapLabel(tester, 'Rembourser');
      await h.type('Montant (facultatif)', 'abc');
      await tapLabel(tester, 'Confirmer le remboursement');
      expect(text('Montant invalide.'), findsOneWidget);
      expect(admin.refundCalls, isEmpty);

      await h.type('Montant (facultatif)', '50,5');
      await h.type('Motif (facultatif)', 'Geste commercial');
      await tapLabel(tester, 'Confirmer le remboursement');

      expect(admin.refundCalls.single.body, {
        'amount': 50.5,
        'reason': 'Geste commercial',
      });
    });

    testWidgets(
      'échec puis nouvel essai : la même clé, un seul remboursement',
      (tester) async {
        final (admin, server) = adminBackend();
        await openAt(tester, server, '/admin/payments');
        admin.refundFailure = problem(503, 'PAYMENT_PROVIDER_UNAVAILABLE');

        await tapLabel(tester, 'Rembourser');
        await tapLabel(tester, 'Confirmer le remboursement');
        expect(admin.refundCalls, hasLength(1));
        expect(admin.refundsApplied, 0);
        expect(find.textContaining('English detail'), findsNothing);

        admin.refundFailure = null;
        await tapLabel(tester, 'Rembourser');
        await tapLabel(tester, 'Confirmer le remboursement');

        expect(admin.refundCalls, hasLength(2));
        expect(
          admin.refundCalls[1].key,
          admin.refundCalls[0].key,
          reason: 'même intention, même clé',
        );
        expect(admin.refundsApplied, 1);
      },
    );

    testWidgets('filtre par statut', (tester) async {
      final (_, server) = adminBackend();
      await openAt(tester, server, '/admin/payments');

      await tapLabel(tester, 'Libéré', first: true);
      expect(text('Réservation b2'), findsOneWidget);
      expect(text('Réservation b1'), findsNothing);
    });
  });

  group('litiges', () {
    testWidgets('prendre en charge puis trancher en partageant', (
      tester,
    ) async {
      final (admin, server) = adminBackend();
      final h = await openAt(tester, server, '/admin/disputes');

      await tapLabel(tester, 'Prendre en charge');
      expect(admin.reviews, 1);
      expect(find.text('Prendre en charge'), findsNothing);

      await tapLabel(tester, 'Trancher', first: true);
      await tapLabel(tester, 'Confirmer la décision');
      expect(text('Indiquez un motif.'), findsWidgets);
      expect(admin.resolutions, isEmpty);

      await tapLabel(tester, 'Partager entre les deux');
      await h.type('Part de la marque (%)', '100');
      await h.type('Décision motivée', 'Livraison partielle');
      await tapLabel(tester, 'Confirmer la décision');
      expect(text('Part invalide'), findsOneWidget);
      expect(admin.resolutions, isEmpty);

      await h.type('Part de la marque (%)', '40');
      await tapLabel(tester, 'Confirmer la décision');

      final body = admin.resolutions.single;
      expect(body['decision'], 'SPLIT');
      expect(body['brandSharePercent'], 40);
      expect(body['resolution'], 'Livraison partielle');
      // Relu : ce litige est tranché, il quitte « En cours ».
      expect(text('Livraison incomplète'), findsNothing);
    });

    testWidgets('trancher pour la marque ne demande aucun pourcentage', (
      tester,
    ) async {
      final (admin, server) = adminBackend();
      final h = await openAt(tester, server, '/admin/disputes');

      await tapLabel(tester, 'Trancher', first: true);
      await tapLabel(tester, 'Rembourser la marque');
      expect(find.text('Part de la marque (%)'), findsNothing);
      await h.type('Décision motivée', 'Contenu non livré');
      await tapLabel(tester, 'Confirmer la décision');

      expect(admin.resolutions.single, {
        'decision': 'BRAND',
        'resolution': 'Contenu non livré',
      });
    });

    testWidgets('déjà tranché ailleurs : message clair et liste relue', (
      tester,
    ) async {
      final (admin, server) = adminBackend();
      final h = await openAt(tester, server, '/admin/disputes');
      admin.resolveFailure = problem(409, 'DISPUTE_RESOLVED');

      await tapLabel(tester, 'Trancher', first: true);
      await tapLabel(tester, 'Libérer au créateur');
      await h.type('Décision motivée', 'OK');
      await tapLabel(tester, 'Confirmer la décision');

      expect(text('Ce litige est déjà tranché.'), findsOneWidget);
      expect(find.textContaining('English detail'), findsNothing);
      expect(text('Livraison incomplète'), findsNothing);
    });

    testWidgets("retrait : motif obligatoire, clé d'idempotence", (
      tester,
    ) async {
      final (admin, server) = adminBackend();
      final h = await openAt(tester, server, '/admin/disputes');

      await tapLabel(tester, 'Retirer le créateur et rembourser');
      await tapLabel(tester, 'Retirer et rembourser');
      expect(text('Indiquez un motif.'), findsOneWidget);
      expect(admin.removals, isEmpty);

      await h.type('Motif du retrait', 'Contenu non conforme');
      await tapLabel(tester, 'Retirer et rembourser');

      final call = admin.removals.single;
      expect(call['key'], isNotEmpty);
      expect(call['reason'], 'Contenu non conforme');
      expect(text('Créateur retiré.'), findsOneWidget);
    });

    testWidgets('onglet « Tranchés »', (tester) async {
      final (admin, server) = adminBackend();
      admin.disputes[0]
        ..['status'] = 'RESOLVED_CREATOR'
        ..['resolution'] = 'Livré conforme';
      await openAt(tester, server, '/admin/disputes');

      expect(text('Livraison incomplète'), findsNothing);
      await tapLabel(tester, 'Tranchés');
      expect(text('Livraison incomplète'), findsOneWidget);
      expect(text('Décision : Livré conforme'), findsOneWidget);
      expect(find.text('Trancher'), findsNothing);
    });
  });

  group('briefs sur mesure', () {
    testWidgets('composer une équipe avec un créateur validé', (tester) async {
      final (admin, server) = adminBackend();
      final h = await openAt(tester, server, '/admin/curated');

      expect(admin.queries.last['bookingMode'], 'CURATED');
      expect(admin.queries.last['status'], 'SUBMITTED');
      expect(text('Lancement de la gamme'), findsOneWidget);

      await tapLabel(tester, 'Créer une équipe');
      await tapLabel(tester, "Créer l'équipe");
      expect(text("Donnez un nom à l'équipe."), findsOneWidget);
      expect(text('Ajoutez au moins un créateur.'), findsOneWidget);
      expect(admin.teams, isEmpty);

      await h.type("Nom de l'équipe", 'Équipe lifestyle');
      await tapLabel(tester, 'Ajouter un créateur');
      // Seuls les créateurs validés sont proposés.
      expect(text('Inès Martin'), findsNothing);
      await tapLabel(tester, 'Hugo Roux');
      expect(text('Hugo Roux'), findsOneWidget);

      await tapLabel(tester, "Créer l'équipe");

      expect(admin.teams.single['name'], 'Équipe lifestyle');
      expect(admin.teams.single['members'], [
        {'creatorId': 'c2', 'role': 'VIDEOGRAPHER'},
      ]);
      expect(text('Équipe créée.'), findsOneWidget);
    });
  });

  group('catalogue et paramètres', () {
    Finder field(int i) => find.byType(TextField).at(i);

    testWidgets('fourchettes : modifier un palier', (tester) async {
      final (admin, server) = adminBackend();
      await openAt(tester, server, '/admin/catalog');

      // Palier « Standard » (deuxième) : 100 – 300 déjà connus.
      expect(tester.widget<TextField>(field(2)).controller?.text, '100');
      await tester.enterText(field(3), '350');
      await tapLabel(tester, 'Enregistrer ce rôle');

      expect(admin.rateUpdates.single, {
        'ranges': [
          {
            'role': 'PHOTOGRAPHER',
            'budgetTier': 'STANDARD',
            'minRate': 100,
            'maxRate': 350,
          },
        ],
      });
      expect(text('Fourchettes enregistrées.'), findsOneWidget);
    });

    testWidgets("minimum au-dessus du maximum : rien n'est envoyé", (
      tester,
    ) async {
      final (admin, server) = adminBackend();
      await openAt(tester, server, '/admin/catalog');

      await tester.enterText(field(2), '500');
      await tapLabel(tester, 'Enregistrer ce rôle');

      expect(text('Vérifiez les montants'), findsOneWidget);
      expect(admin.rateUpdates, isEmpty);
    });

    testWidgets('paramètre métier : valeur obligatoire puis envoyée', (
      tester,
    ) async {
      final (admin, server) = adminBackend();
      final h = await openAt(tester, server, '/admin/settings');

      expect(text('valeurs actuelles'), findsOneWidget);
      await tapLabel(tester, 'Enregistrer le paramètre');
      expect(text('Saisissez une valeur.'), findsOneWidget);
      expect(admin.settingUpdates, isEmpty);

      await h.type('Nouvelle valeur', '12.5');
      await tapLabel(tester, 'Enregistrer le paramètre');

      expect(admin.settingUpdates.single, {'value': '12.5'});
      expect(text('platform_fee_percent'), findsOneWidget);
    });
  });

  group('modération, fichiers et audit', () {
    testWidgets('retirer un contenu signalé exige un motif', (tester) async {
      final (admin, server) = adminBackend();
      final h = await openAt(tester, server, '/admin/reports');

      expect(text('Achetez vite'), findsOneWidget);
      await tapLabel(tester, 'Retirer le contenu', first: true);
      await tapLabel(tester, 'Retirer le contenu');
      expect(text('Un motif est obligatoire'), findsOneWidget);
      expect(admin.reportResolutions, isEmpty);

      await h.type('Note', 'Spam avéré');
      await tapLabel(tester, 'Retirer le contenu');

      expect(admin.reportResolutions.single, {
        'action': 'REMOVE_CONTENT',
        'note': 'Spam avéré',
      });
      expect(text('Aucun signalement.'), findsOneWidget);
    });

    testWidgets('rejeter un signalement : note facultative', (tester) async {
      final (admin, server) = adminBackend();
      await openAt(tester, server, '/admin/reports');

      await tapLabel(tester, 'Rejeter', first: true);
      await tapLabel(tester, 'Rejeter');

      expect(admin.reportResolutions.single, {'action': 'DISMISS'});
    });

    testWidgets("relancer l'analyse d'un fichier en erreur", (tester) async {
      final (admin, server) = adminBackend();
      await openAt(tester, server, '/admin/files');

      expect(text('video/mp4'), findsOneWidget);
      expect(text('5,0 Mo'), findsOneWidget);
      await tapLabel(tester, "Relancer l'analyse");

      expect(admin.rescans, 1);
      expect(text('Aucun fichier.'), findsOneWidget);
    });

    testWidgets("journal d'audit : détail et filtre par entité", (
      tester,
    ) async {
      final (admin, server) = adminBackend();
      final h = await openAt(tester, server, '/admin/audit');

      expect(text('DISPUTE_RESOLVED'), findsOneWidget);
      await tapLabel(tester, 'DISPUTE_RESOLVED');
      expect(text('Avant'), findsOneWidget);
      expect(find.textContaining('RESOLVED_BRAND'), findsWidgets);

      await h.type("Identifiant de l'entité", 'd1');
      await tapLabel(tester, 'Filtrer');
      expect(admin.queries.last['entityId'], 'd1');
      expect(admin.queries.last.containsKey('entityType'), isFalse);
    });
  });

  group('accès', () {
    testWidgets('une marque ne voit pas le back-office', (tester) async {
      final server = brandServer();
      final h = await openAt(tester, server, '/admin/payments');

      expect(text('Réservation b1'), findsNothing);
      expect(h.server.to('GET /api/v1/admin/payments'), isEmpty);
    });
  });
}
