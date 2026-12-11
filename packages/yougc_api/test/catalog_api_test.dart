import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for CatalogApi
void main() {
  final instance = YougcApi().getCatalogApi();

  group(CatalogApi, () {
    // Tailles de campagne S / M / L : budget, volumes de livrables et rôles prédéfinis
    //
    //Future<List<CampaignSizeView>> campaignSizes() async
    test('test campaignSizes', () async {
      // TODO
    });

    // Détail d'un type de production
    //
    //Future<ProductionTypeView> productionType(String id) async
    test('test productionType', () async {
      // TODO
    });

    // Types de production actifs (filtrables par catégorie) avec modes de réservation et rôles par défaut
    //
    //Future<List<ProductionTypeView>> productionTypes({ ProductionCategory category }) async
    test('test productionTypes', () async {
      // TODO
    });

    // Fourchettes de tarifs par rôle et par palier (filtrables)
    //
    //Future<List<RateRangeView>> rateRanges1({ CreativeRole role, BudgetTier budgetTier }) async
    test('test rateRanges1', () async {
      // TODO
    });

  });
}
