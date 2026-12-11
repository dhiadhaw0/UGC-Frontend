import 'dart:typed_data';

import 'package:dio/dio.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/storage/upload_source.dart';

import 'helpers/f2_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/pump_yougc.dart';

Future<void> _openTab(YouGcHarness h, String label) async {
  final nav = find.byType(NavigationRail).evaluate().isNotEmpty
      ? find.byType(NavigationRail)
      : find.byType(NavigationBar);
  await h.tester.tap(find.descendant(of: nav, matching: find.text(label)));
  await h.tester.pumpAndSettle();
}

UploadSource _image(String name, {int chunks = 3}) => UploadSource(
  name: name,
  size: chunks * 10,
  contentType: 'image/jpeg',
  open: () =>
      Stream.fromIterable([for (var i = 0; i < chunks; i++) Uint8List(10)]),
);

/// Créateur dont le portfolio vit côté « serveur » (liste modifiable).
class _CreatorBackend {
  new({List<Map<String, Object?>>? items, this.verification = 'PENDING'})
    : items = items ?? [] {
    server = creatorServer(verification: verification)
      ..on(
        'GET /api/v1/creators/me',
        (_) => jsonResponse(
          200,
          creatorJson(verification: verification, portfolio: this.items),
        ),
      )
      ..on('PUT /api/v1/creators/me', (_) {
        updates++;
        return updateResponse ?? jsonResponse(200, creatorJson());
      })
      ..on('PUT /api/v1/creators/me/availability', (_) => jsonResponse(200, []))
      ..on('POST /api/v1/creators/me/portfolio/presign', (_) {
        presigns++;
        if (presignResponse != null) return presignResponse!;
        final key = 'creators/c1/portfolio/new$presigns.jpg';
        return jsonResponse(200, {
          'uploadUrl': 'https://storage.test/yougc/$key?sig=$presigns',
          'method': 'PUT',
          'headers': {'content-type': 'image/jpeg'},
          'storageKey': key,
        });
      })
      ..on(
        'PUT https://storage.test/*',
        (_) => storageStatus == 200
            ? jsonResponse(200, null)
            : ResponseBody.fromString('', storageStatus),
      )
      ..on('POST /api/v1/creators/me/portfolio', (r) {
        final body = server.lastBody('POST /api/v1/creators/me/portfolio');
        this.items.add({
          'id': 'n${this.items.length}',
          'mediaUrl': 'https://cdn.test/${body['storageKey']}',
          'mediaType': 'IMAGE',
          'title': body['title'],
          'position': this.items.length,
        });
        return jsonResponse(201, this.items.last);
      })
      ..on('DELETE /api/v1/creators/me/portfolio/p1', (_) {
        this.items.removeWhere((i) => i['id'] == 'p1');
        return jsonResponse(204, null);
      });
  }

  late final FakeServer server;
  final List<Map<String, Object?>> items;
  final String verification;
  int updates = 0;
  int presigns = 0;
  int storageStatus = 200;
  ResponseBody? presignResponse;
  ResponseBody? updateResponse;
}

final _photo = <String, Object?>{
  'id': 'p1',
  'mediaUrl': 'https://cdn.test/p1.jpg',
  'mediaType': 'IMAGE',
  'title': 'Shooting été',
  'position': 0,
};

Future<YouGcHarness> _creator(
  WidgetTester tester,
  _CreatorBackend backend, {
  FakeFilePicker? picker,
}) => pumpYouGc(
  tester,
  server: backend.server,
  tokens: storedTokens,
  picker: picker,
);

void main() {
  group('navigation du créateur', () {
    testWidgets('trois onglets : accueil, profil, réglages', (tester) async {
      await _creator(tester, _CreatorBackend(verification: 'VERIFIED'));

      final rail = find.byType(NavigationRail);
      for (final label in ['Accueil', 'Profil', 'Réglages']) {
        expect(
          find.descendant(of: rail, matching: find.text(label)),
          findsOneWidget,
        );
      }
      expect(
        find.descendant(of: rail, matching: find.text('Créateurs')),
        findsNothing,
        reason: 'la recherche de créateurs est réservée aux marques',
      );
    });

    testWidgets('un créateur ne peut pas ouvrir la recherche ni le catalogue', (
      tester,
    ) async {
      final h = await _creator(
        tester,
        _CreatorBackend(verification: 'VERIFIED'),
      );

      for (final route in [
        '/brand/creators',
        '/brand/catalog',
        '/brand/profile',
      ]) {
        h.go(route);
        await h.settle();
        expect(find.text('Espace créateur'), findsOneWidget, reason: route);
      }
    });
  });

  group('profil créateur', () {
    testWidgets('résumé : identité, statut, tarifs', (tester) async {
      final h = await _creator(tester, _CreatorBackend());

      await _openTab(h, 'Profil');

      expect(find.text('Mon profil'), findsOneWidget);
      expect(find.text('Léa Martin'), findsOneWidget);
      expect(find.text('@lea.m'), findsOneWidget);
      expect(find.text('Photographe · Lyon'), findsOneWidget);
      expect(find.text('En attente de validation'), findsOneWidget);
      expect(
        find.text(
          'Complétez votre profil et votre portfolio pour être validé.',
        ),
        findsOneWidget,
      );
      expect(find.textContaining('150,00'), findsOneWidget);
      expect(find.textContaining('400,50'), findsOneWidget);
    });

    testWidgets("profil validé : pas de message d'incomplétude", (
      tester,
    ) async {
      final h = await _creator(
        tester,
        _CreatorBackend(verification: 'VERIFIED'),
      );

      await _openTab(h, 'Profil');

      expect(find.text('Profil validé'), findsOneWidget);
      expect(find.textContaining('Complétez votre profil'), findsNothing);
    });

    testWidgets('accessible aussi depuis les réglages', (tester) async {
      final h = await _creator(tester, _CreatorBackend());

      await _openTab(h, 'Réglages');
      await h.tapText('Mon profil');

      expect(find.text('Léa Martin'), findsOneWidget);
    });
  });

  group('édition du profil', () {
    Future<YouGcHarness> open(WidgetTester tester, _CreatorBackend b) async {
      final h = await _creator(tester, b);
      await _openTab(h, 'Profil');
      await h.tapText('Modifier');
      return h;
    }

    testWidgets('formulaire prérempli', (tester) async {
      await open(tester, _CreatorBackend());

      expect(find.text('Modifier mon profil'), findsOneWidget);
      expect(find.text('Léa Martin'), findsOneWidget);
      expect(find.text('lea.m'), findsOneWidget);
      expect(find.text('Lyon'), findsOneWidget);
      expect(find.text('FR'), findsOneWidget);
      expect(find.text('150.00'), findsOneWidget);
      expect(find.text('400.50'), findsOneWidget);
      expect(find.text('5'), findsOneWidget);
    });

    testWidgets(
      'enregistrement : toutes les valeurs envoyées, retour au résumé',
      (tester) async {
        final b = _CreatorBackend();
        final h = await open(tester, b);

        await h.type("Nom d'affichage", 'Léa M.');
        await h.type('Tarif minimum (facultatif)', '200,5');
        await h.type("Années d'expérience (facultatif)", '7');
        await h.tapText('Disponible pour de nouvelles missions');
        await h.tapText('Enregistrer');

        expect(h.server.lastBody('PUT /api/v1/creators/me'), {
          'displayName': 'Léa M.',
          'username': 'lea.m',
          'bio': 'Photographe de mode basée à Lyon.',
          'primaryRole': 'PHOTOGRAPHER',
          'secondaryRoles': ['VIDEOGRAPHER'],
          'location': 'Lyon',
          'country': 'FR',
          'budgetTier': 'STANDARD',
          'rateMin': 200.5,
          'rateMax': 400.5,
          'currency': 'EUR',
          'available': false,
          'experienceYears': 7,
        });
        expect(
          find.text('Mon profil'),
          findsOneWidget,
          reason: 'retour au résumé',
        );
        expect(find.text('Modifications enregistrées.'), findsOneWidget);
      },
    );

    testWidgets(
      'changer le métier principal met à jour les métiers secondaires',
      (tester) async {
        final b = _CreatorBackend();
        final h = await open(tester, b);

        await tester.tap(find.text('Métier principal'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Vidéaste').last); // devient principal
        await tester.pumpAndSettle();
        await h.tapText('Enregistrer');

        final body = h.server.lastBody('PUT /api/v1/creators/me');
        expect(body['primaryRole'], 'VIDEOGRAPHER');
        expect(
          body['secondaryRoles'],
          isNot(contains('VIDEOGRAPHER')),
          reason: 'le métier principal ne peut pas être aussi secondaire',
        );
      },
    );

    testWidgets('validation locale : pseudo, tarifs, pays, URL, expérience', (
      tester,
    ) async {
      final b = _CreatorBackend();
      final h = await open(tester, b);

      await h.type("Nom d'utilisateur", 'x!');
      await h.type('Tarif minimum (facultatif)', '500');
      await h.type('Tarif maximum (facultatif)', '100');
      await h.type('Pays (code à 2 lettres) (facultatif)', 'FRA');
      await h.type('Site ou portfolio externe (facultatif)', 'monsite');
      await h.type("Années d'expérience (facultatif)", '99');
      await h.tapText('Enregistrer');

      expect(
        find.text('3 à 30 caractères : lettres, chiffres, _ ou .'),
        findsOneWidget,
      );
      expect(find.text('Le minimum dépasse le maximum.'), findsOneWidget);
      expect(find.text('Code pays à 2 lettres.'), findsOneWidget);
      expect(
        find.text('Adresse web invalide (http ou https).'),
        findsOneWidget,
      );
      expect(find.text('Un nombre entre 0 et 80.'), findsOneWidget);
      expect(
        b.updates,
        0,
        reason: 'rien envoyé tant que le formulaire est invalide',
      );
    });

    testWidgets('pseudo déjà pris (409) : message sous le champ', (
      tester,
    ) async {
      final b = _CreatorBackend()
        ..updateResponse = problem(409, 'USERNAME_TAKEN');
      final h = await open(tester, b);

      await h.type("Nom d'utilisateur", 'deja.pris');
      await h.tapText('Enregistrer');

      expect(find.text("Ce nom d'utilisateur est déjà pris."), findsOneWidget);
      expect(
        find.text('Modifier mon profil'),
        findsOneWidget,
        reason: 'reste sur le formulaire',
      );
    });

    testWidgets("panne réseau à l'enregistrement : bandeau, saisie conservée", (
      tester,
    ) async {
      final b = _CreatorBackend();
      final h = await open(tester, b);
      h.server.on('PUT /api/v1/creators/me', (_) {
        throw const ApiFailure.network().asDio();
      });

      await h.type("Nom d'affichage", 'Nouveau nom');
      await h.tapText('Enregistrer');

      expect(find.textContaining('Pas de connexion'), findsOneWidget);
      expect(find.text('Nouveau nom'), findsOneWidget);
    });
  });

  group('portfolio', () {
    testWidgets('vide : message et action', (tester) async {
      final h = await _creator(tester, _CreatorBackend());
      await _openTab(h, 'Profil');

      await h.tapText('Portfolio');

      expect(find.text('Votre portfolio est vide'), findsOneWidget);
      expect(find.text('Ajouter des photos ou vidéos'), findsWidgets);
    });

    testWidgets('affiche les éléments avec leur compteur', (tester) async {
      final h = await _creator(
        tester,
        _CreatorBackend(items: [_photo], verification: 'VERIFIED'),
      );
      await _openTab(h, 'Profil');

      await h.tapText('Portfolio');

      expect(find.text('1 élément'), findsOneWidget);
      expect(
        find.byKey(const ValueKey('img:https://cdn.test/p1.jpg')),
        findsOneWidget,
      );
    });

    testWidgets("ajout : sélection, envoi direct, puis l'élément apparaît", (
      tester,
    ) async {
      final b = _CreatorBackend();
      final picker = FakeFilePicker();
      final h = await _creator(tester, b, picker: picker);
      await _openTab(h, 'Profil');
      await h.tapText('Portfolio');

      picker.next = [_image('Plage.jpg')];
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      expect(picker.calls, 1);
      expect(b.presigns, 1);
      expect(
        h.server.requests.where((r) => r.uri.host == 'storage.test'),
        hasLength(1),
      );
      expect(
        h.server.lastBody('POST /api/v1/creators/me/portfolio')['title'],
        'Plage',
      );
      expect(find.text('1 élément'), findsOneWidget);
      expect(
        find.textContaining('Envoi de'),
        findsNothing,
        reason: 'file vidée',
      );
    });

    testWidgets("les en-têtes de l'envoi n'incluent jamais le jeton", (
      tester,
    ) async {
      final b = _CreatorBackend();
      final picker = FakeFilePicker();
      final h = await _creator(tester, b, picker: picker);
      await _openTab(h, 'Profil');
      await h.tapText('Portfolio');

      picker.next = [_image('a.jpg')];
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      final put = h.server.requests.firstWhere(
        (r) => r.uri.host == 'storage.test',
      );
      expect(
        put.headers.keys.map((k) => k.toLowerCase()),
        isNot(contains('authorization')),
      );
      final api = h.server.requests.firstWhere(
        (r) => r.path.endsWith('/presign'),
      );
      expect(api.headers['Authorization'], startsWith('Bearer '));
    });

    testWidgets('format refusé : message, rien envoyé', (tester) async {
      final b = _CreatorBackend();
      final picker = FakeFilePicker();
      final h = await _creator(tester, b, picker: picker);
      await _openTab(h, 'Profil');
      await h.tapText('Portfolio');

      picker.next = [
        UploadSource(
          name: 'doc.exe',
          size: 10,
          contentType: 'application/x-msdownload',
          open: () => Stream.value(Uint8List(10)),
        ),
      ];
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      expect(find.textContaining('Format non accepté'), findsOneWidget);
      expect(b.presigns, 0);
    });

    testWidgets("portfolio plein : message, puis fermeture de l'envoi", (
      tester,
    ) async {
      final b = _CreatorBackend()
        ..presignResponse = problem(422, 'PORTFOLIO_FULL');
      final picker = FakeFilePicker();
      final h = await _creator(tester, b, picker: picker);
      await _openTab(h, 'Profil');
      await h.tapText('Portfolio');

      picker.next = [_image('a.jpg')];
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      expect(find.textContaining('Votre portfolio est plein'), findsOneWidget);

      await tester.tap(find.byTooltip('Fermer'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Votre portfolio est plein'), findsNothing);
    });

    testWidgets('échec du stockage puis reprise manuelle', (tester) async {
      final b = _CreatorBackend()..storageStatus = 403;
      final picker = FakeFilePicker();
      final h = await _creator(tester, b, picker: picker);
      await _openTab(h, 'Profil');
      await h.tapText('Portfolio');

      picker.next = [_image('a.jpg')];
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();
      expect(find.textContaining('Le stockage a refusé'), findsOneWidget);
      expect(h.server.to('POST /api/v1/creators/me/portfolio'), isEmpty);

      b.storageStatus = 200;
      await tester.tap(find.byTooltip("Réessayer l'envoi"));
      await tester.pumpAndSettle();

      expect(b.presigns, 2, reason: 'nouvelle URL signée');
      expect(find.text('1 élément'), findsOneWidget);
    });

    testWidgets("suppression : confirmation, puis l'élément disparaît", (
      tester,
    ) async {
      final b = _CreatorBackend(items: [_photo]);
      final h = await _creator(tester, b);
      await _openTab(h, 'Profil');
      await h.tapText('Portfolio');

      await tester.tap(find.byTooltip('Supprimer Shooting été'));
      await tester.pumpAndSettle();
      expect(find.text('Supprimer cet élément ?'), findsOneWidget);
      expect(
        find.text('Il disparaîtra de votre profil public.'),
        findsOneWidget,
      );

      await tester.tap(find.widgetWithText(FilledButton, 'Supprimer'));
      await tester.pumpAndSettle();

      expect(
        h.server.to('DELETE /api/v1/creators/me/portfolio/p1'),
        hasLength(1),
      );
      expect(find.text('Votre portfolio est vide'), findsOneWidget);
    });

    testWidgets("suppression annulée : rien n'est supprimé", (tester) async {
      final b = _CreatorBackend(items: [_photo]);
      final h = await _creator(tester, b);
      await _openTab(h, 'Profil');
      await h.tapText('Portfolio');

      await tester.tap(find.byTooltip('Supprimer Shooting été'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(TextButton, 'Annuler'));
      await tester.pumpAndSettle();

      expect(h.server.to('DELETE /api/v1/creators/me/portfolio/p1'), isEmpty);
      expect(find.text('1 élément'), findsOneWidget);
    });

    testWidgets('échec de suppression : message, élément conservé', (
      tester,
    ) async {
      final b = _CreatorBackend(items: [_photo]);
      final h = await _creator(tester, b);
      h.server.on(
        'DELETE /api/v1/creators/me/portfolio/p1',
        (_) => problem(404, 'RESOURCE_NOT_FOUND'),
      );
      await _openTab(h, 'Profil');
      await h.tapText('Portfolio');

      await tester.tap(find.byTooltip('Supprimer Shooting été'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Supprimer'));
      await tester.pumpAndSettle();

      expect(find.text('Élément introuvable.'), findsOneWidget);
      expect(find.text('1 élément'), findsOneWidget);
    });
  });

  group('disponibilités', () {
    testWidgets('périodes affichées avec leur type', (tester) async {
      final h = await _creator(tester, _CreatorBackend());
      await _openTab(h, 'Profil');

      await h.tapText('Disponibilités');

      expect(find.textContaining('mars 2027'), findsOneWidget);
      expect(find.textContaining('avr. 2027'), findsOneWidget);
      expect(find.text('Indisponible'), findsOneWidget);
      expect(find.text('Disponible'), findsOneWidget);
    });

    testWidgets('retirer une période puis enregistrer : calendrier remplacé', (
      tester,
    ) async {
      final b = _CreatorBackend();
      final h = await _creator(tester, b);
      await _openTab(h, 'Profil');
      await h.tapText('Disponibilités');

      final save = find.widgetWithText(FilledButton, 'Enregistrer');
      expect(
        tester.widget<FilledButton>(save).onPressed,
        isNull,
        reason: "rien à enregistrer tant que rien n'a changé",
      );

      await tester.tap(
        find.byTooltip(RegExp('Retirer la période .*mars 2027')),
      );
      await tester.pumpAndSettle();
      await tester.tap(save);
      await tester.pumpAndSettle();

      expect(h.server.lastBody('PUT /api/v1/creators/me/availability'), {
        'entries': [
          {
            'startDate': '2027-04-01T00:00:00.000',
            'endDate': '2027-04-30T00:00:00.000',
            'kind': 'AVAILABLE',
          },
        ],
      });
      expect(find.text('Modifications enregistrées.'), findsOneWidget);
    });

    testWidgets('tout retirer : calendrier vide envoyé', (tester) async {
      final b = _CreatorBackend();
      final h = await _creator(tester, b);
      await _openTab(h, 'Profil');
      await h.tapText('Disponibilités');

      for (var i = 0; i < 2; i++) {
        await tester.tap(find.byIcon(Icons.delete_outline).first);
        await tester.pumpAndSettle();
      }
      expect(find.text('Aucune période renseignée'), findsOneWidget);
      await h.tapText('Enregistrer');

      expect(h.server.lastBody('PUT /api/v1/creators/me/availability'), {
        'entries': <Object?>[],
      });
    });

    testWidgets("erreur serveur à l'enregistrement", (tester) async {
      final b = _CreatorBackend();
      final h = await _creator(tester, b);
      h.server.on(
        'PUT /api/v1/creators/me/availability',
        (_) => problem(400, 'VALIDATION_FAILED'),
      );
      await _openTab(h, 'Profil');
      await h.tapText('Disponibilités');

      await tester.tap(find.byIcon(Icons.delete_outline).first);
      await tester.pumpAndSettle();
      await h.tapText('Enregistrer');

      expect(
        find.textContaining('Certains champs sont invalides'),
        findsOneWidget,
      );
    });
  });

  group('accueil créateur après F2', () {
    testWidgets("l'état de validation vient du même profil", (tester) async {
      final b = _CreatorBackend();
      await _creator(tester, b);

      expect(find.text('Profil en cours de validation'), findsOneWidget);
    });
  });
}
