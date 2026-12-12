import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/preferences/app_preferences.dart';

import 'helpers/fakes.dart';
import 'helpers/project_fixtures.dart';
import 'helpers/ui_helpers.dart';

void main() {
  group('tableau de projet — marque', () {
    testWidgets('vide : invite à ajouter un jalon', (tester) async {
      final (server, _) = brandProject();
      await openAt(tester, server, '/brand/bookings/bk1/project');

      expect(
        text(
          'Aucun jalon. Ajoutez-en pour cadrer le projet et suivre sa validation.',
        ),
        findsOneWidget,
      );
      expect(text("Aucune tâche pour l'instant."), findsOneWidget);
    });

    testWidgets('ajouter un jalon, puis le voir au tableau', (tester) async {
      final (server, backend) = brandProject();
      final h = await openAt(tester, server, '/brand/bookings/bk1/project');

      await tapLabel(tester, 'Ajouter un jalon');
      await h.type('Titre du jalon', 'Premier jet');
      await tester.pump();
      await tapLabel(tester, 'Enregistrer');

      expect(backend.calls.first.$1, 'createMilestone');
      expect(backend.calls.first.$2['title'], 'Premier jet');
      expect(text('Premier jet'), findsOneWidget);
      expect(text('Prévu'), findsOneWidget);
      expect(text('0 sur 1 jalons approuvés'), findsOneWidget);
    });

    testWidgets('ajouter une tâche assignée à un membre de l’équipe', (
      tester,
    ) async {
      final (server, backend) = brandProject();
      final h = await openAt(tester, server, '/brand/bookings/bk1/project');

      await tapLabel(tester, 'Ajouter une tâche');
      await h.type('Titre de la tâche', 'Montage');
      await tester.pump();
      await tester.tap(find.text('Responsable'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sam Roux').last);
      await tester.pumpAndSettle();
      await tapLabel(tester, 'Enregistrer');

      expect(backend.calls.first.$2['assigneeCreatorId'], 'c2');
      expect(text('Montage'), findsOneWidget);
      expect(text('Assignée à Sam Roux'), findsOneWidget);
    });

    testWidgets('un jalon soumis : approuver demande confirmation', (
      tester,
    ) async {
      final (server, backend) = brandProject();
      backend.seedMilestone('Premier jet', status: 'SUBMITTED');
      await openAt(tester, server, '/brand/bookings/bk1/project');

      await tapLabel(tester, 'Premier jet');
      await tapLabel(tester, 'Approuver', first: true);
      expect(text('Approuver ce jalon ?'), findsOneWidget);
      await tapLabel(tester, 'Approuver');

      expect(backend.calls.any((c) => c.$1 == 'approve'), isTrue);
      expect(text('Approuvé'), findsWidgets);
      // verrouillé : plus d'action de décision
      expect(find.text('Demander des changements'), findsNothing);
    });

    testWidgets('demander des changements : le message est obligatoire', (
      tester,
    ) async {
      final (server, backend) = brandProject();
      backend.seedMilestone('Premier jet', status: 'SUBMITTED');
      final h = await openAt(tester, server, '/brand/bookings/bk1/project');
      await tapLabel(tester, 'Premier jet');

      await tapLabel(tester, 'Demander des changements', first: true);
      await tapLabel(tester, 'Demander des changements');
      expect(text('Expliquez ce qui doit changer.'), findsOneWidget);
      expect(backend.calls.where((c) => c.$1 == 'requestChanges'), isEmpty);

      await h.type('Ce qui doit changer', 'Plus de rythme');
      await tester.pump();
      await tapLabel(tester, 'Demander des changements');

      expect(backend.calls.last.$2['message'], 'Plus de rythme');
      expect(text('Changements demandés'), findsWidgets);
      expect(text('Acme a demandé des changements'), findsOneWidget);
      expect(text('Plus de rythme'), findsOneWidget);
    });

    testWidgets('supprimer un jalon demande confirmation', (tester) async {
      final (server, backend) = brandProject();
      backend.seedMilestone('Premier jet');
      await openAt(tester, server, '/brand/bookings/bk1/project');
      await tapLabel(tester, 'Premier jet');

      await tapLabel(tester, 'Supprimer');
      expect(text('Supprimer ce jalon ?'), findsOneWidget);
      await tapLabel(tester, 'Supprimer');

      expect(backend.milestones, isEmpty);
    });

    testWidgets('réservation close : lecture seule', (tester) async {
      final (server, backend) = brandProject(open: false);
      backend.seedMilestone('Premier jet');
      await openAt(tester, server, '/brand/bookings/bk1/project');

      expect(
        text('La réservation est close : le tableau est en lecture seule.'),
        findsOneWidget,
      );
      expect(find.text('Ajouter un jalon'), findsNothing);
      expect(find.text('Ajouter une tâche'), findsNothing);
    });

    testWidgets('refus du serveur : message localisé', (tester) async {
      final (server, backend) = brandProject();
      backend.writeFailure = problem(409, 'PROJECT_CLOSED');
      final h = await openAt(tester, server, '/brand/bookings/bk1/project');

      await tapLabel(tester, 'Ajouter un jalon');
      await h.type('Titre du jalon', 'Tard');
      await tester.pump();
      await tapLabel(tester, 'Enregistrer');

      expect(
        text(
          'La réservation est close : le tableau ne peut plus être modifié.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('erreur de chargement : « Réessayer » relit', (tester) async {
      final (server, backend) = brandProject();
      backend.boardFailure = problem(500, 'INTERNAL');
      await openAt(tester, server, '/brand/bookings/bk1/project');

      backend
        ..boardFailure = null
        ..seedMilestone('Premier jet');
      await tapLabel(tester, 'Réessayer');

      expect(text('Premier jet'), findsOneWidget);
    });
  });

  group('tableau de projet — créateur', () {
    testWidgets('soumettre un jalon avec un message', (tester) async {
      final (server, backend) = creatorProject();
      backend.seedMilestone('Premier jet', status: 'IN_PROGRESS');
      final h = await openAt(tester, server, '/creator/bookings/bk1/project');
      await tapLabel(tester, 'Premier jet');

      expect(find.text('Approuver'), findsNothing);
      await tapLabel(tester, 'Soumettre pour validation', first: true);
      await h.type('Message (facultatif)', 'Voici le premier jet');
      await tester.pump();
      await tapLabel(tester, 'Soumettre pour validation');

      expect(backend.calls.last.$1, 'submit');
      expect(backend.calls.last.$2['message'], 'Voici le premier jet');
      expect(text('À valider'), findsWidgets);
      expect(text('Léa Martin a soumis le jalon'), findsOneWidget);
    });

    testWidgets('ne gère pas les jalons mais ajoute ses tâches', (
      tester,
    ) async {
      final (server, backend) = creatorProject();
      backend.seedMilestone('Premier jet');
      final h = await openAt(tester, server, '/creator/bookings/bk1/project');

      expect(find.text('Ajouter un jalon'), findsNothing);
      await tapLabel(tester, 'Ajouter une tâche');
      expect(find.text('Responsable'), findsNothing);
      await h.type('Titre de la tâche', 'Repérage');
      await tester.pump();
      await tapLabel(tester, 'Enregistrer');

      expect(backend.calls.last.$1, 'createTask');
      expect(backend.calls.last.$2['assigneeCreatorId'], isNull);
    });

    testWidgets('le serveur refuse la suppression : pas de menu', (
      tester,
    ) async {
      final (server, backend) = creatorProject();
      backend
        ..tasksDeletable = false
        ..seedTask('Repérage', assignee: 'c1');
      await openAt(tester, server, '/creator/bookings/bk1/project');

      expect(text('Repérage'), findsOneWidget);
      expect(find.byTooltip('Repérage'), findsNothing);
    });

    testWidgets('sa propre tâche : le menu propose de la supprimer', (
      tester,
    ) async {
      final (server, backend) = creatorProject();
      backend.seedTask('Repérage', assignee: 'c1');
      await openAt(tester, server, '/creator/bookings/bk1/project');

      await tester.tap(find.byTooltip('Repérage'));
      await tester.pumpAndSettle();
      await tapLabel(tester, 'Supprimer');
      await tapLabel(tester, 'Supprimer');

      expect(backend.calls.last.$1, 'deleteTask');
    });

    testWidgets('changer l’état d’une tâche', (tester) async {
      final (server, backend) = creatorProject();
      backend.seedTask('Repérage', assignee: 'c1');
      await openAt(tester, server, '/creator/bookings/bk1/project');

      await tester.tap(find.byTooltip('État de la tâche'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Terminée').last);
      await tester.pumpAndSettle();

      expect(backend.calls.last.$1, 'taskStatus');
      expect(backend.calls.last.$2['status'], 'DONE');
      expect(text('Terminée'), findsOneWidget);
    });

    testWidgets('commenter le fil d’un jalon', (tester) async {
      final (server, backend) = creatorProject();
      backend.seedMilestone('Premier jet');
      final h = await openAt(tester, server, '/creator/bookings/bk1/project');
      await tapLabel(tester, 'Premier jet');

      expect(text("Aucun message pour l'instant."), findsOneWidget);
      await h.type('Votre commentaire', 'Une question sur la musique');
      await tester.pump();
      await tapLabel(tester, 'Envoyer');

      expect(backend.calls.last.$1, 'comment');
      expect(text('Une question sur la musique'), findsWidgets);
    });
  });

  group('tableau de projet — vue en colonnes', () {
    testWidgets('trois colonnes avec leur nombre de tâches', (tester) async {
      final (server, backend) = brandProject();
      backend
        ..seedTask('Repérage')
        ..seedTask('Montage', status: 'DOING')
        ..seedTask('Étalonnage', status: 'DONE')
        ..seedTask('Sous-titres', status: 'DONE');
      await openAt(tester, server, '/brand/bookings/bk1/project');

      await tapLabel(tester, 'Tableau');

      expect(text('À faire · 1'), findsOneWidget);
      expect(text('En cours · 1'), findsOneWidget);
      expect(text('Terminée · 2'), findsOneWidget);
      await tapLabel(tester, 'Liste');
      expect(text('À faire · 1'), findsNothing);
    });

    testWidgets('glisser une carte change son état (le serveur tranche)', (
      tester,
    ) async {
      final (server, backend) = brandProject();
      backend.seedTask('Repérage');
      await openAt(tester, server, '/brand/bookings/bk1/project');
      await tapLabel(tester, 'Tableau');

      final from = tester.getCenter(find.text('Repérage'));
      final to = tester.getCenter(find.text('En cours · 0'));
      final gesture = await tester.startGesture(from);
      await tester.pump(const Duration(milliseconds: 700));
      await gesture.moveTo(to);
      await tester.pump();
      await gesture.up();
      await tester.pumpAndSettle();

      expect(backend.calls.last.$1, 'taskStatus');
      expect(backend.calls.last.$2['status'], 'DOING');
      expect(text('En cours · 1'), findsOneWidget);
      expect(text('À faire · 0'), findsOneWidget);
    });

    testWidgets('réservation close : on ne glisse plus', (tester) async {
      final (server, backend) = brandProject(open: false);
      backend.seedTask('Repérage');
      await openAt(tester, server, '/brand/bookings/bk1/project');
      await tapLabel(tester, 'Tableau');

      final from = tester.getCenter(find.text('Repérage'));
      final to = tester.getCenter(find.text('En cours · 0'));
      final gesture = await tester.startGesture(from);
      await tester.pump(const Duration(milliseconds: 700));
      await gesture.moveTo(to);
      await tester.pump();
      await gesture.up();
      await tester.pumpAndSettle();

      expect(backend.calls.where((c) => c.$1 == 'taskStatus'), isEmpty);
    });

    testWidgets('texte à 200 % et arabe : pas de débordement', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final (server, backend) = brandProject();
      backend
        ..seedTask('Repérage avec un titre vraiment très long pour la colonne')
        ..seedTask('Montage', status: 'DOING');
      await openAt(tester, server, '/brand/bookings/bk1/project');
      await tapLabel(tester, 'Tableau');
      expect(tester.takeException(), isNull);
    });
  });

  group('tableau de projet — accessibilité', () {
    void seed(FakeProjectBackend b) {
      b
        ..seedMilestone(
          'Premier jet avec un titre assez long pour tester',
          status: 'SUBMITTED',
          due: '2027-01-15T00:00:00',
        )
        ..seedMilestone('Livraison finale', status: 'APPROVED')
        ..seedTask(
          'Montage de la séquence principale',
          milestoneId: 'm1',
          assignee: 'c1',
        );
    }

    testWidgets('texte à 200 % (tableau puis jalon)', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final (server, backend) = brandProject();
      seed(backend);
      await openAt(tester, server, '/brand/bookings/bk1/project');
      expect(tester.takeException(), isNull);
      await openAt(tester, server, '/brand/bookings/bk1/project/m1');
      expect(tester.takeException(), isNull);
    });

    testWidgets('arabe à 150 %', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final prefs = MemoryPreferencesStore()..data['yougc.language'] = 'ar';
      final (server, backend) = creatorProject();
      seed(backend);
      await openAt(
        tester,
        server,
        '/creator/bookings/bk1/project',
        overrides: [preferencesStoreProvider.overrideWithValue(prefs)],
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('cibles tactiles et libellés', (tester) async {
      final semantics = tester.ensureSemantics();
      final (server, backend) = brandProject();
      seed(backend);
      await openAt(tester, server, '/brand/bookings/bk1/project');
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      semantics.dispose();
    });
  });
}
