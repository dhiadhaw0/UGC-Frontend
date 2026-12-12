import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/preferences/app_preferences.dart';
import 'package:yougc/core/storage/file_pick_service.dart';
import 'package:yougc/design_system/components/media_widgets.dart'
    show imageSizeProvider;

import 'helpers/fakes.dart';
import 'helpers/project_files_fixtures.dart';
import 'helpers/pump_yougc.dart';
import 'helpers/ui_helpers.dart';

void main() {
  group('fichiers du projet — liste et envoi', () {
    testWidgets('vide : propose d’ajouter un fichier', (tester) async {
      final (server, _) = brandFiles();
      await openAt(tester, server, '/brand/bookings/bk1/project/files');

      expect(text("Aucun fichier partagé pour l'instant."), findsOneWidget);
    });

    testWidgets('liste : version, taille, commentaires à traiter', (
      tester,
    ) async {
      final (server, backend) = brandFiles();
      backend
        ..seedFile('Teaser.mp4', versions: 2)
        ..seedComment('f1v2', 'Trop sombre', timecodeMs: 5000);
      await openAt(tester, server, '/brand/bookings/bk1/project/files');

      expect(text('Teaser.mp4'), findsOneWidget);
      expect(text('Version 2 · 2 versions · 3.2 Mo'), findsOneWidget);
      expect(text('1 commentaire à traiter'), findsOneWidget);
      expect(text('Déposé par Léa Martin'), findsOneWidget);
    });

    testWidgets(
      'ajouter un fichier : choix, nom, envoi direct, enregistrement',
      (tester) async {
        final (server, backend) = brandFiles();
        final picker = FakeFilePicker()
          ..nextAttachment = sampleUpload('teaser.mp4');
        final h = await openAt(
          tester,
          server,
          '/brand/bookings/bk1/project/files',
          overrides: [filePickServiceProvider.overrideWithValue(picker)],
        );

        await tapLabel(tester, 'Ajouter un fichier', first: true);
        await h.type('Nom du fichier', 'Teaser final.mp4');
        await tester.pump();
        await tapLabel(tester, 'Ajouter');

        expect(backend.presigns.single['contentType'], 'video/mp4');
        expect(backend.puts, hasLength(1), reason: 'envoi direct au stockage');
        expect(backend.puts.single.headers['Authorization'], isNull);
        expect(backend.calls.single.$1, 'create');
        expect(backend.calls.single.$2['name'], 'Teaser final.mp4');
        expect(text('Teaser final.mp4'), findsOneWidget);
      },
    );

    testWidgets('type refusé : message, aucun appel réseau', (tester) async {
      final (server, backend) = brandFiles();
      final picker = FakeFilePicker()
        ..nextAttachment = sampleUpload(
          'virus.exe',
          contentType: 'application/x-msdownload',
        );
      final h = await openAt(
        tester,
        server,
        '/brand/bookings/bk1/project/files',
        overrides: [filePickServiceProvider.overrideWithValue(picker)],
      );

      await tapLabel(tester, 'Ajouter un fichier', first: true);
      await h.type('Nom du fichier', 'virus.exe');
      await tester.pump();
      await tapLabel(tester, 'Ajouter');

      expect(backend.presigns, isEmpty);
      expect(backend.puts, isEmpty);
    });

    testWidgets('nom déjà pris : message du serveur', (tester) async {
      final (server, backend) = brandFiles();
      backend.writeFailure = problem(409, 'PROJECT_FILE_NAME_TAKEN');
      final picker = FakeFilePicker()
        ..nextAttachment = sampleUpload('teaser.mp4');
      final h = await openAt(
        tester,
        server,
        '/brand/bookings/bk1/project/files',
        overrides: [filePickServiceProvider.overrideWithValue(picker)],
      );

      await tapLabel(tester, 'Ajouter un fichier', first: true);
      await h.type('Nom du fichier', 'teaser.mp4');
      await tester.pump();
      await tapLabel(tester, 'Ajouter');

      expect(
        text('Un fichier porte déjà ce nom : ajoutez-lui plutôt une version.'),
        findsOneWidget,
      );
    });

    testWidgets('erreur de chargement : « Réessayer » relit', (tester) async {
      final (server, backend) = brandFiles();
      backend.listFailure = problem(500, 'INTERNAL');
      await openAt(tester, server, '/brand/bookings/bk1/project/files');

      backend
        ..listFailure = null
        ..seedFile('Teaser.mp4');
      await tapLabel(tester, 'Réessayer');

      expect(text('Teaser.mp4'), findsOneWidget);
    });
  });

  group('fichier — versions et lecture', () {
    testWidgets(
      'la vidéo se lit dans le lecteur, les versions se choisissent',
      (tester) async {
        final (server, backend) = brandFiles();
        backend.seedFile('Teaser.mp4', versions: 2);
        await openAt(
          tester,
          server,
          '/brand/bookings/bk1/project/files/f1',
          overrides: [stubPlayer([])],
        );

        expect(text('lecteur https://cdn.test/f1v2'), findsOneWidget);
        await tapLabel(tester, 'Version 1');
        expect(text('lecteur https://cdn.test/f1v1'), findsOneWidget);
      },
    );

    testWidgets('ajouter une version', (tester) async {
      final (server, backend) = brandFiles();
      backend.seedFile('Teaser.mp4');
      final picker = FakeFilePicker()
        ..nextAttachment = sampleUpload('teaser-v2.mp4');
      final h = await openAt(
        tester,
        server,
        '/brand/bookings/bk1/project/files/f1',
        overrides: [
          filePickServiceProvider.overrideWithValue(picker),
          stubPlayer([]),
        ],
      );

      await tapLabel(tester, 'Ajouter une version', first: true);
      await h.type('Note sur cette version (facultatif)', 'Avec musique');
      await tester.pump();
      await tapLabel(tester, 'Ajouter');

      expect(backend.calls.single.$1, 'addVersion');
      expect(backend.calls.single.$2['note'], 'Avec musique');
      expect(text('Version 2'), findsOneWidget);
    });

    testWidgets('fichier en cours d’analyse : pas de lecture', (tester) async {
      final (server, backend) = brandFiles();
      backend.seedFile('Teaser.mp4', scan: 'PENDING');
      await openAt(
        tester,
        server,
        '/brand/bookings/bk1/project/files/f1',
        overrides: [stubPlayer([])],
      );

      expect(
        text(
          "Analyse antivirus en cours : le fichier n'est pas encore disponible.",
        ),
        findsOneWidget,
      );
      expect(find.textContaining('lecteur '), findsNothing);
    });

    testWidgets('supprimer le fichier demande confirmation', (tester) async {
      final (server, backend) = brandFiles();
      backend.seedFile('Teaser.mp4');
      await openAt(
        tester,
        server,
        '/brand/bookings/bk1/project/files/f1',
        overrides: [stubPlayer([])],
      );

      await tester.tap(find.byTooltip('Supprimer le fichier'));
      await tester.pumpAndSettle();
      expect(text('Supprimer ce fichier ?'), findsOneWidget);
      await tapLabel(tester, 'Supprimer');

      expect(backend.files, isEmpty);
    });
  });

  group('fichier — commentaires horodatés', () {
    testWidgets('commenter à la seconde courante du lecteur', (tester) async {
      final (server, backend) = brandFiles();
      backend.seedFile('Teaser.mp4');
      final h = await openAt(
        tester,
        server,
        '/brand/bookings/bk1/project/files/f1',
        overrides: [stubPlayer([])],
      );

      await tapLabel(tester, 'Avancer à 12 s');
      await tester.tap(find.text('Joindre la position actuelle (00:12)'));
      await tester.pump();
      await h.type('Votre commentaire', 'Coupez ici');
      await tester.pump();
      await tapLabel(tester, 'Publier');

      expect(backend.calls.single.$1, 'comment');
      expect(backend.calls.single.$2['message'], 'Coupez ici');
      expect(backend.calls.single.$2['timecodeMs'], 12000);
      expect(find.widgetWithText(ActionChip, '00:12'), findsOneWidget);
    });

    testWidgets('sans la case : commentaire sans position', (tester) async {
      final (server, backend) = brandFiles();
      backend.seedFile('Teaser.mp4');
      final h = await openAt(
        tester,
        server,
        '/brand/bookings/bk1/project/files/f1',
        overrides: [stubPlayer([])],
      );

      await h.type('Votre commentaire', 'Très bien');
      await tester.pump();
      await tapLabel(tester, 'Publier');

      expect(backend.calls.single.$2['timecodeMs'], isNull);
    });

    testWidgets('toucher une position déplace la lecture', (tester) async {
      final (server, backend) = brandFiles();
      backend
        ..seedFile('Teaser.mp4')
        ..seedComment('f1v1', 'Trop sombre', timecodeMs: 65000);
      final seeks = <Duration>[];
      await openAt(
        tester,
        server,
        '/brand/bookings/bk1/project/files/f1',
        overrides: [stubPlayer(seeks)],
      );

      await tester.tap(find.byTooltip('Aller à 01:05'));
      await tester.pump();

      expect(seeks, [const Duration(seconds: 65)]);
    });

    testWidgets('résoudre, rouvrir et supprimer un commentaire', (
      tester,
    ) async {
      final (server, backend) = brandFiles();
      backend
        ..seedFile('Teaser.mp4')
        ..seedComment('f1v1', 'Trop sombre');
      await openAt(
        tester,
        server,
        '/brand/bookings/bk1/project/files/f1',
        overrides: [stubPlayer([])],
      );

      await tapLabel(tester, 'Marquer comme résolu');
      expect(text('Résolu'), findsOneWidget);
      await tapLabel(tester, 'Rouvrir');
      expect(text('Résolu'), findsNothing);
      await tapLabel(tester, 'Supprimer le commentaire');

      expect(backend.calls.map((c) => c.$1), [
        'resolve',
        'reopen',
        'deleteComment',
      ]);
      expect(text('Aucun commentaire sur cette version.'), findsOneWidget);
    });

    testWidgets('une image : pas de position à joindre', (tester) async {
      final (server, backend) = brandFiles();
      backend.seedFile('Affiche.png', media: 'IMAGE');
      await openAt(tester, server, '/brand/bookings/bk1/project/files/f1');

      expect(find.textContaining('Joindre la position'), findsNothing);
      expect(text('Ouvrir le fichier'), findsOneWidget);
    });
  });

  group('fichier — suppressions décidées par le serveur', () {
    testWidgets('sans droit : ni supprimer le fichier ni le commentaire', (
      tester,
    ) async {
      final (server, backend) = creatorFiles();
      backend
        ..deletable = false
        ..seedFile('Teaser.mp4', versions: 2)
        ..seedComment('f1v2', 'Trop sombre');
      await openAt(
        tester,
        server,
        '/creator/bookings/bk1/project/files/f1',
        overrides: [stubPlayer([])],
      );

      expect(find.byTooltip('Supprimer le fichier'), findsNothing);
      expect(find.text('Supprimer le commentaire'), findsNothing);
      expect(find.text('Supprimer cette version'), findsNothing);
      expect(text('Trop sombre'), findsOneWidget);
    });

    testWidgets('supprimer une version demande confirmation', (tester) async {
      final (server, backend) = brandFiles();
      backend.seedFile('Teaser.mp4', versions: 2);
      await openAt(
        tester,
        server,
        '/brand/bookings/bk1/project/files/f1',
        overrides: [stubPlayer([])],
      );

      await tapLabel(tester, 'Supprimer cette version');
      expect(text('Supprimer la version 2 ?'), findsOneWidget);
      await tapLabel(tester, 'Supprimer');

      expect(backend.calls.map((c) => c.$1), ['deleteVersion']);
      expect(backend.files.single.versions, hasLength(1));
      // Une seule version : le bouton disparaît (il faut supprimer le fichier).
      expect(find.text('Supprimer cette version'), findsNothing);
    });
  });

  group('fichier — page d’un PDF et repère sur une image', () {
    testWidgets('un PDF : la page est envoyée et affichée', (tester) async {
      final (server, backend) = brandFiles();
      backend.seedFile('Devis.pdf', media: 'DOCUMENT');
      final h = await openAt(
        tester,
        server,
        '/brand/bookings/bk1/project/files/f1',
      );

      await h.type('Page du PDF (facultatif)', '3');
      await h.type('Votre commentaire', 'Corriger le logo');
      await tester.pump();
      await tapLabel(tester, 'Publier');

      expect(backend.calls.last.$2['pageNumber'], 3);
      expect(backend.calls.last.$2['pinX'], isNull);
      expect(find.text('Page 3'), findsOneWidget);
    });

    testWidgets('une vidéo : pas de champ de page', (tester) async {
      final (server, backend) = brandFiles();
      backend.seedFile('Teaser.mp4');
      await openAt(
        tester,
        server,
        '/brand/bookings/bk1/project/files/f1',
        overrides: [stubPlayer([])],
      );
      expect(find.text('Page du PDF (facultatif)'), findsNothing);
    });

    testWidgets(
      'une image : toucher place un repère, envoyé avec le commentaire',
      (tester) async {
        final (server, backend) = brandFiles();
        backend.seedFile('Affiche.png', media: 'IMAGE');
        final h = await openAt(
          tester,
          server,
          '/brand/bookings/bk1/project/files/f1',
          overrides: [
            imageSizeProvider.overrideWith((ref, url) => const Size(400, 300)),
          ],
        );

        expect(text("Touchez l'image pour placer un repère."), findsOneWidget);
        await tester.tap(find.byType(AspectRatio).first);
        await tester.pump();
        expect(
          text('Le commentaire sera placé sur le repère.'),
          findsOneWidget,
        );

        await h.type('Votre commentaire', 'Déplacer ce bouton');
        await tester.pump();
        await tapLabel(tester, 'Publier');

        expect(backend.calls.last.$2['pinX'], inInclusiveRange(480, 520));
        expect(backend.calls.last.$2['pinY'], inInclusiveRange(480, 520));
        expect(backend.calls.last.$2['pageNumber'], isNull);
        expect(find.text("Repère sur l'image"), findsOneWidget);
        // Le repère est consommé par l'envoi.
        expect(text("Touchez l'image pour placer un repère."), findsOneWidget);
      },
    );

    testWidgets('retirer le repère avant d’envoyer', (tester) async {
      final (server, backend) = brandFiles();
      backend.seedFile('Affiche.png', media: 'IMAGE');
      final h = await openAt(
        tester,
        server,
        '/brand/bookings/bk1/project/files/f1',
        overrides: [
          imageSizeProvider.overrideWith((ref, url) => const Size(400, 300)),
        ],
      );

      await tester.tap(find.byType(AspectRatio).first);
      await tester.pump();
      await tapLabel(tester, 'Retirer le repère');
      await h.type('Votre commentaire', 'Très bien');
      await tester.pump();
      await tapLabel(tester, 'Publier');

      expect(backend.calls.last.$2['pinX'], isNull);
      expect(backend.calls.last.$2['pinY'], isNull);
    });
  });

  group('fichiers du projet — accessibilité', () {
    void seed(FakeProjectFilesBackend b) {
      b
        ..seedFile(
          'Teaser avec un nom de fichier vraiment très long.mp4',
          versions: 2,
        )
        ..seedComment(
          'f1v2',
          'Commentaire assez long pour passer à la ligne sous grande taille de texte',
          timecodeMs: 65000,
        )
        ..seedComment('f1v2', 'Autre remarque', resolved: true);
    }

    testWidgets('texte à 200 % : la liste', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final (server, backend) = brandFiles();
      seed(backend);
      await openAt(tester, server, '/brand/bookings/bk1/project/files');
      expect(tester.takeException(), isNull);
    });

    testWidgets('texte à 200 % : un fichier', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final (server, backend) = brandFiles();
      seed(backend);
      await openAt(
        tester,
        server,
        '/brand/bookings/bk1/project/files/f1',
        overrides: [stubPlayer([])],
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('arabe à 150 %', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final prefs = MemoryPreferencesStore()..data['yougc.language'] = 'ar';
      final (server, backend) = creatorFiles();
      seed(backend);
      await openAt(
        tester,
        server,
        '/creator/bookings/bk1/project/files/f1',
        overrides: [
          preferencesStoreProvider.overrideWithValue(prefs),
          stubPlayer([]),
        ],
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('cibles tactiles et libellés', (tester) async {
      final semantics = tester.ensureSemantics();
      final (server, backend) = brandFiles();
      seed(backend);
      await openAt(
        tester,
        server,
        '/brand/bookings/bk1/project/files/f1',
        overrides: [stubPlayer([])],
      );
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      semantics.dispose();
    });
  });
}
