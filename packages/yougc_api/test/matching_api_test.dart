import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for MatchingApi
void main() {
  final instance = YougcApi().getMatchingApi();

  group(MatchingApi, () {
    // BUILD : enregistre le panier d'équipe et renvoie le total en direct face au budget
    //
    //Future<BasketView> basket(String briefId, BasketRequest basketRequest) async
    test('test basket', () async {
      // TODO
    });

    // Propositions de campagne S/M/L (2 à 3) avec budget et livrables
    //
    //Future<List<CampaignProposalView>> campaignProposals(String briefId) async
    test('test campaignProposals', () async {
      // TODO
    });

    // Choisit une équipe (les autres sont rejetées) ; déclenche la création du booking
    //
    //Future<TeamView> select(String briefId, String teamId) async
    test('test select', () async {
      // TODO
    });

    // Choisit une proposition de campagne (les autres sont rejetées)
    //
    //Future<CampaignProposalView> selectCampaign(String briefId, String proposalId) async
    test('test selectCampaign', () async {
      // TODO
    });

    // Équipes proposées pour le brief (3 par règles en SUGGEST, sur mesure en CURATED, panier en BUILD)
    //
    //Future<List<TeamView>> suggestedTeams(String briefId) async
    test('test suggestedTeams', () async {
      // TODO
    });

  });
}
