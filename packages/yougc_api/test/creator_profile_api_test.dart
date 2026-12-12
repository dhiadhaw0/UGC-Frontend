import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for CreatorProfileApi
void main() {
  final instance = YougcApi().getCreatorProfileApi();

  group(CreatorProfileApi, () {
    // Ajoute au portfolio un fichier déjà envoyé via l'URL pré-signée
    //
    //Future<PortfolioItemView> addPortfolioItem(PortfolioItemCreate portfolioItemCreate) async
    test('test addPortfolioItem', () async {
      // TODO
    });

    // Profil d'un créateur (visible s'il est vérifié, ou pour son propriétaire / un admin)
    //
    //Future<CreatorView> byId(String id) async
    test('test byId', () async {
      // TODO
    });

    // Retire un élément du portfolio (suppression logique)
    //
    //Future deletePortfolioItem(String itemId) async
    test('test deletePortfolioItem', () async {
      // TODO
    });

    // Profil du créateur connecté
    //
    //Future<CreatorView> me1() async
    test('test me1', () async {
      // TODO
    });

    // Gains du créateur connecté : totaux par devise (séquestre, versé, commission, remboursé) et liste paginée de ses parts
    //
    //Future<EarningsView> myEarnings({ int page, int size, List<String> sort }) async
    test('test myEarnings', () async {
      // TODO
    });

    // URL pré-signée pour envoyer un fichier du portfolio directement dans le stockage
    //
    //Future<PresignedUpload> presign1(PresignRequest presignRequest) async
    test('test presign1', () async {
      // TODO
    });

    // Remplace le calendrier de disponibilité et d'indisponibilité
    //
    //Future<List<AvailabilityView>> replaceAvailability(AvailabilityUpdate availabilityUpdate) async
    test('test replaceAvailability', () async {
      // TODO
    });

    // Recherche de créateurs vérifiés (rôle, pays, palier, tarif, disponibilité) — paginée
    //
    //Future<PageResponseCreatorSummaryView> search({ CreativeRole role, String country, BudgetTier budgetTier, num minRate, num maxRate, bool available, DateTime availableFrom, DateTime availableTo, String q, String skill, String language, Sector sector, int maxTurnaroundDays, num minRating, CreatorBadge badge, int page, int size, List<String> sort }) async
    test('test search', () async {
      // TODO
    });

    // Met à jour le profil du créateur connecté
    //
    //Future<CreatorView> update2(CreatorUpdate creatorUpdate) async
    test('test update2', () async {
      // TODO
    });

  });
}
