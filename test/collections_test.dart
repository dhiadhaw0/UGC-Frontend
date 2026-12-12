import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/preferences/app_preferences.dart';

import 'helpers/collections_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/ui_helpers.dart';

void main() {
  group('Mes créateurs — onglets', () {
    testWidgets('« Pour vous » affiche les recommandations du serveur', (
      tester,
    ) async {
      final (server, _) = brandCollections();
      await openAt(tester, server, '/brand/collections');

      expect(text('Créateur 2'), findsOneWidget);
      expect(text('Créateur 3'), findsOneWidget);
    });

    testWidgets('recommandations en erreur : « Réessayer » relit', (
      tester,
    ) async {
      final (server, backend) = brandCollections();
      backend.recommendedFailure = problem(500, 'INTERNAL');
      await openAt(tester, server, '/brand/collections');
      expect(text('Créateur 2'), findsNothing);

      backend.recommendedFailure = null;
      await tapLabel(tester, 'Réessayer');

      expect(text('Créateur 2'), findsOneWidget);
    });

    testWidgets('favoris : liste, puis retrait relu depuis le serveur', (
      tester,
    ) async {
      final (server, backend) = brandCollections();
      backend.favorites.add('c3');
      await openAt(tester, server, '/brand/collections');

      await tapLabel(tester, 'Favoris');
      expect(text('Créateur 3'), findsOneWidget);

      await tapLabel(tester, 'Retirer des favoris');

      expect(backend.favorites, isEmpty);
      expect(
        text("Aucun favori. Touchez le cœur sur un profil pour l'ajouter."),
        findsOneWidget,
      );
    });

    testWidgets('récents : vide puis liste', (tester) async {
      final (server, backend) = brandCollections();
      await openAt(tester, server, '/brand/collections');
      await tapLabel(tester, 'Récents');
      expect(
        text("Vous n'avez consulté aucun profil récemment."),
        findsOneWidget,
      );

      backend.viewed.add('c2');
      final (server2, backend2) = brandCollections();
      backend2.viewed.add('c2');
      await openAt(tester, server2, '/brand/collections');
      await tapLabel(tester, 'Récents');
      expect(text('Créateur 2'), findsOneWidget);
    });
  });

  group('Mes créateurs — listes', () {
    testWidgets('créer une liste, puis la voir avec 0 créateur', (
      tester,
    ) async {
      final (server, backend) = brandCollections();
      final h = await openAt(tester, server, '/brand/collections');
      await tapLabel(tester, 'Listes');

      await tapLabel(tester, 'Nouvelle liste', first: true);
      await h.type('Nom de la liste', 'Shooting été');
      await tester.pump();
      await tapLabel(tester, 'Créer');

      expect(backend.lists.single.name, 'Shooting été');
      expect(text('Shooting été'), findsOneWidget);
      expect(text('Aucun créateur'), findsOneWidget);
    });

    testWidgets('nom déjà pris : message du serveur', (tester) async {
      final (server, backend) = brandCollections();
      backend
        ..seedList('Shooting été')
        ..listFailure = problem(409, 'LIST_NAME_TAKEN');
      final h = await openAt(tester, server, '/brand/collections');
      await tapLabel(tester, 'Listes');

      await tapLabel(tester, 'Nouvelle liste', first: true);
      await h.type('Nom de la liste', 'Shooting été');
      await tester.pump();
      await tapLabel(tester, 'Créer');

      expect(text('Vous avez déjà une liste de ce nom.'), findsOneWidget);
    });

    testWidgets('ouvrir une liste et en retirer un créateur', (tester) async {
      final (server, backend) = brandCollections();
      backend.seedList('Shooting été', members: ['c2']);
      await openAt(tester, server, '/brand/collections');
      await tapLabel(tester, 'Listes');
      await tapLabel(tester, 'Shooting été');

      expect(text('Créateur 2'), findsOneWidget);
      await tapLabel(tester, 'Retirer de la liste');

      expect(backend.lists.single.members, isEmpty);
      expect(text('Cette liste est vide.'), findsOneWidget);
    });

    testWidgets('renommer une liste : le nom actuel est prérempli', (
      tester,
    ) async {
      final (server, backend) = brandCollections();
      backend.seedList('Shooting été');
      await openAt(tester, server, '/brand/collections');
      await tapLabel(tester, 'Listes');

      await tester.tap(find.byTooltip('Shooting été'));
      await tester.pumpAndSettle();
      await tapLabel(tester, 'Renommer');

      final field = tester.widget<TextField>(find.byType(TextField).last);
      expect(field.controller!.text, 'Shooting été');

      await tester.enterText(find.byType(TextField).last, 'Été 2027');
      await tester.pump();
      await tapLabel(tester, 'Enregistrer');

      expect(backend.lists.single.name, 'Été 2027');
      expect(text('Été 2027'), findsOneWidget);
    });

    testWidgets('supprimer une liste demande confirmation', (tester) async {
      final (server, backend) = brandCollections();
      backend.seedList('Shooting été');
      await openAt(tester, server, '/brand/collections');
      await tapLabel(tester, 'Listes');

      await tester.tap(find.byTooltip('Shooting été'));
      await tester.pumpAndSettle();
      await tapLabel(tester, 'Supprimer');
      expect(text('Supprimer cette liste ?'), findsOneWidget);
      await tapLabel(tester, 'Supprimer');

      expect(backend.lists, isEmpty);
    });
  });

  group('profil d’un créateur — découverte', () {
    testWidgets('la consultation est notée et le cœur ajoute un favori', (
      tester,
    ) async {
      final (server, backend) = brandCollections();
      await openAt(tester, server, '/creators/c1');

      expect(backend.viewRecords, ['c1']);

      await tester.tap(find.byTooltip('Ajouter aux favoris'));
      await tester.pumpAndSettle();

      expect(backend.favorites, {'c1'});
      expect(find.byTooltip('Retirer des favoris'), findsOneWidget);
      expect(text('Ajouté aux favoris.'), findsOneWidget);
    });

    testWidgets('limite de favoris : message localisé, cœur inchangé', (
      tester,
    ) async {
      final (server, backend) = brandCollections();
      backend.favoriteFailure = problem(422, 'FAVORITE_LIMIT_REACHED');
      await openAt(tester, server, '/creators/c1');

      await tester.tap(find.byTooltip('Ajouter aux favoris'));
      await tester.pumpAndSettle();

      expect(
        text('Vous avez atteint le maximum de 500 favoris.'),
        findsOneWidget,
      );
      expect(find.byTooltip('Ajouter aux favoris'), findsOneWidget);
    });

    testWidgets('ajouter le créateur à une liste existante', (tester) async {
      final (server, backend) = brandCollections();
      backend.seedList('Shooting été');
      await openAt(tester, server, '/creators/c1');

      await tapLabel(tester, 'Ajouter à une liste');
      await tapLabel(tester, 'Shooting été');

      expect(backend.added, [('l1', 'c1')]);
      expect(text('Ajouté à « Shooting été ».'), findsOneWidget);
    });

    testWidgets('cœur indisponible si les favoris ne se chargent pas', (
      tester,
    ) async {
      final (server, backend) = brandCollections();
      backend.idsFailure = problem(500, 'INTERNAL');
      await openAt(tester, server, '/creators/c1');

      final button = tester.widget<IconButton>(
        find.widgetWithIcon(IconButton, Icons.favorite_border),
      );
      expect(button.onPressed, isNull);
    });
  });

  group('recherche — cœur sur les cartes', () {
    testWidgets('le cœur d\u2019une carte ajoute ce créateur aux favoris', (
      tester,
    ) async {
      final (server, backend) = brandCollections();
      await openAt(tester, server, '/brand/creators');

      // cartes : Créateur 0, 1, 2 — on touche le cœur de la deuxième
      expect(find.byTooltip('Ajouter aux favoris'), findsNWidgets(3));
      await tester.tap(find.byTooltip('Ajouter aux favoris').at(1));
      await tester.pumpAndSettle();

      expect(backend.favorites, {'c1'});
      expect(find.byTooltip('Retirer des favoris'), findsOneWidget);
    });
  });

  group('recherche avancée — filtres', () {
    testWidgets(
      'compétence, langue, secteur, badge, délai et note sont transmis',
      (tester) async {
        final (server, _) = brandCollections();
        final h = await openAt(tester, server, '/brand/creators');

        await tester.tap(find.byTooltip('Filtres'));
        await tester.pumpAndSettle();
        await h.type('Compétence ou mot-clé', 'photoshop');
        await h.type('Délai habituel maximal (jours)', '7');
        await tester.ensureVisible(find.text('Langue parlée'));
        await tester.tap(find.text('Langue parlée'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Arabe').last);
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.text('Badge de confiance'));
        await tester.tap(find.text('Badge de confiance'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Top créateur').last);
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.text('Note minimale'));
        await tester.tap(find.text('Note minimale'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('4 et plus').last);
        await tester.pumpAndSettle();
        await h.tapText('Appliquer');

        final q = server.to('GET /api/v1/creators').last.queryParameters;
        expect(q['skill'], 'photoshop');
        expect(q['language'], 'ar');
        expect(q['maxTurnaroundDays'], 7);
        expect(q['minRating'], 4);
        expect(q['badge'].toString(), contains('TOP_CREATOR'));
        expect(find.byTooltip('Filtres (5)'), findsOneWidget);
      },
    );
  });

  group('Mes créateurs — accessibilité', () {
    testWidgets('texte à 200 %', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final (server, backend) = brandCollections();
      backend.seedList('Shooting été', members: ['c2']);
      await openAt(tester, server, '/brand/collections');
      await tapLabel(tester, 'Listes');
      expect(tester.takeException(), isNull);
    });

    testWidgets('arabe à 150 %', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final prefs = MemoryPreferencesStore()..data['yougc.language'] = 'ar';
      final (server, _) = brandCollections();
      await openAt(
        tester,
        server,
        '/brand/collections',
        overrides: [preferencesStoreProvider.overrideWithValue(prefs)],
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('cibles tactiles et libellés', (tester) async {
      final semantics = tester.ensureSemantics();
      final (server, backend) = brandCollections();
      backend.seedList('Shooting été', members: ['c2']);
      await openAt(tester, server, '/creators/c1');
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      semantics.dispose();
    });
  });
}
