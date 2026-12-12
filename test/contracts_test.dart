import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/preferences/app_preferences.dart';
import 'package:yougc/core/storage/file_save_service.dart';

import 'helpers/contracts_fixtures.dart';
import 'helpers/f7_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/ui_helpers.dart';

void main() {
  group('contrats — liste', () {
    testWidgets('marque : vide, invite à en préparer un', (tester) async {
      final (server, _) = brandContracts();
      await openAt(tester, server, '/brand/bookings/bk1/project/contracts');

      expect(
        text(
          'Aucun contrat. Préparez-en un pour chaque créateur dont vous utiliserez les contenus.',
        ),
        findsOneWidget,
      );
      expect(text('Nouveau contrat'), findsOneWidget);
    });

    testWidgets('créateur : ne voit que son contrat, sans bouton de création', (
      tester,
    ) async {
      final (server, backend) = creatorContracts();
      backend
        ..seed(status: 'PROPOSED')
        ..seed(creatorId: 'c2', status: 'PROPOSED');
      await openAt(tester, server, '/creator/bookings/bk1/project/contracts');

      expect(text('Léa Martin'), findsOneWidget);
      expect(text('Sam Roux'), findsNothing);
      expect(text('À signer'), findsOneWidget);
      expect(text('Signé par la marque'), findsOneWidget);
      expect(find.text('Nouveau contrat'), findsNothing);
    });

    testWidgets('créateur sans contrat : message adapté', (tester) async {
      final (server, _) = creatorContracts();
      await openAt(tester, server, '/creator/bookings/bk1/project/contracts');

      expect(
        text('La marque ne vous a pas encore proposé de contrat.'),
        findsOneWidget,
      );
    });

    testWidgets('erreur de chargement : « Réessayer » relit', (tester) async {
      final (server, backend) = brandContracts();
      backend.listFailure = problem(500, 'INTERNAL');
      await openAt(tester, server, '/brand/bookings/bk1/project/contracts');

      backend
        ..listFailure = null
        ..seed();
      await tapLabel(tester, 'Réessayer');

      expect(text('Léa Martin'), findsOneWidget);
    });
  });

  group('contrats — création du brouillon', () {
    testWidgets('créateur, modèle, supports et durée : brouillon créé', (
      tester,
    ) async {
      final (server, backend) = brandContracts();
      final h = await openAt(
        tester,
        server,
        '/brand/bookings/bk1/project/contracts/new',
      );

      await tester.tap(find.text('Créateur'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sam Roux').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Modèle'));
      await tester.pumpAndSettle();
      await tester.tap(find.textContaining('Cession des droits').last);
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilterChip, 'Site web'));
      await tester.pump();
      await tester.tap(find.widgetWithText(FilterChip, 'Réseaux sociaux'));
      await tester.pump();
      await h.type('Durée (mois)', '6');
      await tester.pump();
      await tapLabel(tester, 'Créer le brouillon');

      final call = backend.calls.single;
      expect(call.$1, 'create');
      expect(call.$2['creatorId'], 'c2');
      expect(call.$2['templateId'], 't-fr');
      final terms = call.$2['terms'] as Map;
      expect(terms['usageScopes'], containsAll(['WEBSITE', 'SOCIAL']));
      expect(terms['usageMonths'], 6);
      expect(terms['perpetual'], false);
      expect(terms['territoryCodes'], isEmpty, reason: 'monde entier');
    });

    testWidgets('au moins un support est obligatoire', (tester) async {
      final (server, backend) = brandContracts();
      await openAt(tester, server, '/brand/bookings/bk1/project/contracts/new');

      await tester.tap(find.text('Créateur'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sam Roux').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Modèle'));
      await tester.pumpAndSettle();
      await tester.tap(find.textContaining('Cession des droits').last);
      await tester.pumpAndSettle();
      await tapLabel(tester, 'Créer le brouillon');

      expect(text('Choisissez au moins un support.'), findsOneWidget);
      expect(backend.calls, isEmpty);
    });

    testWidgets('pays invalides : refusés avant l’envoi', (tester) async {
      final (server, backend) = brandContracts();
      final h = await openAt(
        tester,
        server,
        '/brand/bookings/bk1/project/contracts/new',
      );

      await tester.tap(find.text('Monde entier'));
      await tester.pump();
      await h.type(
        'Pays concernés (codes à 2 lettres, séparés par des virgules)',
        'TUNISIE',
      );
      await tester.pump();
      await tapLabel(tester, 'Créer le brouillon');

      expect(backend.calls, isEmpty);
    });

    testWidgets('modifier un brouillon : conditions préremplies', (
      tester,
    ) async {
      final (server, backend) = brandContracts();
      backend.seed();
      final h = await openAt(
        tester,
        server,
        '/brand/bookings/bk1/project/contracts/ct1/edit',
      );

      final months = tester.widget<TextField>(
        find.widgetWithText(TextField, '12'),
      );
      expect(months.controller!.text, '12');
      await h.type('Durée (mois)', '24');
      await tester.pump();
      await tapLabel(tester, 'Enregistrer');

      expect(backend.calls.last.$1, 'update');
      expect(backend.calls.last.$2['usageMonths'], 24);
    });

    testWidgets('un contrat déjà en cours : message du serveur', (
      tester,
    ) async {
      final (server, backend) = brandContracts();
      backend.writeFailure = problem(409, 'CONTRACT_ALREADY_EXISTS');
      await openAt(tester, server, '/brand/bookings/bk1/project/contracts/new');

      await tester.tap(find.text('Créateur'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sam Roux').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Modèle'));
      await tester.pumpAndSettle();
      await tester.tap(find.textContaining('Cession des droits').last);
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilterChip, 'Site web'));
      await tester.pump();
      await tapLabel(tester, 'Créer le brouillon');

      expect(
        text(
          "Un contrat est déjà en cours pour ce créateur : retirez-le ou terminez-le d'abord.",
        ),
        findsOneWidget,
      );
    });
  });

  group('contrats — signature', () {
    testWidgets(
      'la marque signe et propose : le nom et l’acceptation sont obligatoires',
      (tester) async {
        final (server, backend) = brandContracts();
        backend.seed();
        final h = await openAt(
          tester,
          server,
          '/brand/bookings/bk1/project/contracts/ct1',
        );

        expect(text('Brouillon'), findsOneWidget);
        expect(text('Texte du contrat'), findsOneWidget);
        await tapLabel(tester, 'Signer et proposer', first: true);
        await h.type('Votre nom complet', 'Sami Ben Ali');
        await tester.pump();
        await tapLabel(tester, 'Signer et proposer');
        expect(text('Cochez la case pour accepter.'), findsOneWidget);
        expect(backend.calls.where((c) => c.$1 == 'propose'), isEmpty);

        await tester.tap(find.byType(CheckboxListTile));
        await tester.pump();
        await tapLabel(tester, 'Signer et proposer');

        expect(backend.calls.last.$1, 'propose');
        expect(backend.calls.last.$2['signedName'], 'Sami Ben Ali');
        expect(backend.calls.last.$2['accepted'], true);
        expect(text('À signer'), findsOneWidget);
        expect(
          find.text('Marque : Sami Ben Ali, le 12 déc. 2026'),
          findsOneWidget,
        );
        expect(
          find.text('a' * 64),
          findsOneWidget,
          reason: 'empreinte affichée',
        );
        // gelé : plus de modification, mais on peut retirer la proposition
        expect(find.text('Modifier'), findsNothing);
        expect(text('Retirer la proposition'), findsOneWidget);
      },
    );

    testWidgets('retirer une proposition demande confirmation', (tester) async {
      final (server, backend) = brandContracts();
      backend.seed(status: 'PROPOSED');
      await openAt(tester, server, '/brand/bookings/bk1/project/contracts/ct1');

      await tapLabel(tester, 'Retirer la proposition', first: true);
      expect(text('Retirer cette proposition ?'), findsOneWidget);
      await tapLabel(tester, 'Retirer la proposition');

      expect(backend.calls.last.$1, 'withdraw');
      expect(text('Retiré'), findsOneWidget);
    });

    testWidgets('le créateur signe : état SIGNÉ et deux signatures', (
      tester,
    ) async {
      final (server, backend) = creatorContracts();
      backend.seed(status: 'PROPOSED');
      final h = await openAt(
        tester,
        server,
        '/creator/bookings/bk1/project/contracts/ct1',
      );

      expect(find.text('Signer et proposer'), findsNothing);
      await tapLabel(tester, 'Signer le contrat', first: true);
      await h.type('Votre nom complet', 'Lina Gharbi');
      await tester.pump();
      await tester.tap(find.byType(CheckboxListTile));
      await tester.pump();
      await tapLabel(tester, 'Signer le contrat');

      expect(backend.calls.last.$1, 'sign');
      expect(backend.calls.last.$2['signedName'], 'Lina Gharbi');
      expect(text('Signé'), findsOneWidget);
      expect(
        find.text('Créateur : Lina Gharbi, le 12 déc. 2026'),
        findsOneWidget,
      );
      expect(find.text('Signer le contrat'), findsNothing);
    });

    testWidgets('contenu modifié depuis la proposition : refus du serveur', (
      tester,
    ) async {
      final (server, backend) = creatorContracts();
      backend
        ..seed(status: 'PROPOSED')
        ..writeFailure = problem(409, 'CONTRACT_TAMPERED');
      final h = await openAt(
        tester,
        server,
        '/creator/bookings/bk1/project/contracts/ct1',
      );

      await tapLabel(tester, 'Signer le contrat', first: true);
      await h.type('Votre nom complet', 'Lina Gharbi');
      await tester.pump();
      await tester.tap(find.byType(CheckboxListTile));
      await tester.pump();
      await tapLabel(tester, 'Signer le contrat');

      expect(
        text(
          'Le contenu du contrat a changé depuis sa proposition : il ne peut pas être signé.',
        ),
        findsOneWidget,
      );
      expect(text('À signer'), findsOneWidget);
    });

    testWidgets('refuser demande un motif', (tester) async {
      final (server, backend) = creatorContracts();
      backend.seed(status: 'PROPOSED');
      final h = await openAt(
        tester,
        server,
        '/creator/bookings/bk1/project/contracts/ct1',
      );

      await tapLabel(tester, 'Refuser', first: true);
      await tapLabel(tester, 'Refuser');
      expect(text('Expliquez pourquoi vous refusez.'), findsOneWidget);
      expect(backend.calls.where((c) => c.$1 == 'decline'), isEmpty);

      await h.type('Motif du refus', 'Durée trop longue');
      await tester.pump();
      await tapLabel(tester, 'Refuser');

      expect(backend.calls.last.$2['reason'], 'Durée trop longue');
      expect(text('Refusé'), findsOneWidget);
      expect(text('Motif du refus : Durée trop longue'), findsOneWidget);
    });

    testWidgets('télécharger le PDF l’enregistre', (tester) async {
      final (server, backend) = brandContracts();
      backend.seed(status: 'SIGNED');
      final saver = FakeFileSave();
      await openAt(
        tester,
        server,
        '/brand/bookings/bk1/project/contracts/ct1',
        overrides: [fileSaveServiceProvider.overrideWithValue(saver)],
      );

      await tapLabel(tester, 'Télécharger le PDF');

      expect(backend.pdfDownloads, 1);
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
      final (server, backend) = brandContracts();
      backend.seed(status: 'SIGNED');
      final saver = FakeFileSave()..result = false;
      await openAt(
        tester,
        server,
        '/brand/bookings/bk1/project/contracts/ct1',
        overrides: [fileSaveServiceProvider.overrideWithValue(saver)],
      );

      await tapLabel(tester, 'Télécharger le PDF');

      expect(text('PDF enregistré.'), findsNothing);
    });
  });

  group('contrats — accessibilité', () {
    testWidgets('texte à 200 % : détail d’un contrat signé', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final (server, backend) = brandContracts();
      backend.seed(status: 'SIGNED');
      await openAt(tester, server, '/brand/bookings/bk1/project/contracts/ct1');
      expect(tester.takeException(), isNull);
    });

    testWidgets('texte à 200 % : formulaire', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final (server, _) = brandContracts();
      await openAt(tester, server, '/brand/bookings/bk1/project/contracts/new');
      expect(tester.takeException(), isNull);
    });

    testWidgets('arabe à 150 %', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final prefs = MemoryPreferencesStore()..data['yougc.language'] = 'ar';
      final (server, backend) = creatorContracts();
      backend.seed(status: 'PROPOSED');
      await openAt(
        tester,
        server,
        '/creator/bookings/bk1/project/contracts/ct1',
        overrides: [preferencesStoreProvider.overrideWithValue(prefs)],
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('cibles tactiles et libellés', (tester) async {
      final semantics = tester.ensureSemantics();
      final (server, backend) = brandContracts();
      backend.seed();
      await openAt(tester, server, '/brand/bookings/bk1/project/contracts/ct1');
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      semantics.dispose();
    });
  });
}
