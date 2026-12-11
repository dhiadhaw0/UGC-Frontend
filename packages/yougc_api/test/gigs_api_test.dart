import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for GigsApi
void main() {
  final instance = YougcApi().getGigsApi();

  group(GigsApi, () {
    // Archive un service (définitif)
    //
    //Future<GigView> archiveGig(String id) async
    test('test archiveGig', () async {
      // TODO
    });

    // Catalogue des services publiés de créateurs vérifiés (filtres : rôle, catégorie, texte, prix maximum, créateur)
    //
    //Future<PageResponseGigView> browseGigs({ CreativeRole role, ProductionCategory category, String q, num maxPrice, String creatorId, int page, int size, List<String> sort }) async
    test('test browseGigs', () async {
      // TODO
    });

    // Crée un service au forfait (brouillon) avec 1 à 3 formules
    //
    //Future<GigView> createGig(GigRequest gigRequest) async
    test('test createGig', () async {
      // TODO
    });

    // Détail d'un service : publié (tous), sinon son auteur ou l'admin
    //
    //Future<GigView> getGig(String id) async
    test('test getGig', () async {
      // TODO
    });

    // Mes services (créateur), tous statuts
    //
    //Future<PageResponseGigView> myGigs({ GigStatus status, int page, int size, List<String> sort }) async
    test('test myGigs', () async {
      // TODO
    });

    // Commande une formule : crée la réservation directe, à payer ensuite (en-tête Idempotency-Key obligatoire)
    //
    //Future<GigOrderView> orderGig(String id, OrderGigRequest orderGigRequest, { String idempotencyKey }) async
    test('test orderGig', () async {
      // TODO
    });

    // Met un service en pause : plus de nouvelles commandes
    //
    //Future<GigView> pauseGig(String id) async
    test('test pauseGig', () async {
      // TODO
    });

    // Publie (ou republie après une pause) un service : créateur vérifié
    //
    //Future<GigView> publishGig(String id) async
    test('test publishGig', () async {
      // TODO
    });

    // Modifie un service et ses formules
    //
    //Future<GigView> updateGig(String id, GigRequest gigRequest) async
    test('test updateGig', () async {
      // TODO
    });

  });
}
