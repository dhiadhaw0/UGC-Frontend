import 'package:flutter_test/flutter_test.dart';

import 'helpers/f7_fixtures.dart';
import 'helpers/f8_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/ui_helpers.dart';

void main() {
  group('créateur', () {
    testWidgets("saisit son adresse : rien n'est envoyé si elle est vide", (
      tester,
    ) async {
      final (_, shipping, server) = creatorShipping();
      final h = await openAt(tester, server, '/creator/offers/cc1');

      expect(text('Envoi du produit'), findsOneWidget);
      expect(text('À expédier'), findsOneWidget);
      // Produit non reçu : le dépôt de contenu est fermé.
      expect(text("Le dépôt de contenu s'ouvre après réception"), findsOne);
      expect(isEnabled(tester, 'Choisir un fichier'), isFalse);

      await tapLabel(tester, 'Enregistrer mon adresse');
      expect(text('Saisissez votre adresse.'), findsOneWidget);
      expect(shipping.updates, isEmpty);

      await h.type('Adresse de livraison', '12 rue des Lilas, 75011 Paris');
      await tapLabel(tester, 'Enregistrer mon adresse');

      expect(shipping.updates.single, {
        'address': '12 rue des Lilas, 75011 Paris',
      });
      expect(text('Adresse enregistrée.'), findsOneWidget);
      expect(text('La marque va vous envoyer le produit.'), findsOneWidget);
    });

    testWidgets("confirme la réception : le dépôt de contenu s'ouvre", (
      tester,
    ) async {
      final (_, shipping, server) = creatorShipping(
        status: 'SHIPPED',
        address: '12 rue des Lilas',
      );
      await openAt(tester, server, '/creator/offers/cc1');

      expect(text('Expédié'), findsWidgets);
      expect(text('Colissimo · suivi CP123'), findsOneWidget);
      expect(isEnabled(tester, 'Choisir un fichier'), isFalse);

      await tapLabel(tester, "J'ai reçu le produit");

      expect(shipping.receipts, 1);
      expect(text('Reçu'), findsWidgets);
      expect(isEnabled(tester, 'Choisir un fichier'), isTrue);
      expect(text("Le dépôt de contenu s'ouvre après réception"), findsNothing);
    });

    testWidgets('un refus du serveur est traduit et la page relue', (
      tester,
    ) async {
      final (_, shipping, server) = creatorShipping();
      final h = await openAt(tester, server, '/creator/offers/cc1');
      shipping.updateFailure = problem(409, 'SHIPPING_CLOSED');
      final reads = shipping.reads;

      await h.type('Adresse de livraison', '1 rue X');
      await tapLabel(tester, 'Enregistrer mon adresse');

      expect(text("L'envoi est clôturé"), findsOneWidget);
      expect(find.textContaining('English detail'), findsNothing);
      expect(shipping.reads, greaterThan(reads), reason: 'relu après refus');
    });

    testWidgets("sans produit à envoyer, pas de bloc d'envoi", (tester) async {
      final (ugc, server) = creatorUgc();
      ugc.offer['status'] = 'ACCEPTED';
      await openAt(tester, server, '/creator/offers/cc1');

      expect(text('Envoi du produit'), findsNothing);
      expect(isEnabled(tester, 'Choisir un fichier'), isTrue);
    });
  });

  group('marque', () {
    testWidgets("attend l'adresse du créateur", (tester) async {
      final (_, shipping, server) = brandShipping();
      await openAt(tester, server, '/brand/ugc/k1/creators/cc1');

      expect(text('Envoi du produit'), findsOneWidget);
      expect(
        text("Le créateur n'a pas encore indiqué son adresse."),
        findsOneWidget,
      );
      expect(find.text('Marquer comme expédié'), findsNothing);
      expect(shipping.updates, isEmpty);
    });

    testWidgets('saisit transporteur et suivi, puis marque livré', (
      tester,
    ) async {
      final (_, shipping, server) = brandShipping(address: '12 rue des Lilas');
      final h = await openAt(tester, server, '/brand/ugc/k1/creators/cc1');

      expect(text('12 rue des Lilas'), findsOneWidget);

      await tapLabel(tester, 'Marquer comme expédié');
      expect(text('Renseignez le transporteur'), findsOneWidget);
      expect(shipping.updates, isEmpty);

      await h.type('Transporteur', 'Colissimo');
      await h.type('Numéro de suivi', 'CP123');
      await tapLabel(tester, 'Marquer comme expédié');

      expect(shipping.updates.single, {
        'carrier': 'Colissimo',
        'trackingNumber': 'CP123',
      });
      expect(text('Expédié'), findsWidgets);

      await tapLabel(tester, 'Marquer comme livré');
      expect(shipping.updates.last, {'status': 'DELIVERED'});
      expect(text('Livré'), findsWidgets);
    });

    testWidgets('signaler un colis perdu demande confirmation', (tester) async {
      final (_, shipping, server) = brandShipping(
        status: 'SHIPPED',
        address: '12 rue des Lilas',
      );
      await openAt(tester, server, '/brand/ugc/k1/creators/cc1');

      await tapLabel(tester, 'Signaler comme perdu');
      expect(text('Signaler le colis perdu ?'), findsOneWidget);
      await tapLabel(tester, 'Annuler');
      expect(shipping.updates, isEmpty);

      await tapLabel(tester, 'Signaler comme perdu');
      await tapLabel(tester, 'Signaler comme perdu');
      expect(shipping.updates.single, {'status': 'LOST'});
      expect(text('Perdu'), findsWidgets);
    });

    testWidgets("campagne sans envoi : pas de bloc d'envoi", (tester) async {
      final (_, server) = brandUgc(status: 'ACTIVE');
      await openAt(tester, server, '/brand/ugc/k1/creators/cc1');

      expect(text('Envoi du produit'), findsNothing);
      expect(text('Brouillon'), findsWidgets);
    });

    testWidgets("créateur pas encore accepté : pas d'envoi à suivre", (
      tester,
    ) async {
      final (ugc, shipping, server) = brandShipping();
      ugc.creators[1]['status'] = 'PENDING';
      await openAt(tester, server, '/brand/ugc/k1/creators/cc2');

      expect(text('Envoi du produit'), findsNothing);
      expect(shipping.reads, 0);
    });
  });
}
