import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/api_failure.dart';

import 'helpers/f3_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/pump_yougc.dart';

/// Texte contenant [amount], insensible à l'espace insécable des milliers.
Finder _money(String amount) => find.byWidgetPredicate(
  (w) =>
      w is Text &&
      (w.data ?? '').replaceAll(RegExp('[  ]'), ' ').contains(amount),
);

final _uuidV4 = RegExp(
  r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
);

FakeBriefBackend _matched({String mode = 'SUGGEST', String type = 't1'}) =>
    FakeBriefBackend()..seedBrief({
      'productionTypeId': type,
      'objective': 'Lancer la collection',
      'location': 'Paris',
      'bookingMode': mode,
      'budgetAmount': 5000,
      'budgetTier': 'STANDARD',
      'status': 'MATCHED',
    });

Future<YouGcHarness> _proposals(
  WidgetTester tester,
  FakeBriefBackend backend,
) async {
  final h = await pumpYouGc(
    tester,
    server: backend.server,
    tokens: storedTokens,
  );
  h.go('/brand/brief/b1/teams');
  await h.settle();
  return h;
}

void main() {
  group('trois propositions comparables', () {
    testWidgets('mêmes rangées dans le même ordre, prix du serveur', (
      tester,
    ) async {
      final h = await _proposals(tester, _matched());

      expect(find.text('Propositions'), findsOneWidget);
      expect(_money('5 000,00'), findsOneWidget); // budget du brief
      for (final label in ['Palier', 'Prix total', 'Équipe']) {
        expect(find.text(label), findsNWidgets(3), reason: label);
      }
      expect(find.text('Choisir cette équipe'), findsNWidgets(3));
      expect(_money('1 500,00'), findsWidgets); // total + tarif du membre
      expect(_money('2 400,00'), findsWidgets); // total + tarif du membre
      expect(_money('4 200,00'), findsWidgets); // total + tarif du membre
      expect(find.text('Photographe · Créateur 0'), findsNWidgets(3));
      // Les trois paliers, du moins cher au plus cher (ordre du serveur).
      final tops = [
        for (final t in ['Économique', 'Standard', 'Premium'])
          tester.getTopLeft(find.text(t).first).dy,
      ];
      expect(tops, orderedEquals([...tops]..sort()));
      expect(
        h.server.to('GET /api/v1/briefs/b1/suggested-teams'),
        hasLength(1),
      );
    });

    testWidgets('large écran : les cartes côte à côte, alignées', (
      tester,
    ) async {
      final h = await pumpYouGc(
        tester,
        server: _matched().server,
        tokens: storedTokens,
      );
      tester.view.physicalSize = const Size(1500, 2000);
      h.go('/brand/brief/b1/teams');
      await h.settle();

      final prices = [
        for (final p in ['1 500,00', '2 400,00', '4 200,00'])
          tester.getTopLeft(_money(p).first),
      ];
      expect(prices[0].dx, lessThan(prices[1].dx));
      expect(prices[1].dx, lessThan(prices[2].dx));
      expect(prices[0].dy, prices[1].dy, reason: 'même rangée, même hauteur');
      expect(prices[1].dy, prices[2].dy);
    });

    testWidgets(
      'aucune équipe dans le budget : explication et nouvelle production',
      (tester) async {
        final backend = _matched()..teams = [];
        final h = await _proposals(tester, backend);

        expect(
          find.text('Aucune équipe ne tient dans votre budget et vos dates'),
          findsOneWidget,
        );
        expect(find.text('Choisir cette équipe'), findsNothing);
        await h.tapText('Nouvelle production');
        expect(find.text('Quel type de production ?'), findsOneWidget);
      },
    );

    testWidgets("sur mesure : en préparation, puis l'équipe de l'admin", (
      tester,
    ) async {
      final backend = _matched(mode: 'CURATED')..teams = [];
      final h = await _proposals(tester, backend);
      expect(
        find.text('Votre proposition sur mesure est en préparation'),
        findsOneWidget,
      );

      backend.teams = [
        {
          ...teamJson(
            't5',
            'PREMIUM',
            6200,
            generatedBy: 'ADMIN',
            name: 'Sélection printemps',
          ),
          'moodboardUrl': 'https://cdn.test/mood.jpg',
          'description': 'Une équipe pensée pour votre collection.',
        },
      ];
      await h.tapText('Actualiser');

      expect(find.text('Sélection printemps'), findsOneWidget);
      expect(
        find.text('Une équipe pensée pour votre collection.'),
        findsOneWidget,
      );
      expect(
        find.byKey(const ValueKey('img:https://cdn.test/mood.jpg')),
        findsOneWidget,
      );
      expect(_money('6 200,00'), findsWidgets);
    });

    testWidgets('équipe déjà choisie : badges, plus de bouton', (tester) async {
      final backend = _matched()
        ..seedBrief({
          'productionTypeId': 't1',
          'bookingMode': 'SUGGEST',
          'budgetAmount': 5000,
          'status': 'BOOKED',
        })
        ..teams = [
          teamJson('t1', 'BUDGET_FRIENDLY', 1500, status: 'REJECTED'),
          teamJson('t2', 'STANDARD', 2400, status: 'ACCEPTED'),
          teamJson('t3', 'PREMIUM', 4200, status: 'REJECTED'),
        ];
      await _proposals(tester, backend);

      expect(find.text('Choisie'), findsOneWidget);
      expect(find.text('Non retenue'), findsNWidgets(2));
      expect(find.text('Choisir cette équipe'), findsNothing);
      expect(
        find.text('Une proposition a été choisie : la réservation est créée.'),
        findsOneWidget,
      );
    });

    testWidgets("mode BUILD : redirige vers la composition d'équipe", (
      tester,
    ) async {
      final backend = _matched(mode: 'BUILD')..teams = [];
      await _proposals(tester, backend);

      expect(find.text('Construire mon équipe'), findsOneWidget);
    });

    testWidgets("brouillon : redirige vers l'assistant", (tester) async {
      final backend = FakeBriefBackend()
        ..seedBrief({'productionTypeId': 't1', 'objective': 'x'});
      await _proposals(tester, backend);

      expect(find.text('Question 2 sur 5'), findsOneWidget);
    });
  });

  group('choisir une équipe → réservation', () {
    testWidgets('confirmation explicite, puis booking avec Idempotency-Key', (
      tester,
    ) async {
      final backend = _matched();
      final h = await _proposals(tester, backend);

      await tester.tap(find.text('Choisir cette équipe').first);
      await tester.pumpAndSettle();
      expect(find.text('Confirmer ce choix ?'), findsOneWidget);
      expect(
        find.text('Prix total : 1 500,00 €'.replaceAll(' ', ' ')),
        findsNothing,
      );
      expect(_money('Prix total : 1 500,00'), findsOneWidget);
      expect(
        find.textContaining("Aucun paiement n'est demandé maintenant"),
        findsOneWidget,
      );

      // Annuler : rien ne part.
      await h.tapText('Annuler');
      expect(backend.selects, isEmpty);
      expect(backend.bookingKeys, isEmpty);

      await tester.tap(find.text('Choisir cette équipe').first);
      await tester.pumpAndSettle();
      await h.tapText('Confirmer');

      expect(backend.selects, ['t1']);
      expect(backend.bookingBodies.single, {'briefId': 'b1', 'teamId': 't1'});
      expect(backend.bookingKeys.single, matches(_uuidV4));
      expect(
        find.text('En attente de la réponse des créateurs invités.'),
        findsOneWidget,
      );
      expect(find.text('En attente des créatifs'), findsOneWidget);
      expect(_money('2 400,00'), findsWidgets);
      expect(find.text('Invité'), findsOneWidget);
      expect(find.textContaining('Réponse avant le'), findsOneWidget);
    });

    testWidgets('coupure réseau : le même essai réutilise la MÊME clé', (
      tester,
    ) async {
      final backend = _matched();
      final h = await _proposals(tester, backend);
      backend.bookingBehavior.add(
        (_) => throw const ApiFailure.network().asDio(),
      );

      await tester.tap(find.text('Choisir cette équipe').first);
      await tester.pumpAndSettle();
      await h.tapText('Confirmer');
      expect(find.textContaining('Pas de connexion'), findsOneWidget);
      expect(
        find.text('En attente de la réponse des créateurs invités.'),
        findsNothing,
      );

      // La sélection est déjà faite côté serveur : 409 attendu, sans conséquence.
      backend.selectResponse = problem(409, 'PROPOSAL_ALREADY_SELECTED');
      await tester.tap(find.text('Choisir cette équipe').first);
      await tester.pumpAndSettle();
      await h.tapText('Confirmer');

      expect(backend.bookingKeys, hasLength(2));
      expect(
        backend.bookingKeys[1],
        backend.bookingKeys[0],
        reason: 'même intention, même clé',
      );
      expect(backend.bookings, 1, reason: 'un seul booking créé');
      expect(
        find.text('En attente de la réponse des créateurs invités.'),
        findsOneWidget,
      );
    });

    testWidgets('créateur sans compte de paiement : message clair', (
      tester,
    ) async {
      final backend = _matched();
      final h = await _proposals(tester, backend);
      backend.bookingBehavior.add((_) => problem(422, 'CREATOR_NOT_PAYABLE'));

      await tester.tap(find.text('Choisir cette équipe').first);
      await tester.pumpAndSettle();
      await h.tapText('Confirmer');

      expect(
        find.textContaining(
          "n'a pas terminé la configuration de ses paiements",
        ),
        findsOneWidget,
      );
      expect(
        find.text('En attente de la réponse des créateurs invités.'),
        findsNothing,
      );
    });

    testWidgets('double confirmation : une seule réservation', (tester) async {
      final backend = _matched();
      final h = await _proposals(tester, backend);
      backend.bookingBehavior.add((_) async {
        await Future<void>.delayed(const Duration(seconds: 1));
        backend.bookings++;
        return jsonResponse(201, backend.bookingJson());
      });

      await tester.tap(find.text('Choisir cette équipe').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Confirmer'));
      await tester.pump();
      // Pendant l'appel, les boutons « Choisir » sont désactivés.
      for (final b in tester.widgetList<FilledButton>(
        find.widgetWithText(FilledButton, 'Choisir cette équipe'),
      )) {
        expect(b.onPressed, isNull);
      }
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();

      expect(backend.bookingKeys, hasLength(1));
      expect(backend.bookings, 1);
      expect(h.server.to('POST /api/v1/bookings'), hasLength(1));
    });

    testWidgets('choisir une autre équipe : clé différente', (tester) async {
      final backend = _matched();
      final h = await _proposals(tester, backend);
      backend.bookingBehavior.add(
        (_) => throw const ApiFailure.network().asDio(),
      );

      await tester.tap(find.text('Choisir cette équipe').first);
      await tester.pumpAndSettle();
      await h.tapText('Confirmer'); // échoue (équipe t1)

      await tester.tap(find.text('Choisir cette équipe').last); // équipe t3
      await tester.pumpAndSettle();
      await h.tapText('Confirmer');

      expect(backend.bookingBodies.map((b) => b['teamId']), ['t1', 't3']);
      expect(backend.bookingKeys[0], isNot(backend.bookingKeys[1]));
    });
  });

  group('campagne', () {
    testWidgets('propositions S/M/L avec livrables, puis booking', (
      tester,
    ) async {
      final backend = _matched(type: 't2');
      final h = await _proposals(tester, backend);

      expect(find.text('Campagne M — Standard'), findsOneWidget);
      expect(find.text('6 photos et 3 vidéos courtes'), findsOneWidget);
      expect(find.text('Livrables'), findsNWidgets(2));
      expect(_money('5 200,00'), findsOneWidget);
      expect(
        h.server.to('GET /api/v1/briefs/b1/suggested-teams'),
        isEmpty,
        reason: "une campagne n'a pas d'équipes nommées",
      );

      await tester.tap(find.text('Choisir cette proposition').first);
      await tester.pumpAndSettle();
      await h.tapText('Confirmer');

      expect(backend.selects, ['p1']);
      expect(backend.bookingBodies.single, {
        'briefId': 'b1',
        'campaignProposalId': 'p1',
      });
      expect(
        find.text('En attente de la réponse des créateurs invités.'),
        findsOneWidget,
      );
    });
  });

  group("composition d'équipe (BUILD)", () {
    Future<YouGcHarness> build(
      WidgetTester tester,
      FakeBriefBackend backend, {
      Size size = const Size(1500, 2200),
    }) async {
      final h = await pumpYouGc(
        tester,
        server: backend.server,
        tokens: storedTokens,
      );
      tester.view.physicalSize = size;
      h.go('/brand/brief/b1/build');
      await h.settle();
      return h;
    }

    FakeBriefBackend backend({num budget = 5000}) => _matched(mode: 'BUILD')
      ..teams = []
      ..basketBudget = budget;

    testWidgets('ajouter un créateur : total et reste venus du serveur', (
      tester,
    ) async {
      final b = backend();
      final h = await build(tester, b);
      expect(
        find.text('Ajoutez des créateurs depuis la liste.'),
        findsOneWidget,
      );

      await h.tapText('Ajouter Créateur 0');

      expect(b.basketCalls.single, [
        {'creatorId': 'c0', 'role': 'PHOTOGRAPHER'},
      ]);
      expect(_money('100,00'), findsWidgets); // total
      expect(_money('4 900,00'), findsOneWidget); // reste du budget
      expect(find.text('Dans le budget'), findsOneWidget);
      expect(find.text("Dans l'équipe · Photographe"), findsOneWidget);
    });

    testWidgets('plusieurs créateurs : chaque changement met le total à jour', (
      tester,
    ) async {
      final b = backend();
      final h = await build(tester, b);

      await h.tapText('Ajouter Créateur 0');
      await h.tapText('Ajouter Créateur 1');
      await h.tapText('Ajouter Créateur 2');

      expect(b.basketCalls.last.map((m) => m['creatorId']), ['c0', 'c1', 'c2']);
      expect(_money('600,50'), findsWidgets);
      expect(_money('4 399,50'), findsOneWidget);
    });

    testWidgets("retirer : total recalculé ; panier vide : plus d'envoi", (
      tester,
    ) async {
      final b = backend();
      final h = await build(tester, b);
      await h.tapText('Ajouter Créateur 0');
      await h.tapText('Ajouter Créateur 1');

      await tester.tap(find.byTooltip('Retirer Créateur 0').first);
      await tester.pumpAndSettle();
      expect(b.basketCalls.last.map((m) => m['creatorId']), ['c1']);
      expect(_money('200,50'), findsWidgets);

      final calls = b.basketCalls.length;
      await tester.tap(find.byTooltip('Retirer Créateur 1').first);
      await tester.pumpAndSettle();

      expect(
        b.basketCalls.length,
        calls,
        reason: "un panier vide ne s'enregistre pas",
      );
      expect(
        find.text('Ajoutez des créateurs depuis la liste.'),
        findsOneWidget,
      );
      expect(
        tester
            .widget<FilledButton>(
              find.widgetWithText(FilledButton, 'Valider mon équipe'),
            )
            .onPressed,
        isNull,
      );
    });

    testWidgets('budget dépassé : alerte et validation impossible', (
      tester,
    ) async {
      final b = backend(budget: 250);
      final h = await build(tester, b);

      await h.tapText('Ajouter Créateur 2'); // 300 > 250

      expect(find.text('Budget dépassé'), findsOneWidget);
      expect(
        tester
            .widget<FilledButton>(
              find.widgetWithText(FilledButton, 'Valider mon équipe'),
            )
            .onPressed,
        isNull,
      );
    });

    testWidgets('équipe refusée par le serveur : motif et retour en arrière', (
      tester,
    ) async {
      final b = backend()
        ..basketFailure = problem(
          422,
          'TEAM_INVALID',
          errors: [
            {'field': 'members[0]', 'code': 'ROLE_NOT_OFFERED', 'message': 'x'},
          ],
        );
      final h = await build(tester, b);

      await h.tapText('Ajouter Créateur 0');

      expect(find.text('Ce créateur ne propose pas ce rôle.'), findsOneWidget);
      expect(
        find.text('Ajoutez des créateurs depuis la liste.'),
        findsOneWidget,
        reason: 'le panier revient au dernier état accepté',
      );
    });

    testWidgets('créateur à plusieurs métiers : choix du rôle', (tester) async {
      final b = backend();
      b.server.on(
        'GET /api/v1/creators',
        (_) => jsonResponse(200, {
          'content': [
            {
              'id': 'c0',
              'displayName': 'Créateur 0',
              'primaryRole': 'PHOTOGRAPHER',
              'secondaryRoles': ['VIDEOGRAPHER'],
              'available': true,
              'ratingCount': 0,
              'currency': 'EUR',
            },
          ],
          'page': 0,
          'size': 20,
          'totalElements': 1,
          'totalPages': 1,
        }),
      );
      final h = await build(tester, b);

      await h.tapText('Ajouter Créateur 0');
      expect(find.text('Pour quel rôle ?'), findsOneWidget);
      await h.tapText('Vidéaste');

      expect(b.basketCalls.single, [
        {'creatorId': 'c0', 'role': 'VIDEOGRAPHER'},
      ]);
    });

    testWidgets('reprend le panier déjà enregistré', (tester) async {
      final b = backend()
        ..teams = [teamJson('t9', 'STANDARD', 100, name: 'Your team (BUILD)')];
      await build(tester, b);

      expect(find.text('Créateur 0'), findsWidgets);
      expect(
        b.basketCalls,
        hasLength(1),
        reason: 'relu côté serveur pour le total',
      );
      expect(_money('4 900,00'), findsOneWidget);
    });

    testWidgets('valider : confirmation, sélection, booking', (tester) async {
      final b = backend();
      final h = await build(tester, b);
      await h.tapText('Ajouter Créateur 0');

      await h.tapText('Valider mon équipe');
      expect(find.text('Confirmer ce choix ?'), findsOneWidget);
      await h.tapText('Confirmer');

      expect(b.selects, ['t9']);
      expect(b.bookingBodies.single, {'briefId': 'b1', 'teamId': 't9'});
      expect(b.bookingKeys.single, matches(_uuidV4));
      expect(
        find.text('En attente de la réponse des créateurs invités.'),
        findsOneWidget,
      );
    });

    testWidgets('mobile : barre de résumé et panier en feuille', (
      tester,
    ) async {
      final b = backend();
      final h = await build(tester, b, size: const Size(700, 2000));
      expect(find.text('Équipe (0) · —'), findsOneWidget);

      await h.tapText('Ajouter Créateur 0');
      expect(find.textContaining('Équipe (1)'), findsOneWidget);

      await h.tapText("Voir l'équipe");
      expect(find.text('Mon équipe'), findsOneWidget);
      expect(find.text('Dans le budget'), findsOneWidget);
      expect(find.text('Valider mon équipe'), findsOneWidget);
    });

    testWidgets('brief déjà réservé : plus de panier', (tester) async {
      final b = backend()..brief['status'] = 'BOOKED';
      await build(tester, b);

      expect(
        find.text('Une proposition a été choisie : la réservation est créée.'),
        findsOneWidget,
      );
    });
  });
}
