import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/api/date_query_interceptor.dart';
import 'package:yougc/core/errors/api_failure.dart';

import 'helpers/f3_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/pump_yougc.dart';

Future<YouGcHarness> _open(WidgetTester tester, FakeBriefBackend backend) =>
    pumpYouGc(tester, server: backend.server, tokens: storedTokens);

/// Depuis l'accueil vide : « Nouvelle production » puis le type [name].
Future<void> _startWith(YouGcHarness h, String name) async {
  await h.tapText('Nouvelle production');
  await h.tapText(name);
}

List<Map<String, dynamic>> _puts(YouGcHarness h) => [
  for (final r in h.server.to('PUT /api/v1/briefs/b1')) h.server.bodyOf(r),
];

/// Texte contenant [amount] (« 5 000,00 »), insensible à l'espace insécable
/// que `intl` insère entre les milliers.
Finder _money(String amount) => find.byWidgetPredicate(
  (w) =>
      w is Text &&
      (w.data ?? '').replaceAll(RegExp('[  ]'), ' ').contains(amount),
);

String _in(int days) => formatIsoDate(DateTime.now().add(Duration(days: days)));

void main() {
  group('parcours complet', () {
    testWidgets('cinq questions : brouillon enregistré à chaque écran', (
      tester,
    ) async {
      final backend = FakeBriefBackend();
      final h = await _open(tester, backend);

      await _startWith(h, 'Shooting mode');

      // Création du brouillon avec le type seul.
      expect(h.server.bodyOf(h.server.to('POST /api/v1/briefs').single), {
        'productionTypeId': 't1',
      });

      // 1 · objectif : réponse suggérée par défaut.
      expect(find.text('Question 1 sur 5'), findsOneWidget);
      expect(find.text("Quel est l'objectif ?"), findsOneWidget);
      expect(find.text('Lancer un nouveau produit'), findsWidgets);
      await h.tapText('Continuer');

      // 2 · style.
      expect(find.text('Question 2 sur 5'), findsOneWidget);
      await h.tapText('Continuer');

      // 3 · lieu : localisation du profil de la marque.
      expect(find.text('Question 3 sur 5'), findsOneWidget);
      expect(find.text('Paris'), findsOneWidget);
      await h.tapText('Continuer');

      // 4 · dates : dans deux semaines, pour une semaine.
      expect(find.text('Question 4 sur 5'), findsOneWidget);
      expect(find.textContaining('Du '), findsOneWidget);
      await h.tapText('Continuer');

      // 5 · budget : palier standard, budget par défaut du profil.
      expect(find.text('Question 5 sur 5'), findsOneWidget);
      expect(find.text('5000'), findsOneWidget);
      await h.tapText('Continuer');

      // Chaque écran n'a envoyé QUE ses champs (le serveur fusionne).
      final puts = _puts(h);
      expect(puts[0], {'objective': 'Lancer un nouveau produit'});
      expect(puts[1], {'style': 'Minimaliste et épuré'});
      expect(puts[2], {'location': 'Paris'});
      expect(puts[3].keys, unorderedEquals(['timelineStart', 'timelineEnd']));
      expect(puts[3]['timelineStart'], '${_in(14)}T00:00:00.000');
      expect(puts[3]['timelineEnd'], '${_in(20)}T00:00:00.000');
      expect(puts[4], {'budgetTier': 'STANDARD', 'budgetAmount': 5000});

      // Récapitulatif.
      expect(find.text('Récapitulatif'), findsOneWidget);
      expect(find.text('Shooting mode'), findsOneWidget);
      expect(find.text('Lancer un nouveau produit'), findsOneWidget);
      expect(find.text('Paris'), findsOneWidget);
      expect(_money('5 000,00'), findsOneWidget);
    });

    testWidgets('soumission : mode choisi, puis les propositions', (
      tester,
    ) async {
      final backend = FakeBriefBackend();
      final h = await _open(tester, backend);
      await _startWith(h, 'Shooting mode');
      for (var i = 0; i < 5; i++) {
        await h.tapText('Continuer');
      }

      expect(find.text('Équipes suggérées'), findsOneWidget); // mode par défaut
      await h.tapText('Voir les propositions');

      expect(_puts(h).last, {'bookingMode': 'SUGGEST'});
      expect(h.server.to('POST /api/v1/briefs/b1/submit'), hasLength(1));
      expect(backend.brief['status'], 'MATCHED');
      expect(find.text('Propositions'), findsOneWidget);
      expect(find.text('Choisir cette équipe'), findsNWidgets(3));
    });

    testWidgets('le mode « Construire mon équipe » mène à la composition', (
      tester,
    ) async {
      final backend = FakeBriefBackend();
      final h = await _open(tester, backend);
      await _startWith(h, 'Shooting mode');
      for (var i = 0; i < 5; i++) {
        await h.tapText('Continuer');
      }

      await h.tapText('Construire mon équipe'); // choisit le mode
      await h.tapText(
        'Construire mon équipe',
      ); // le bouton porte le même libellé

      expect(_puts(h).last, {'bookingMode': 'BUILD'});
      expect(find.text("Voir l'équipe"), findsOneWidget);
    });
  });

  group("navigation dans l'assistant", () {
    testWidgets('Retour conserve les réponses, sans appel réseau', (
      tester,
    ) async {
      final backend = FakeBriefBackend();
      final h = await _open(tester, backend);
      await _startWith(h, 'Shooting mode');
      await h.type('Objectif', "Promouvoir la collection d'été");
      await h.tapText('Continuer');
      final calls = h.server.requests.length;

      await h.tapText('Retour');

      expect(find.text('Question 1 sur 5'), findsOneWidget);
      expect(find.text("Promouvoir la collection d'été"), findsOneWidget);
      expect(h.server.requests.length, calls, reason: 'rien à renvoyer');
    });

    testWidgets('choisir une idée de réponse remplit la zone', (tester) async {
      final backend = FakeBriefBackend();
      final h = await _open(tester, backend);
      await _startWith(h, 'Shooting mode');

      await h.tapText('Gagner en notoriété');
      await h.tapText('Continuer');

      expect(_puts(h).single, {'objective': 'Gagner en notoriété'});
    });

    testWidgets('modifier depuis le récapitulatif y revient', (tester) async {
      final backend = FakeBriefBackend();
      final h = await _open(tester, backend);
      await _startWith(h, 'Shooting mode');
      for (var i = 0; i < 5; i++) {
        await h.tapText('Continuer');
      }

      await tester.tap(find.byTooltip('Modifier : Objectif'));
      await tester.pumpAndSettle();
      expect(find.text('Question 1 sur 5'), findsOneWidget);
      await h.type('Objectif', 'Nouvel objectif');
      await h.tapText('Continuer');

      expect(
        find.text('Récapitulatif'),
        findsOneWidget,
        reason: 'retour direct',
      );
      expect(find.text('Nouvel objectif'), findsOneWidget);
      expect(backend.brief['objective'], 'Nouvel objectif');
    });

    testWidgets('Retour pendant une modification ramène au récapitulatif', (
      tester,
    ) async {
      final backend = FakeBriefBackend();
      final h = await _open(tester, backend);
      await _startWith(h, 'Shooting mode');
      for (var i = 0; i < 5; i++) {
        await h.tapText('Continuer');
      }

      await tester.tap(find.byTooltip('Modifier : Style'));
      await tester.pumpAndSettle();
      await h.tapText('Retour');

      expect(find.text('Récapitulatif'), findsOneWidget);
    });

    testWidgets('quitter : brouillon conservé, message', (tester) async {
      final backend = FakeBriefBackend();
      final h = await _open(tester, backend);
      await _startWith(h, 'Shooting mode');
      await h.tapText('Continuer');

      await tester.tap(find.byTooltip('Quitter'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Brouillon enregistré'), findsOneWidget);
      expect(
        find.text('Brouillon'),
        findsOneWidget,
        reason: "statut sur l'accueil",
      );
      expect(find.text('Reprendre'), findsOneWidget);
    });
  });

  group("reprise d'un brouillon", () {
    testWidgets('recommence à la première question sans réponse', (
      tester,
    ) async {
      final backend = FakeBriefBackend()
        ..seedBrief({
          'productionTypeId': 't1',
          'objective': 'Lancer la collection',
          'style': 'Luxe et élégant',
        });
      final h = await _open(tester, backend);

      await h.tapText('Reprendre');

      expect(find.text('Question 3 sur 5'), findsOneWidget);
      expect(
        h.server.to('POST /api/v1/briefs'),
        isEmpty,
        reason: 'pas de nouveau brief',
      );
      expect(h.server.to('GET /api/v1/briefs/b1'), isNotEmpty);

      await h.tapText('Retour');
      expect(
        find.text('Luxe et élégant'),
        findsWidgets,
        reason: 'réponses conservées',
      );
      await h.tapText('Retour');
      expect(find.text('Lancer la collection'), findsOneWidget);
    });

    testWidgets('brouillon complet : directement le récapitulatif', (
      tester,
    ) async {
      final backend = FakeBriefBackend()
        ..seedBrief({
          'productionTypeId': 't1',
          'objective': 'Lancer la collection',
          'style': 'Luxe',
          'location': 'Lyon',
          'timelineStart': _in(20),
          'timelineEnd': _in(25),
          'budgetTier': 'PREMIUM',
          'budgetAmount': 8000,
        });
      final h = await _open(tester, backend);

      await h.tapText('Reprendre');

      expect(find.text('Récapitulatif'), findsOneWidget);
      expect(find.text('Lyon'), findsOneWidget);
      expect(find.text('Premium'), findsOneWidget);
    });

    testWidgets("un brief déjà soumis ne rouvre pas l'assistant", (
      tester,
    ) async {
      final backend = FakeBriefBackend()
        ..seedBrief({
          'productionTypeId': 't1',
          'bookingMode': 'SUGGEST',
          'status': 'MATCHED',
        });
      final h = await _open(tester, backend);

      h.go('/brand/brief/b1/edit');
      await h.settle();

      expect(find.text('Propositions'), findsOneWidget);
    });

    testWidgets('accueil : actions selon le statut', (tester) async {
      final backend = FakeBriefBackend()
        ..seedBrief({
          'productionTypeId': 't1',
          'objective': 'Lancer la collection',
          'bookingMode': 'SUGGEST',
          'budgetAmount': 2500,
          'status': 'MATCHED',
        });
      final h = await _open(tester, backend);

      expect(find.text('Mes productions'), findsOneWidget);
      expect(find.text('Shooting mode'), findsOneWidget);
      expect(find.text('Propositions prêtes'), findsOneWidget);
      expect(_money('2 500,00'), findsOneWidget);

      await h.tapText('Voir les propositions');
      expect(find.text('Propositions'), findsOneWidget);
    });
  });

  group('validation', () {
    testWidgets('réponse vide refusée avant tout envoi', (tester) async {
      final backend = FakeBriefBackend();
      final h = await _open(tester, backend);
      await _startWith(h, 'Shooting mode');

      await h.type('Objectif', '   ');
      await h.tapText('Continuer');

      expect(find.text('Ce champ est obligatoire.'), findsOneWidget);
      expect(_puts(h), isEmpty);
    });

    testWidgets('budget vide, nul ou mal formé refusé', (tester) async {
      final backend = FakeBriefBackend();
      final h = await _open(tester, backend);
      await _startWith(h, 'Shooting mode');
      for (var i = 0; i < 4; i++) {
        await h.tapText('Continuer');
      }

      await h.type('Budget total', '0');
      await h.tapText('Continuer');
      expect(find.text('Ce champ est obligatoire.'), findsOneWidget);

      await h.type('Budget total', '12,3456');
      await h.tapText('Continuer');
      expect(
        find.text('Nombre invalide (3 décimales maximum).'),
        findsOneWidget,
      );
      expect(_puts(h), hasLength(4), reason: 'rien envoyé pour le budget');
    });

    testWidgets('budget saisi avec une virgule', (tester) async {
      final backend = FakeBriefBackend();
      final h = await _open(tester, backend);
      await _startWith(h, 'Shooting mode');
      for (var i = 0; i < 4; i++) {
        await h.tapText('Continuer');
      }

      await h.type('Budget total', '2500,50');
      await h.tapText('Continuer');

      expect(_puts(h).last['budgetAmount'], 2500.5);
    });

    testWidgets('dates déjà passées dans un brouillon : continuer désactivé', (
      tester,
    ) async {
      final backend = FakeBriefBackend()
        ..seedBrief({
          'productionTypeId': 't1',
          'objective': 'a',
          'style': 'b',
          'location': 'c',
          'timelineStart': '2020-01-01',
          'timelineEnd': '2020-01-08',
        });
      final h = await _open(tester, backend);
      await h.tapText('Reprendre'); // dates déjà répondues → budget

      await h.tapText('Retour');
      expect(find.text('Quand ?'), findsOneWidget);
      expect(
        find.text('La date de début ne peut pas être dans le passé.'),
        findsOneWidget,
      );
      final next = find.widgetWithText(FilledButton, 'Continuer');
      expect(tester.widget<FilledButton>(next).onPressed, isNull);
    });
  });

  group('erreurs du serveur', () {
    testWidgets(
      "soumission refusée : liste des champs, retour sur l'écran en cause",
      (tester) async {
        final backend = FakeBriefBackend(minBudget: 6000);
        final h = await _open(tester, backend);
        await _startWith(h, 'Shooting mode');
        for (var i = 0; i < 5; i++) {
          await h.tapText('Continuer');
        }

        await h.tapText('Voir les propositions');

        // Budget par défaut (5000) sous le minimum serveur (6000).
        expect(find.text('À corriger avant de continuer'), findsOneWidget);
        expect(
          find.textContaining('Budget trop bas pour ce type de production'),
          findsOneWidget,
        );
        expect(
          find.textContaining('minimum 6000'),
          findsNothing,
          reason: 'jamais le texte brut',
        );

        await h.tapText('Corriger');
        expect(find.text('Quel budget ?'), findsOneWidget);
        await h.type('Budget total', '7000');
        await h.tapText('Continuer');

        expect(
          find.text('Récapitulatif'),
          findsOneWidget,
          reason: 'retour au récapitulatif',
        );
        await h.tapText('Voir les propositions');
        expect(find.text('Propositions'), findsOneWidget);
        expect(h.server.to('POST /api/v1/briefs/b1/submit'), hasLength(2));
      },
    );

    testWidgets('plusieurs erreurs à la fois, chacune avec son écran', (
      tester,
    ) async {
      final backend = FakeBriefBackend()
        ..seedBrief({
          'productionTypeId': 't1',
          'objective': 'a',
          'style': 'b',
          'location': 'c',
          'timelineStart': '2020-01-01',
          'timelineEnd': '2020-01-08',
          'budgetTier': 'STANDARD',
          'budgetAmount': 50,
        });
      final h = await _open(tester, backend);
      await h.tapText('Reprendre');
      expect(find.text('Récapitulatif'), findsOneWidget);

      await h.tapText('Voir les propositions');

      expect(
        find.text('La date de début ne peut pas être dans le passé.'),
        findsOneWidget,
      );
      expect(find.textContaining('Budget trop bas'), findsOneWidget);
      expect(find.text('Corriger'), findsNWidgets(2));
    });

    testWidgets(
      "dates incohérentes refusées par le serveur à l'enregistrement",
      (tester) async {
        final backend = FakeBriefBackend();
        final h = await _open(tester, backend);
        await _startWith(h, 'Shooting mode');
        for (var i = 0; i < 3; i++) {
          await h.tapText('Continuer');
        }
        // Le serveur juge la fin antérieure au début.
        h.server.on(
          'PUT /api/v1/briefs/b1',
          (_) => problem(
            422,
            'BRIEF_INVALID',
            errors: [
              {
                'field': 'timelineEnd',
                'code': 'DATES_INCONSISTENT',
                'message': 'timelineEnd must not be before timelineStart',
              },
            ],
          ),
        );

        await h.tapText('Continuer');

        expect(
          find.text('La date de fin doit suivre la date de début.'),
          findsOneWidget,
        );
        expect(
          find.text('Quand ?'),
          findsOneWidget,
          reason: "reste sur l'écran",
        );
      },
    );

    testWidgets('panne réseau : message, réponses conservées, nouvel essai', (
      tester,
    ) async {
      final backend = FakeBriefBackend();
      final h = await _open(tester, backend);
      await _startWith(h, 'Shooting mode');
      var down = true;
      h.server.on('PUT /api/v1/briefs/b1', (r) {
        if (down) throw const ApiFailure.network().asDio();
        return jsonResponse(200, backend.brief..addAll(h.server.bodyOf(r)));
      });

      await h.type('Objectif', 'Mon objectif');
      await h.tapText('Continuer');
      expect(find.textContaining('Pas de connexion'), findsOneWidget);
      expect(find.text('Question 1 sur 5'), findsOneWidget);
      expect(find.text('Mon objectif'), findsOneWidget);

      down = false;
      await h.tapText('Continuer');
      expect(find.text('Question 2 sur 5'), findsOneWidget);
    });

    testWidgets("pas de double envoi pendant l'enregistrement", (tester) async {
      final backend = FakeBriefBackend();
      final h = await _open(tester, backend);
      await _startWith(h, 'Shooting mode');
      h.server.on('PUT /api/v1/briefs/b1', (r) async {
        await Future<void>.delayed(const Duration(seconds: 1));
        return jsonResponse(200, backend.brief..addAll(h.server.bodyOf(r)));
      });

      await tester.tap(find.text('Continuer'));
      await tester.pump();
      await tester.tap(find.byType(FilledButton).last, warnIfMissed: false);
      await tester.tap(find.byType(FilledButton).last, warnIfMissed: false);
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();

      expect(_puts(h), hasLength(1));
    });

    testWidgets(
      'création du brouillon refusée : message, on reste sur le choix',
      (tester) async {
        final backend = FakeBriefBackend();
        final h = await _open(tester, backend);
        h.server.on(
          'POST /api/v1/briefs',
          (_) => problem(500, 'INTERNAL_ERROR'),
        );

        await _startWith(h, 'Shooting mode');

        expect(
          find.textContaining('momentanément indisponible'),
          findsOneWidget,
        );
        expect(find.text('Quel type de production ?'), findsOneWidget);
      },
    );
  });

  group('campagne', () {
    testWidgets('taille de campagne : fourchettes du serveur, suggestion', (
      tester,
    ) async {
      final backend = FakeBriefBackend();
      backend.server.on(
        'GET /api/v1/campaign-sizes',
        (_) => jsonResponse(200, [
          {
            'id': 's1',
            'size': 'S',
            'minBudget': 1000,
            'maxBudget': 2500,
            'currency': 'EUR',
          },
          {
            'id': 's2',
            'size': 'M',
            'minBudget': 3500,
            'maxBudget': 8000,
            'currency': 'EUR',
          },
          {
            'id': 's3',
            'size': 'L',
            'minBudget': 10000,
            'maxBudget': 25000,
            'currency': 'EUR',
          },
        ]),
      );
      final h = await _open(tester, backend);
      await _startWith(h, 'Campagne 360');
      for (var i = 0; i < 4; i++) {
        await h.tapText('Continuer');
      }

      expect(find.text('Taille de la campagne'), findsOneWidget);
      expect(find.text('Moyenne (M)'), findsOneWidget);
      expect(_money('3 500,00'), findsOneWidget);
      expect(
        find.text('3500'),
        findsOneWidget,
        reason: 'budget suggéré : minimum de M',
      );

      await h.tapText('Grande (L)');
      expect(
        find.text('10000'),
        findsOneWidget,
        reason: 'suit la taille choisie',
      );
      await h.tapText('Continuer');

      expect(_puts(h).last, {
        'budgetTier': 'STANDARD',
        'budgetAmount': 10000,
        'campaignSize': 'L',
      });
    });

    testWidgets('type classique : pas de choix de taille', (tester) async {
      final backend = FakeBriefBackend();
      final h = await _open(tester, backend);
      await _startWith(h, 'Shooting mode');
      for (var i = 0; i < 4; i++) {
        await h.tapText('Continuer');
      }

      expect(find.text('Taille de la campagne'), findsNothing);
      await h.tapText('Continuer');
      expect(_puts(h).last.containsKey('campaignSize'), isFalse);
    });

    testWidgets('modes proposés = ceux du type (campagne : suggestions)', (
      tester,
    ) async {
      final backend = FakeBriefBackend();
      final h = await _open(tester, backend);
      await _startWith(h, 'Campagne 360');
      for (var i = 0; i < 5; i++) {
        await h.tapText('Continuer');
      }

      expect(find.text('Équipes suggérées'), findsOneWidget);
      expect(find.text('Construire mon équipe'), findsNothing);
      expect(find.text('Sur mesure'), findsNothing);
    });
  });

  group('depuis le catalogue', () {
    testWidgets('« Créer un brief avec ce type » saute le choix du type', (
      tester,
    ) async {
      final backend = FakeBriefBackend();
      final h = await _open(tester, backend);
      tester.view.physicalSize = const Size(800, 2000);

      await tester.tap(find.text('Parcourir le catalogue'));
      await tester.pumpAndSettle();
      await h.tapText('Shooting mode');
      await h.tapText('Créer un brief avec ce type');

      expect(find.text('Question 1 sur 5'), findsOneWidget);
      expect(h.server.bodyOf(h.server.to('POST /api/v1/briefs').single), {
        'productionTypeId': 't1',
      });
    });
  });
}
