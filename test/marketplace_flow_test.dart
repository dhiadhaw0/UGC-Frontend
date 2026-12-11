import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc_api/yougc_api.dart';

import 'helpers/fakes.dart';
import 'helpers/market_fixtures.dart';
import 'helpers/ui_helpers.dart';

double _top(WidgetTester tester, String label) =>
    tester.getTopLeft(text(label).first).dy;

void main() {
  group('missions — côté marque', () {
    testWidgets('liste, détail et comparaison des candidatures', (
      tester,
    ) async {
      final (server, _) = brandMarket();
      await openAt(tester, server, '/brand/jobs');

      expect(text('Shooting lookbook printemps'), findsOneWidget);
      expect(text('2 candidatures'), findsOneWidget);

      await tapLabel(tester, 'Shooting lookbook printemps');

      expect(text('Candidatures (2)'), findsOneWidget);
      expect(text('Lina Photo'), findsOneWidget);
      expect(text('Marc Image'), findsOneWidget);
      // Ordre de réception : 800 € avant 500 €.
      expect(_top(tester, '800,00 €'), lessThan(_top(tester, '500,00 €')));

      await tapLabel(tester, 'Prix croissant');

      expect(_top(tester, '500,00 €'), lessThan(_top(tester, '800,00 €')));
    });

    testWidgets('présélectionner et refuser relisent le serveur', (
      tester,
    ) async {
      final (server, market) = brandMarket();
      await openAt(tester, server, '/brand/jobs/j1');

      await tapLabel(tester, 'Présélectionner', first: true);

      expect(
        server.to('POST /api/v1/job-applications/a1/shortlist'),
        hasLength(1),
      );
      expect(text('Présélectionnée'), findsOneWidget);

      // Dernier « Refuser » de la page : la candidature a2, puis la confirmation.
      await tapLabel(tester, 'Refuser');
      await tapLabel(tester, 'Refuser');

      expect(
        server.to('POST /api/v1/job-applications/a2/reject'),
        hasLength(1),
      );
      expect(market.applications.last['status'], 'REJECTED');
      expect(text('Non retenue'), findsOneWidget);
    });

    testWidgets('retenir : confirmation, puis la même clé après un échec', (
      tester,
    ) async {
      final (server, market) = brandMarket();
      market.hireFailures = 1;
      await openAt(tester, server, '/brand/jobs/j1');

      await tapLabel(tester, 'Retenir', first: true);
      expect(text('Retenir ce créateur ?'), findsOneWidget);
      expect(market.hireKeys, isEmpty, reason: 'rien avant la confirmation');
      await tapLabel(tester, 'Retenir');

      // Premier essai refusé (503) : message traduit, clé conservée.
      expect(market.hireKeys, hasLength(1));
      expect(text('Le service est momentanément indisponible'), findsOneWidget);

      await tapLabel(tester, 'Retenir', first: true);
      await tapLabel(tester, 'Retenir');

      expect(market.hireKeys, hasLength(2));
      expect(market.hireKeys.toSet(), hasLength(1), reason: 'même clé');
      expect(market.hireKeys.first, isNotEmpty);
      // Réussite : on arrive sur la réservation à payer.
      expect(server.to('GET /api/v1/bookings/bk1'), isNotEmpty);
    });

    testWidgets('publier une mission : validation puis envoi', (tester) async {
      final (server, market) = brandMarket();
      final h = await openAt(tester, server, '/brand/jobs/new');

      await tapLabel(tester, 'Publier');
      expect(market.createdJobs, isEmpty, reason: 'champs obligatoires vides');
      expect(text('Ce champ est obligatoire.'), findsWidgets);

      await h.type('Titre de la mission', 'Vidéo de lancement');
      await h.type(
        'Description du besoin',
        'Trente secondes, format vertical.',
      );
      await h.type('Budget minimum (facultatif)', '300');
      await h.type('Budget maximum (facultatif)', '900,50');
      await tapLabel(tester, 'Publier');

      final body = market.createdJobs.single;
      expect(body['title'], 'Vidéo de lancement');
      expect(body['description'], 'Trente secondes, format vertical.');
      expect(body['budgetMin'], 300);
      expect(body['budgetMax'], 900.5);
      expect(body['remote'], false);
    });

    testWidgets('budget maximum inférieur au minimum : rien n’est envoyé', (
      tester,
    ) async {
      final (server, market) = brandMarket();
      final h = await openAt(tester, server, '/brand/jobs/new');

      await h.type('Titre de la mission', 'Vidéo');
      await h.type('Description du besoin', 'Texte');
      await h.type('Budget minimum (facultatif)', '900');
      await h.type('Budget maximum (facultatif)', '300');
      await tapLabel(tester, 'Publier');

      expect(market.createdJobs, isEmpty);
    });
  });

  group('missions — côté créateur', () {
    testWidgets('recherche par mot-clé et par métier', (tester) async {
      final (server, market) = creatorMarket();
      await openAt(tester, server, '/creator/jobs');

      expect(text('Shooting lookbook printemps'), findsOneWidget);
      expect(market.jobSearches.last.keys, isNot(contains('q')));
      expect(market.jobSearches.last.keys, isNot(contains('role')));

      await tester.enterText(find.byType(TextField).first, 'lookbook');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();
      expect(market.jobSearches.last['q'], 'lookbook');

      final chip = find.widgetWithText(ChoiceChip, 'Photographe');
      await tester.ensureVisible(chip);
      await tester.tap(chip);
      await tester.pumpAndSettle();
      expect(market.jobSearches.last['role'], 'PHOTOGRAPHER');
      expect(market.jobSearches.last['q'], 'lookbook');
    });

    testWidgets('postuler : validation, envoi, puis suivi de la candidature', (
      tester,
    ) async {
      final (server, market) = creatorMarket();
      final h = await openAt(tester, server, '/creator/jobs/j1');

      await h.type('Votre prix', '0');
      await h.type('Délai (jours)', '5');
      await h.type('Message à la marque', 'Disponible dès lundi.');
      await tapLabel(tester, 'Envoyer ma candidature');
      expect(market.applyBodies, isEmpty, reason: 'prix à zéro refusé');

      await h.type('Votre prix', '450,50');
      await tapLabel(tester, 'Envoyer ma candidature');

      expect(market.applyBodies.single, {
        'price': 450.5,
        'deliveryDays': 5,
        'message': 'Disponible dès lundi.',
      });
      expect(text('Ma candidature'), findsOneWidget);
      expect(text('Envoyée'), findsOneWidget);
      expect(text('Retirer ma candidature'), findsOneWidget);
    });

    testWidgets('déjà candidat : message traduit, jamais le détail brut', (
      tester,
    ) async {
      final (server, market) = creatorMarket();
      market.applyFailure = problem(409, 'ALREADY_APPLIED');
      final h = await openAt(tester, server, '/creator/jobs/j1');

      await h.type('Votre prix', '450');
      await h.type('Délai (jours)', '5');
      await h.type('Message à la marque', 'Bonjour');
      await tapLabel(tester, 'Envoyer ma candidature');

      expect(text('Vous avez déjà postulé à cette mission.'), findsOneWidget);
      expect(text('English detail'), findsNothing);
    });
  });

  group('services au forfait', () {
    testWidgets('la marque choisit une formule puis commande', (tester) async {
      final (server, market) = brandMarket();
      final h = await openAt(tester, server, '/brand/gigs');

      expect(text('Portrait corporate'), findsOneWidget);
      expect(text('À partir de 150,00 €'), findsOneWidget);

      await tapLabel(tester, 'Portrait corporate');

      expect(text('Basique · Essentiel'), findsOneWidget);
      expect(text('Premium · Complet'), findsOneWidget);
      expect(isEnabled(tester, 'Commander'), isFalse);

      await tapLabel(tester, 'Premium · Complet');
      expect(isEnabled(tester, 'Commander'), isTrue);

      await h.type('Vos consignes (facultatif)', 'Fond blanc, tenue sombre.');
      await tapLabel(tester, 'Commander');
      expect(text('Commander cette formule ?'), findsOneWidget);
      expect(market.orders, isEmpty, reason: 'rien avant la confirmation');
      await tapLabel(tester, 'Commander');

      final order = market.orders.single;
      expect(order['packageId'], 'pk2');
      expect(order['requirements'], 'Fond blanc, tenue sombre.');
      expect(order['key'], isNotNull);
      // Réussite : la réservation à payer s'ouvre.
      expect(server.to('GET /api/v1/bookings/bk2'), isNotEmpty);
    });

    testWidgets('un service en pause ne se commande pas', (tester) async {
      final (server, market) = brandMarket();
      market.gig['status'] = 'PAUSED';
      await openAt(tester, server, '/brand/gigs/g1');

      expect(
        text("Ce service n'est pas disponible à la commande."),
        findsOneWidget,
      );
      expect(text('Commander'), findsNothing);
    });

    testWidgets('le créateur crée un service avec une formule', (tester) async {
      final (server, market) = creatorMarket();
      final h = await openAt(tester, server, '/creator/gigs/new');

      await h.type('Titre du service', 'Reel produit');
      await h.type('Description', 'Un reel de quinze secondes.');
      await tester.tap(find.byType(DropdownButtonFormField<CreativeRole>));
      await tester.pumpAndSettle();
      await tapLabel(tester, 'Vidéaste');

      await h.type('Nom de la formule', 'Simple');
      await h.type('Ce qui est inclus', 'Un reel, un montage.');
      await h.type('Prix', '120');
      await h.type('Délai (jours)', '4');
      await tapLabel(tester, 'Enregistrer');

      final body = market.createdGigs.single;
      expect(body['title'], 'Reel produit');
      expect(body['role'], 'VIDEOGRAPHER');
      final packages = body['packages'] as List;
      expect(packages, hasLength(1));
      expect(packages.single, {
        'tier': 'BASIC',
        'name': 'Simple',
        'description': 'Un reel, un montage.',
        'price': 120,
        'deliveryDays': 4,
        'revisions': 1,
      });
    });

    testWidgets('sans aucune formule : rien n’est envoyé', (tester) async {
      final (server, market) = creatorMarket();
      final h = await openAt(tester, server, '/creator/gigs/new');

      await h.type('Titre du service', 'Reel produit');
      await h.type('Description', 'Un reel.');
      await tester.tap(find.byType(DropdownButtonFormField<CreativeRole>));
      await tester.pumpAndSettle();
      await tapLabel(tester, 'Vidéaste');
      // Désactive la formule « Basique », seule activée par défaut.
      await tester.tap(find.byType(SwitchListTile).first);
      await tester.pumpAndSettle();
      await tapLabel(tester, 'Enregistrer');

      expect(market.createdGigs, isEmpty);
      expect(text('Activez au moins une formule.'), findsOneWidget);
    });
  });

  group('devis', () {
    testWidgets('la marque demande un devis depuis le profil d’un créateur', (
      tester,
    ) async {
      final (server, market) = brandMarket();
      final h = await openAt(tester, server, '/brand/quotes/new?creator=c1');

      expect(text('Demande de devis à Léa Martin'), findsOneWidget);

      await tapLabel(tester, 'Envoyer la demande');
      expect(market.requestedQuotes, isEmpty, reason: 'champs vides');

      await h.type('Objet', 'Vidéo produit');
      await h.type('Votre besoin', 'Trente secondes pour notre sac.');
      await h.type('Budget indicatif (facultatif)', '800');
      await tapLabel(tester, 'Envoyer la demande');

      expect(market.requestedQuotes.single, {
        'creatorId': 'c1',
        'title': 'Vidéo produit',
        'description': 'Trente secondes pour notre sac.',
        'budgetHint': 800,
      });
      // Le devis s'ouvre, en attente de l'offre.
      expect(text("En attente de l'offre du créateur"), findsOneWidget);
      expect(text('Discuter'), findsOneWidget);
    });

    testWidgets('la marque accepte une offre : confirmation et même clé', (
      tester,
    ) async {
      final (server, market) = brandMarket();
      market.quote
        ..['status'] = 'OFFERED'
        ..['price'] = 600
        ..['deliveryDays'] = 7
        ..['offerExpiresAt'] = '2099-01-01T00:00:00Z';
      await openAt(tester, server, '/brand/quotes/q1');

      expect(text('600,00 €'), findsOneWidget);
      await tapLabel(tester, "Accepter l'offre");
      expect(text('Accepter cette offre ?'), findsOneWidget);
      expect(market.acceptKeys, isEmpty);
      await tapLabel(tester, "Accepter l'offre");

      expect(market.acceptKeys.single, isNotEmpty);
      expect(server.to('GET /api/v1/bookings/bk3'), isNotEmpty);
    });

    testWidgets('une offre expirée ne s’accepte pas', (tester) async {
      final (server, market) = brandMarket();
      market.quote
        ..['status'] = 'EXPIRED'
        ..['price'] = 600
        ..['deliveryDays'] = 7;
      await openAt(tester, server, '/brand/quotes/q1');

      expect(text('Cette offre a expiré'), findsWidgets);
      expect(text("Accepter l'offre"), findsNothing);
      expect(text('Discuter'), findsOneWidget);
    });

    testWidgets('le créateur répond par une offre', (tester) async {
      final (server, market) = creatorMarket();
      final h = await openAt(tester, server, '/creator/quotes/q1');

      expect(text('Une vidéo de trente secondes'), findsOneWidget);

      await h.type('Votre prix', '600');
      await h.type('Délai (jours)', '7');
      await h.type('Message (facultatif)', 'Tournage sur une demi-journée.');
      await tapLabel(tester, "Envoyer l'offre");

      expect(market.offers.single, {
        'price': 600,
        'deliveryDays': 7,
        'message': 'Tournage sur une demi-journée.',
        'validDays': 7,
      });
      // La relecture montre l'offre envoyée et propose de la renvoyer.
      expect(text('Envoyer la nouvelle offre'), findsOneWidget);
    });
  });
}
