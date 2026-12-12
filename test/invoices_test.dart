import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/storage/file_save_service.dart';

import 'helpers/f7_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/invoices_fixtures.dart';
import 'helpers/ui_helpers.dart';

/// Factures de commission, relevés de paiement et identité de facturation :
/// tout est affiché tel que le serveur le donne.
void main() {
  group('Mes documents (créateur)', () {
    testWidgets(
      'liste la facture et les relevés avec les montants du serveur',
      (tester) async {
        final (_, server) = creatorInvoices();
        await openAt(tester, server, '/creator/me/invoices');

        expect(text('FA-2026-000001'), findsOneWidget);
        expect(text('RV-2026-000001'), findsOneWidget);
        expect(text('Facture de commission'), findsWidgets);
        expect(text('Relevé de paiement'), findsWidgets);
        // Facture : HT, TVA, TTC (valeurs du serveur, rien de recalculé).
        expect(text('63,03'), findsOneWidget);
        expect(text('TVA (19 %)'), findsOneWidget);
        expect(text('11,97'), findsOneWidget);
        // Relevé : part, commission retenue, net versé.
        expect(text('Net versé'), findsWidgets);
        expect(text('425,00'), findsWidgets);
        expect(text('Ce relevé n’est pas un document fiscal.'), findsWidgets);
      },
    );

    testWidgets('le filtre « Factures » demande ce type au serveur', (
      tester,
    ) async {
      final (backend, server) = creatorInvoices();
      await openAt(tester, server, '/creator/me/invoices');

      await tapLabel(tester, 'Factures');

      expect(
        backend.listCalls.last.queryParameters['kind'],
        'COMMISSION_INVOICE',
      );
      expect(text('FA-2026-000001'), findsOneWidget);
      expect(text('RV-2026-000001'), findsNothing);
    });

    testWidgets('sans document : état vide', (tester) async {
      final (backend, server) = creatorInvoices();
      backend.invoices.clear();
      await openAt(tester, server, '/creator/me/invoices');

      expect(text('Aucun document pour le moment.'), findsOneWidget);
    });

    testWidgets('erreur serveur : message et « Réessayer »', (tester) async {
      final (backend, server) = creatorInvoices();
      var fail = true;
      server.on('GET /api/v1/invoices', (r) {
        if (fail) return problem(503, 'SERVICE_UNAVAILABLE');
        return jsonResponse(200, {
          'content': backend.invoices,
          'page': 0,
          'size': 20,
          'totalElements': 3,
          'totalPages': 1,
        });
      });
      await openAt(tester, server, '/creator/me/invoices');

      expect(text('Réessayer'), findsOneWidget);
      fail = false;
      await tapLabel(tester, 'Réessayer');

      expect(text('FA-2026-000001'), findsOneWidget);
    });

    testWidgets('télécharger le PDF l’enregistre sous le numéro du document', (
      tester,
    ) async {
      final (backend, server) = creatorInvoices();
      final saver = FakeFileSave();
      await openAt(
        tester,
        server,
        '/creator/me/invoices',
        overrides: [fileSaveServiceProvider.overrideWithValue(saver)],
      );

      await tapLabel(tester, 'Télécharger le PDF', first: true);

      expect(backend.pdfDownloads, 1);
      expect(saver.saved.single.fileName, 'FA-2026-000001.pdf');
      expect(saver.saved.single.mimeType, 'application/pdf');
      expect(
        String.fromCharCodes(saver.saved.single.bytes),
        startsWith('%PDF-'),
      );
      expect(text('PDF enregistré.'), findsOneWidget);
    });

    testWidgets('annuler l’enregistrement : ni succès ni échec', (
      tester,
    ) async {
      final (_, server) = creatorInvoices();
      final saver = FakeFileSave()..result = false;
      await openAt(
        tester,
        server,
        '/creator/me/invoices',
        overrides: [fileSaveServiceProvider.overrideWithValue(saver)],
      );

      await tapLabel(tester, 'Télécharger le PDF', first: true);

      expect(saver.saved, hasLength(1));
      expect(text('PDF enregistré.'), findsNothing);
    });
  });

  group('Identité de facturation', () {
    testWidgets('sans identité : formulaire vide et invitation à la remplir', (
      tester,
    ) async {
      final (_, server) = creatorInvoices();
      await openAt(tester, server, '/creator/me/billing');

      expect(text('Renseignez votre identité de facturation'), findsOneWidget);
    });

    testWidgets(
      'champs obligatoires : rien n’est envoyé tant qu’ils manquent',
      (tester) async {
        final (backend, server) = creatorInvoices();
        await openAt(tester, server, '/creator/me/billing');

        await tapLabel(tester, 'Enregistrer');

        expect(backend.saves, isEmpty);
      },
    );

    testWidgets('enregistre l’identité saisie', (tester) async {
      final (backend, server) = creatorInvoices();
      await openAt(tester, server, '/creator/me/billing');

      await tester.enterText(
        find.bySemanticsLabel(RegExp('Nom légal')),
        'Sana Ben Ali SUARL',
      );
      await tester.enterText(
        find.bySemanticsLabel(RegExp('Adresse')),
        '12 rue de Tunis',
      );
      await tapLabel(tester, 'Enregistrer');

      expect(backend.saves.single['legalName'], 'Sana Ben Ali SUARL');
      expect(backend.saves.single['address'], '12 rue de Tunis');
      expect(backend.saves.single['country'], 'TN');
      expect(backend.saves.single['taxId'], isNull);
      expect(text('Modifications enregistrées.'), findsOneWidget);
    });

    testWidgets('préremplit l’identité existante', (tester) async {
      final (backend, server) = creatorInvoices();
      backend.profile = {
        'legalName': 'Sana SUARL',
        'taxId': '1234567A',
        'address': 'Tunis',
        'country': 'TN',
      };
      await openAt(tester, server, '/creator/me/billing');

      expect(find.text('Sana SUARL'), findsOneWidget);
      expect(find.text('1234567A'), findsOneWidget);
      expect(
        text('Un document déjà émis n’est jamais modifié'),
        findsOneWidget,
      );
    });

    testWidgets('refus du serveur : bannière, formulaire conservé', (
      tester,
    ) async {
      final (backend, server) = creatorInvoices();
      backend.saveFailure = problem(403, 'FORBIDDEN');
      await openAt(tester, server, '/creator/me/billing');
      await tester.enterText(
        find.bySemanticsLabel(RegExp('Nom légal')),
        'X SUARL',
      );
      await tester.enterText(find.bySemanticsLabel(RegExp('Adresse')), 'Tunis');

      await tapLabel(tester, 'Enregistrer');

      expect(backend.saves, hasLength(1));
      expect(text('Modifications enregistrées.'), findsNothing);
      expect(find.text('X SUARL'), findsOneWidget);
      expect(isEnabled(tester, 'Enregistrer'), isTrue);
    });
  });

  group('Factures et relevés (admin)', () {
    testWidgets('l’admin voit tous les documents', (tester) async {
      final (backend, server) = adminInvoices();
      await openAt(tester, server, '/admin/invoices');

      expect(text('Factures et relevés'), findsWidgets);
      expect(text('FA-2026-000001'), findsOneWidget);
      expect(text('Sana Ben Ali'), findsWidgets);
      expect(backend.listCalls, isNotEmpty);
    });

    testWidgets('« Plus » mène à la liste des documents', (tester) async {
      final (_, server) = adminInvoices();
      await openAt(tester, server, '/admin/more');

      await tapLabel(tester, 'Factures et relevés');

      expect(text('FA-2026-000001'), findsOneWidget);
    });

    testWidgets(
      'activer la facturation sans identité d’émetteur : message localisé',
      (tester) async {
        final (_, server) = adminInvoices();
        server.on(
          'PUT /api/v1/admin/settings/invoicing_enabled',
          (_) => problem(422, 'INVOICING_NOT_CONFIGURED'),
        );
        final h = await openAt(tester, server, '/admin/settings');

        await tester.tap(find.byType(DropdownButtonFormField<String>));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Facturation activée (true ou false)').last);
        await tester.pumpAndSettle();
        await h.type('Nouvelle valeur', 'true');
        await tapLabel(tester, 'Enregistrer le paramètre');

        expect(
          text(
            'Renseignez la raison sociale, le matricule fiscal et l’adresse',
          ),
          findsOneWidget,
        );
        expect(
          text('English detail that must never be displayed'),
          findsNothing,
        );
      },
    );
  });
}
