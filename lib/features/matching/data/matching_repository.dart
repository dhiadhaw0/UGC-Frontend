import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc_api/yougc_api.dart';

/// Propositions d'équipes et de campagnes d'un brief.
///
/// Tous les montants (totaux, reste du budget) viennent du serveur : l'app
/// ne les recalcule jamais.
class MatchingRepository {
  new(this._api);

  final MatchingApi _api;

  /// `GET /briefs/{id}/suggested-teams` : 3 équipes par règles (SUGGEST), les
  /// équipes sur mesure (CURATED) ou le panier en cours (BUILD).
  Future<List<TeamView>> suggestedTeams(String briefId) => guardApi(() async {
    final response = await _api.suggestedTeams(briefId: briefId);
    return response.data ?? const <TeamView>[];
  });

  /// `POST /briefs/{id}/suggested-teams/{teamId}/select`.
  Future<TeamView> selectTeam(String briefId, String teamId) =>
      guardApi(() async {
        final response = await _api.select(briefId: briefId, teamId: teamId);
        return response.data ??
            (throw const ApiFailure(
              kind: FailureKind.unknown,
              code: 'INVALID_RESPONSE',
            ));
      });

  /// `GET /briefs/{id}/campaign-proposals` (2 à 3 propositions S/M/L).
  Future<List<CampaignProposalView>> campaignProposals(String briefId) =>
      guardApi(() async {
        final response = await _api.campaignProposals(briefId: briefId);
        return response.data ?? const <CampaignProposalView>[];
      });

  /// `POST /briefs/{id}/campaign-proposals/{id}/select`.
  Future<CampaignProposalView> selectCampaign(
    String briefId,
    String proposalId,
  ) => guardApi(() async {
    final response = await _api.selectCampaign(
      briefId: briefId,
      proposalId: proposalId,
    );
    return response.data ??
        (throw const ApiFailure(
          kind: FailureKind.unknown,
          code: 'INVALID_RESPONSE',
        ));
  });

  /// BUILD : `POST /briefs/{id}/team` enregistre le panier (1 à 8 membres) et
  /// renvoie le total en direct face au budget.
  Future<BasketView> saveBasket(
    String briefId,
    List<MemberSelection> members,
  ) => guardApi(() async {
    final response = await _api.basket(
      briefId: briefId,
      basketRequest: BasketRequest(members: members),
    );
    return response.data ??
        (throw const ApiFailure(
          kind: FailureKind.unknown,
          code: 'INVALID_RESPONSE',
        ));
  });
}

final matchingRepositoryProvider = Provider<MatchingRepository>(
  (ref) => MatchingRepository(MatchingApi(ref.watch(dioProvider))),
);
