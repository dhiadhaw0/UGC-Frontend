import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/api_failure.dart';

import 'helpers/f2_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/pump_yougc.dart';

/// Texte contenant [amount] (« 1 000,00 »), insensible à l'espace insécable
/// que `intl` met comme séparateur de milliers.
Finder _money(String amount) => find.byWidgetPredicate(
  (w) =>
      w is Text &&
      (w.data ?? '').replaceAll(RegExp('[  ]'), ' ').contains(amount),
);

/// Le catalogue n'est plus un onglet (la barre de F4 porte Réservations et
/// Messages) : on l'ouvre depuis l'accueil.
Future<void> _openCatalog(YouGcHarness h) async {
  await h.tester.tap(find.text('Parcourir le catalogue'));
  await h.tester.pumpAndSettle();
}

Future<void> _openTab(YouGcHarness h, String label) async {
  // 800 px de large : menu latéral ; sur mobile : barre du bas.
  final nav = find.byType(NavigationRail).evaluate().isNotEmpty
      ? find.byType(NavigationRail)
      : find.byType(NavigationBar);
  await h.tester.tap(find.descendant(of: nav, matching: find.text(label)));
  await h.tester.pumpAndSettle();
}

Future<YouGcHarness> _brand(WidgetTester tester, {FakeServer? server}) =>
    pumpYouGc(tester, server: server ?? brandServer(), tokens: storedTokens);

void main() {
  group('navigation de la marque', () {
    testWidgets(
      'cinq onglets : accueil, réservations, messages, créateurs, réglages',
      (tester) async {
        await _brand(tester);

        final rail = find.byType(NavigationRail);
        for (final label in [
          'Accueil',
          'Réservations',
          'Messages',
          'Créateurs',
          'Réglages',
        ]) {
          expect(
            find.descendant(of: rail, matching: find.text(label)),
            findsOneWidget,
            reason: label,
          );
        }
        expect(
          find.descendant(of: rail, matching: find.text('Catalogue')),
          findsNothing,
        );
      },
    );

    testWidgets('sur mobile : barre du bas', (tester) async {
      await _brand(tester);
      tester.view.physicalSize = const Size(400, 900);
      await tester.pumpAndSettle();

      expect(find.byType(NavigationBar), findsOneWidget);
      expect(find.byType(NavigationRail), findsNothing);
    });
  });

  group('catalogue', () {
    testWidgets('types regroupés par catégorie, détail au toucher', (
      tester,
    ) async {
      final h = await _brand(tester);

      await _openCatalog(h);

      expect(find.text('Photo'), findsOneWidget); // catégorie
      expect(find.text('Shooting mode'), findsOneWidget);
      expect(find.text('Campagne 360'), findsOneWidget);
      expect(find.text('Campagne'), findsWidgets); // badge + catégorie
      expect(find.text('Complexité : Standard'), findsOneWidget);

      await h.tapText('Shooting mode');

      expect(find.text('Séance photo pour une collection.'), findsOneWidget);
      expect(find.text('Équipes suggérées'), findsOneWidget);
      expect(find.text('Construire mon équipe'), findsOneWidget);
      expect(find.text('Photographe × 1 (obligatoire)'), findsOneWidget);
      expect(find.text('Maquilleur·se × 2'), findsOneWidget);
    });

    testWidgets('onglet Tarifs : tailles de campagne et fourchettes', (
      tester,
    ) async {
      final h = await _brand(tester);
      await _openCatalog(h);

      await h.tapText('Tarifs');

      expect(find.text('Petite (S)'), findsOneWidget);
      expect(_money('1 000,00'), findsOneWidget);
      expect(_money('2 500,00'), findsOneWidget);
      expect(find.text('5 à 10 photos'), findsOneWidget);
      expect(find.text('Photographe'), findsOneWidget);
      expect(find.text('Économique'), findsOneWidget);
      expect(find.text('Premium'), findsOneWidget);
      expect(find.textContaining('100,00'), findsOneWidget);
      expect(_money('1 500,00'), findsOneWidget);
    });

    testWidgets('erreur réseau : Réessayer relit le catalogue', (tester) async {
      var fail = true;
      final server = brandServer()
        ..on('GET /api/v1/production-types', (r) {
          if (fail) throw const ApiFailure.network().asDio();
          return jsonResponse(200, []);
        });
      final h = await _brand(tester, server: server);
      await _openCatalog(h);

      expect(find.textContaining('Pas de connexion'), findsOneWidget);
      fail = false;
      await h.tapText('Réessayer');

      expect(find.text('Le catalogue est vide.'), findsOneWidget);
    });
  });

  group('recherche de créateurs', () {
    testWidgets('résultats avec rôle, ville, note, tarif et disponibilité', (
      tester,
    ) async {
      final h = await _brand(tester);

      await _openTab(h, 'Créateurs');

      expect(find.text('3 créateurs'), findsOneWidget);
      expect(find.text('Créateur 0'), findsOneWidget);
      expect(find.text('Photographe · Paris'), findsNWidgets(3));
      expect(find.text('4.5 (12 avis)'), findsNWidgets(3));
      expect(find.textContaining('250,50'), findsNWidgets(3));
      expect(find.text('Disponible'), findsNWidgets(3));
      expect(find.text('Micro'), findsNWidgets(3));
    });

    testWidgets('créateur sans avis et indisponible', (tester) async {
      final server = brandServer()
        ..on(
          'GET /api/v1/creators',
          (_) => jsonResponse(
            200,
            pageJson([summaryJson(0, ratingCount: 0, available: false)]),
          ),
        );
      final h = await _brand(tester, server: server);

      await _openTab(h, 'Créateurs');

      expect(find.text("Pas encore d'avis"), findsOneWidget);
      expect(find.text('Indisponible'), findsOneWidget);
      expect(find.text('1 créateur'), findsOneWidget);
    });

    testWidgets("chaque carte est lue d'un bloc par les lecteurs d'écran", (
      tester,
    ) async {
      final h = await _brand(tester);
      await _openTab(h, 'Créateurs');

      expect(
        find.bySemanticsLabel(
          RegExp('Créateur 0, Photographe · Paris, Note 4.5 sur 5, 12 avis'),
        ),
        findsOneWidget,
      );
    });

    testWidgets('la saisie relance la recherche après 400 ms (anti-rebond)', (
      tester,
    ) async {
      final h = await _brand(tester);
      await _openTab(h, 'Créateurs');
      final before = h.server.to('GET /api/v1/creators').length;

      await tester.enterText(find.byType(TextField), 'L');
      await tester.pump(const Duration(milliseconds: 100));
      await tester.enterText(find.byType(TextField), 'Lé');
      await tester.pump(const Duration(milliseconds: 100));
      await tester.enterText(find.byType(TextField), 'Léa');
      await tester.pump(const Duration(milliseconds: 100));
      expect(h.server.to('GET /api/v1/creators'), hasLength(before));

      await tester.pump(const Duration(milliseconds: 450));
      await tester.pumpAndSettle();

      final calls = h.server.to('GET /api/v1/creators').toList();
      expect(calls, hasLength(before + 1), reason: 'une seule requête');
      expect(calls.last.queryParameters['q'], 'Léa');
    });

    testWidgets('filtres : métier et disponibilité transmis, badge actif', (
      tester,
    ) async {
      final h = await _brand(tester);
      await _openTab(h, 'Créateurs');

      await tester.tap(find.byTooltip('Filtres'));
      await tester.pumpAndSettle();
      expect(find.text('Filtrer les créateurs'), findsOneWidget);

      await tester.tap(find.text('Métier'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Vidéaste').last);
      await tester.pumpAndSettle();
      await h.type('Pays (code ISO, ex. FR)', 'fr');
      await h.type('Tarif min.', '100');
      await h.type('Tarif max.', '300,50');
      await tester.tap(find.text('Disponibles uniquement'));
      await tester.pumpAndSettle();
      await h.tapText('Appliquer');

      final q = h.server.to('GET /api/v1/creators').last.queryParameters;
      expect(q['role'].toString(), contains('VIDEOGRAPHER'));
      expect(q['country'], 'FR');
      expect(q['minRate'], 100);
      expect(q['maxRate'], 300.5);
      expect(q['available'], true);
      expect(
        find.byTooltip('Filtres (5)'),
        findsOneWidget,
        reason: 'métier, pays, tarif min, tarif max, disponibles',
      );
    });

    testWidgets('filtres : tarif min supérieur au max refusé', (tester) async {
      final h = await _brand(tester);
      await _openTab(h, 'Créateurs');
      final before = h.server.to('GET /api/v1/creators').length;

      await tester.tap(find.byTooltip('Filtres'));
      await tester.pumpAndSettle();
      await h.type('Tarif min.', '500');
      await h.type('Tarif max.', '100');
      await h.tapText('Appliquer');

      expect(find.text('Le minimum dépasse le maximum.'), findsOneWidget);
      expect(h.server.to('GET /api/v1/creators'), hasLength(before));
    });

    testWidgets('aucun résultat : message et réinitialisation des filtres', (
      tester,
    ) async {
      final server = brandServer()
        ..on('GET /api/v1/creators', (r) {
          final hasRole = r.queryParameters['role'] != null;
          return jsonResponse(200, pageJson(hasRole ? [] : [summaryJson(0)]));
        });
      final h = await _brand(tester, server: server);
      await _openTab(h, 'Créateurs');

      await tester.tap(find.byTooltip('Filtres'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Métier'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Modèle').last);
      await tester.pumpAndSettle();
      await h.tapText('Appliquer');

      expect(find.text('Aucun créateur ne correspond'), findsOneWidget);

      await h.tapText('Réinitialiser');
      expect(find.text('Créateur 0'), findsOneWidget);
    });

    testWidgets('erreur serveur : Réessayer', (tester) async {
      var fail = true;
      final server = brandServer()
        ..on('GET /api/v1/creators', (_) {
          if (fail) return problem(500, 'INTERNAL_ERROR');
          return jsonResponse(200, pageJson([summaryJson(0)]));
        });
      final h = await _brand(tester, server: server);
      await _openTab(h, 'Créateurs');

      expect(find.textContaining('momentanément indisponible'), findsOneWidget);
      fail = false;
      await h.tapText('Réessayer');

      expect(find.text('Créateur 0'), findsOneWidget);
    });

    testWidgets("défiler jusqu'en bas charge la page suivante", (tester) async {
      final server = brandServer()
        ..on('GET /api/v1/creators', (r) {
          final page = r.queryParameters['page'] as int? ?? 0;
          final from = page * 20;
          final to = (from + 20).clamp(0, 45);
          return jsonResponse(
            200,
            pageJson(
              [for (var i = from; i < to; i++) summaryJson(i)],
              page: page,
              total: 45,
            ),
          );
        });
      final h = await _brand(tester, server: server);
      await _openTab(h, 'Créateurs');
      expect(find.text('45 créateurs'), findsOneWidget);

      for (var i = 0; i < 12; i++) {
        await tester.drag(find.byType(ListView), const Offset(0, -1500));
        await tester.pumpAndSettle();
      }

      final pages = h.server
          .to('GET /api/v1/creators')
          .map((r) => r.queryParameters['page'])
          .toList();
      expect(pages, containsAll([0, 1, 2]));
      expect(find.text('Créateur 44'), findsOneWidget);
    });

    testWidgets('très grand écran : la suite se charge sans défiler', (
      tester,
    ) async {
      final server = brandServer()
        ..on('GET /api/v1/creators', (r) {
          final page = r.queryParameters['page'] as int? ?? 0;
          final from = page * 20;
          final to = (from + 20).clamp(0, 45);
          return jsonResponse(
            200,
            pageJson(
              [for (var i = from; i < to; i++) summaryJson(i)],
              page: page,
              total: 45,
            ),
          );
        });
      final h = await _brand(tester, server: server);
      tester.view.physicalSize = const Size(800, 16000);
      await _openTab(h, 'Créateurs');
      await tester.pumpAndSettle();

      final pages = h.server
          .to('GET /api/v1/creators')
          .map((r) => r.queryParameters['page'])
          .toSet();
      expect(pages, {0, 1, 2});
      expect(find.text('Créateur 44'), findsOneWidget);
    });

    testWidgets(
      'échec de la page suivante : la liste reste, bouton Réessayer',
      (tester) async {
        var failPage2 = true;
        final server = brandServer()
          ..on('GET /api/v1/creators', (r) {
            final page = r.queryParameters['page'] as int? ?? 0;
            if (page == 1 && failPage2) {
              throw const ApiFailure.network().asDio();
            }
            final from = page * 20;
            final to = (from + 20).clamp(0, 30);
            return jsonResponse(
              200,
              pageJson(
                [for (var i = from; i < to; i++) summaryJson(i)],
                page: page,
                total: 30,
              ),
            );
          });
        final h = await _brand(tester, server: server);
        await _openTab(h, 'Créateurs');

        for (var i = 0; i < 4; i++) {
          await tester.drag(find.byType(ListView), const Offset(0, -1500));
          await tester.pumpAndSettle();
        }
        expect(find.text('Impossible de charger la suite.'), findsOneWidget);
        expect(find.text('Créateur 19'), findsOneWidget);

        failPage2 = false;
        await h.tapText('Réessayer');
        for (var i = 0; i < 3; i++) {
          await tester.drag(find.byType(ListView), const Offset(0, -1500));
          await tester.pumpAndSettle();
        }
        expect(find.text('Créateur 29'), findsOneWidget);
      },
    );
  });

  group("profil public d'un créateur", () {
    testWidgets('ouvert depuis la recherche : bio, tarifs, note, portfolio', (
      tester,
    ) async {
      final h = await _brand(tester);
      await _openTab(h, 'Créateurs');

      await h.tapText('Créateur 1');

      expect(find.text('Profil du créateur'), findsOneWidget);
      expect(find.text('Léa Martin'), findsOneWidget);
      expect(find.text('@lea.m'), findsOneWidget);
      expect(find.text('Photographe · Lyon'), findsOneWidget);
      expect(find.text('Photographe de mode basée à Lyon.'), findsOneWidget);
      expect(find.textContaining('150,00'), findsOneWidget);
      expect(find.textContaining('400,50'), findsOneWidget);
      expect(find.text('4.5 (12 avis)'), findsOneWidget);
      expect(find.text("5 ans d'expérience"), findsOneWidget);
      expect(find.text('Vidéaste'), findsOneWidget); // autre métier
      expect(find.text('Disponible'), findsOneWidget);
      expect(
        find.byKey(const ValueKey('img:https://cdn.test/p1.jpg')),
        findsOneWidget,
      );
      // L'onglet « Créateurs » reste sélectionné sur le profil public.
      final rail = tester.widget<NavigationRail>(find.byType(NavigationRail));
      expect(rail.selectedIndex, 3);
    });

    testWidgets('retour à la liste conserve la recherche', (tester) async {
      final h = await _brand(tester);
      await _openTab(h, 'Créateurs');
      await h.tapText('Créateur 1');
      final calls = h.server.to('GET /api/v1/creators').length;

      await tester.tap(find.byTooltip('Retour'));
      await tester.pumpAndSettle();

      expect(find.text('Créateur 0'), findsOneWidget);
      expect(find.text('3 créateurs'), findsOneWidget);
      expect(
        h.server.to('GET /api/v1/creators').length,
        calls,
        reason: 'pas de nouvelle requête au retour',
      );
    });

    testWidgets('profil introuvable ou non validé (404)', (tester) async {
      final server = brandServer()
        ..on(
          'GET /api/v1/creators/c1',
          (_) => problem(404, 'RESOURCE_NOT_FOUND'),
        );
      final h = await _brand(tester, server: server);
      await _openTab(h, 'Créateurs');

      await h.tapText('Créateur 1');

      expect(
        find.text("Ce profil est introuvable ou n'est pas encore validé."),
        findsOneWidget,
      );
    });

    testWidgets('portfolio vide', (tester) async {
      final server = brandServer()
        ..on(
          'GET /api/v1/creators/c1',
          (_) => jsonResponse(200, creatorJson(portfolio: [])),
        );
      final h = await _brand(tester, server: server);
      await _openTab(h, 'Créateurs');

      await h.tapText('Créateur 1');

      expect(find.text('Aucun média pour le moment.'), findsOneWidget);
    });

    testWidgets('signaler un élément de portfolio', (tester) async {
      final server = brandServer()
        ..on('POST /api/v1/reports', (_) => jsonResponse(201, {'id': 'r1'}));
      final h = await _brand(tester, server: server);
      await _openTab(h, 'Créateurs');
      await h.tapText('Créateur 1');

      await tester.tap(find.byTooltip('Signaler').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Signaler').last);
      await tester.pumpAndSettle();
      expect(find.text('Signaler ce contenu'), findsOneWidget);

      await tester.tap(find.text('Motif'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Harcèlement').last);
      await tester.pumpAndSettle();
      await h.tapText('Envoyer le signalement');

      expect(h.server.lastBody('POST /api/v1/reports'), {
        'targetType': 'PORTFOLIO_ITEM',
        'targetId': 'p1',
        'reason': 'HARASSMENT',
      });
      expect(find.textContaining('transmis à la modération'), findsOneWidget);
    });

    testWidgets('déjà signalé : message clair, le dialogue reste ouvert', (
      tester,
    ) async {
      final server = brandServer()
        ..on('POST /api/v1/reports', (_) => problem(409, 'ALREADY_REPORTED'));
      final h = await _brand(tester, server: server);
      await _openTab(h, 'Créateurs');
      await h.tapText('Créateur 1');

      await tester.tap(find.byTooltip('Signaler').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Signaler').last);
      await tester.pumpAndSettle();
      await h.tapText('Envoyer le signalement');

      expect(find.text('Vous avez déjà signalé ce contenu.'), findsOneWidget);
      expect(find.text('Signaler ce contenu'), findsOneWidget);
    });
  });

  group('profil de la marque', () {
    Future<YouGcHarness> open(WidgetTester tester, {FakeServer? server}) async {
      final h = await _brand(tester, server: server);
      await _openTab(h, 'Réglages');
      await h.tapText('Mon profil');
      return h;
    }

    testWidgets('formulaire prérempli depuis le serveur', (tester) async {
      await open(tester);

      expect(find.text('Profil de la marque'), findsOneWidget);
      expect(find.text('Acme'), findsOneWidget);
      expect(find.text('Mode'), findsOneWidget);
      expect(find.text('https://acme.example'), findsOneWidget);
      expect(find.text('5000.00'), findsOneWidget);
      expect(find.text('EUR'), findsOneWidget);
    });

    testWidgets("enregistrement : l'audience existante est conservée", (
      tester,
    ) async {
      final h = await open(tester);

      await h.type("Nom de l'entreprise", 'Acme Paris');
      await h.type("Secteur d'activité (facultatif)", '');
      await h.tapText('Enregistrer');

      final body = h.server.lastBody('PUT /api/v1/brands/me');
      expect(body['companyName'], 'Acme Paris');
      expect(body.containsKey('industry'), isFalse, reason: 'vidé = absent');
      expect(body['website'], 'https://acme.example');
      expect(body['defaultBudget'], 5000);
      expect(body['currency'], 'EUR');
      expect(body['targetGeo'], {'FR': 0.6, 'BE': 0.4});
      expect(body['targetAge'], {'18-24': 1});
      expect(find.text('Modifications enregistrées.'), findsOneWidget);
    });

    testWidgets('validation locale : nom vide et site invalide', (
      tester,
    ) async {
      final h = await open(tester);

      await h.type("Nom de l'entreprise", '');
      await h.type('Site web (facultatif)', 'pas une url');
      await h.type('Budget par défaut (facultatif)', '12,3456');
      await h.tapText('Enregistrer');

      expect(find.text('Ce champ est obligatoire.'), findsOneWidget);
      expect(
        find.text('Adresse web invalide (http ou https).'),
        findsOneWidget,
      );
      expect(
        find.text('Nombre invalide (3 décimales maximum).'),
        findsOneWidget,
      );
      expect(h.server.to('PUT /api/v1/brands/me'), isEmpty);
    });

    testWidgets('erreur du serveur sous le champ concerné', (tester) async {
      final server = brandServer()
        ..on(
          'PUT /api/v1/brands/me',
          (_) => problem(
            400,
            'VALIDATION_FAILED',
            errors: [
              {
                'field': 'location',
                'message': 'size must be between 0 and 200',
              },
            ],
          ),
        );
      final h = await open(tester, server: server);

      await h.tapText('Enregistrer');

      expect(find.text('Texte trop long.'), findsOneWidget);
      expect(find.textContaining('size must be'), findsNothing);
    });

    testWidgets('profil introuvable : Réessayer', (tester) async {
      var fail = true;
      final server = brandServer()
        ..on('GET /api/v1/brands/me', (_) {
          if (fail) throw const ApiFailure.network().asDio();
          return jsonResponse(200, {'companyName': 'Acme'});
        });
      final h = await open(tester, server: server);
      expect(find.textContaining('Pas de connexion'), findsOneWidget);

      fail = false;
      await h.tapText('Réessayer');

      expect(find.text('Acme'), findsOneWidget);
    });
  });
}
