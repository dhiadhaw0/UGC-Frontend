import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for BrandCollectionsApi
void main() {
  final instance = YougcApi().getBrandCollectionsApi();

  group(BrandCollectionsApi, () {
    // Ajoute un créateur vérifié à une de mes listes (sans effet s'il y est ; 422 LIST_FULL à 200)
    //
    //Future addCreatorToList(String listId, String creatorId) async
    test('test addCreatorToList', () async {
      // TODO
    });

    // Ajoute un créateur vérifié aux favoris (sans effet s'il y est déjà ; 422 FAVORITE_LIMIT_REACHED à 500)
    //
    //Future addFavoriteCreator(String creatorId) async
    test('test addFavoriteCreator', () async {
      // TODO
    });

    // Crée une liste (409 LIST_NAME_TAKEN ; 422 LIST_LIMIT_REACHED à 20 listes)
    //
    //Future<CreatorListView> createCreatorList(CreatorListRequest creatorListRequest) async
    test('test createCreatorList', () async {
      // TODO
    });

    // Créateurs d'une de mes listes, du plus récemment ajouté au plus ancien
    //
    //Future<PageResponseCreatorSummaryView> creatorsOfList(String listId, { int page, int size, List<String> sort }) async
    test('test creatorsOfList', () async {
      // TODO
    });

    // Supprime une de mes listes (404 si elle n'est pas à moi)
    //
    //Future deleteCreatorList(String listId) async
    test('test deleteCreatorList', () async {
      // TODO
    });

    // Mes listes de créateurs, avec le nombre de créateurs de chacune
    //
    //Future<List<CreatorListView>> myCreatorLists() async
    test('test myCreatorLists', () async {
      // TODO
    });

    // Mes créateurs favoris, du plus récent au plus ancien
    //
    //Future<PageResponseCreatorSummaryView> myFavoriteCreators({ int page, int size, List<String> sort }) async
    test('test myFavoriteCreators', () async {
      // TODO
    });

    // Identifiants de mes créateurs favoris (pour afficher le cœur)
    //
    //Future<FavoriteIdsView> myFavoriteIds() async
    test('test myFavoriteIds', () async {
      // TODO
    });

    // Créateurs que j'ai consultés récemment, du plus récent au plus ancien (20 au plus)
    //
    //Future<List<CreatorSummaryView>> recentlyViewedCreators() async
    test('test recentlyViewedCreators', () async {
      // TODO
    });

    // Créateurs recommandés (10 au plus) : mêmes métiers que mes favoris, consultations et réservations, les mieux notés
    //
    //Future<List<CreatorSummaryView>> recommendedCreators() async
    test('test recommendedCreators', () async {
      // TODO
    });

    // Note qu'un créateur vérifié vient d'être consulté (les 20 derniers sont gardés)
    //
    //Future recordCreatorView(String creatorId) async
    test('test recordCreatorView', () async {
      // TODO
    });

    // Retire un créateur d'une de mes listes (sans effet s'il n'y est pas)
    //
    //Future removeCreatorFromList(String listId, String creatorId) async
    test('test removeCreatorFromList', () async {
      // TODO
    });

    // Retire un créateur des favoris (sans effet s'il n'y est pas)
    //
    //Future removeFavoriteCreator(String creatorId) async
    test('test removeFavoriteCreator', () async {
      // TODO
    });

    // Renomme une de mes listes (404 si elle n'est pas à moi)
    //
    //Future<CreatorListView> renameCreatorList(String listId, CreatorListRequest creatorListRequest) async
    test('test renameCreatorList', () async {
      // TODO
    });

  });
}
