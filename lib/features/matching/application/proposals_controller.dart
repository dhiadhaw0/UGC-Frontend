import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/idempotency.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/features/booking/data/booking_repository.dart';
import 'package:yougc/features/brief/application/brief_list_controller.dart';
import 'package:yougc/features/brief/data/brief_repository.dart';
import 'package:yougc/features/catalog/application/catalog_providers.dart';
import 'package:yougc/features/matching/data/matching_repository.dart';
import 'package:yougc_api/yougc_api.dart';

/// Ce que le serveur propose pour un brief soumis.
class ProposalsData {
  const new({
    required this.brief,
    required this.isCampaign,
    this.productionType,
    this.teams = const [],
    this.campaignProposals = const [],
  });

  final BriefView brief;

  /// Type de production du brief (catalogue), s'il est connu.
  final ProductionTypeView? productionType;

  /// Campagne S/M/L : propositions de campagne ; sinon équipes.
  final bool isCampaign;
  final List<TeamView> teams;
  final List<CampaignProposalView> campaignProposals;

  bool get isEmpty => isCampaign ? campaignProposals.isEmpty : teams.isEmpty;

  /// Une proposition a déjà été choisie (le brief est alors `BOOKED`).
  bool get hasChoice =>
      teams.any((t) => t.status == ProposalStatus.ACCEPTED) ||
      campaignProposals.any((p) => p.status == ProposalStatus.ACCEPTED);
}

/// Propositions d'un brief : lit le brief, puis les équipes ou les
/// propositions de campagne selon son type de production.
// Le type d'un provider `family` n'est pas exporté : on le laisse inféré.
// ignore: specify_nonobvious_property_types
final proposalsProvider = FutureProvider.autoDispose
    .family<ProposalsData, String>((ref, briefId) async {
      final brief = await ref.watch(briefRepositoryProvider).get(briefId);
      final types = await ref.watch(productionTypesProvider.future);
      ProductionTypeView? type;
      for (final t in types) {
        if (t.id == brief.productionTypeId) type = t;
      }
      final matching = ref.watch(matchingRepositoryProvider);
      final isCampaign = type?.campaign ?? false;
      if (isCampaign) {
        return ProposalsData(
          brief: brief,
          productionType: type,
          isCampaign: true,
          campaignProposals: await matching.campaignProposals(briefId),
        );
      }
      return ProposalsData(
        brief: brief,
        productionType: type,
        isCampaign: false,
        teams: await matching.suggestedTeams(briefId),
      );
    });

/// Résultat du choix d'une proposition.
class ChoiceState {
  const new({this.isSubmitting = false, this.failure, this.bookingId});

  final bool isSubmitting;
  final ApiFailure? failure;

  /// Booking créé : l'écran navigue vers son détail.
  final String? bookingId;
}

/// Choisit une équipe ou une proposition de campagne, puis crée le booking.
///
/// 1. `select` (le backend crée alors lui-même le booking d'une équipe) ;
/// 2. `POST /bookings` avec une `Idempotency-Key` **par intention** : elle est
///    conservée tant que le booking n'est pas confirmé, donc un essai après une
///    coupure réseau ne peut pas créer un second booking.
///
/// Un `409 PROPOSAL_ALREADY_SELECTED` à l'étape 1 est normal quand on reprend
/// après un échec : on poursuit avec l'étape 2.
class ProposalChoiceController extends Notifier<ChoiceState> {
  @override
  ChoiceState build() => const ChoiceState();

  Future<bool> chooseTeam({required String briefId, required String teamId}) =>
      _choose(
        briefId: briefId,
        teamId: teamId,
        select: () =>
            ref.read(matchingRepositoryProvider).selectTeam(briefId, teamId),
      );

  Future<bool> chooseCampaign({
    required String briefId,
    required String proposalId,
  }) => _choose(
    briefId: briefId,
    proposalId: proposalId,
    select: () => ref
        .read(matchingRepositoryProvider)
        .selectCampaign(briefId, proposalId),
  );

  Future<bool> _choose({
    required String briefId,
    required Future<Object> Function() select,
    String? teamId,
    String? proposalId,
  }) async {
    if (state.isSubmitting) return false; // pas de double appui
    state = const ChoiceState(isSubmitting: true);
    final keys = ref.read(idempotencyKeysProvider);
    final intent = 'booking:$briefId:${teamId ?? proposalId}';
    try {
      try {
        await select();
      } on ApiFailure catch (failure) {
        if (failure.code != 'PROPOSAL_ALREADY_SELECTED') rethrow;
      }
      final booking = await ref
          .read(bookingRepositoryProvider)
          .create(
            briefId: briefId,
            teamId: teamId,
            campaignProposalId: proposalId,
            idempotencyKey: keys.keyFor(intent),
          );
      keys.complete(intent);
      ref
        ..invalidate(proposalsProvider(briefId))
        ..invalidate(briefListControllerProvider);
      if (ref.mounted) state = ChoiceState(bookingId: booking.id);
      return true;
    } on ApiFailure catch (failure) {
      // La clé est conservée : un nouvel essai la réutilise.
      if (ref.mounted) state = ChoiceState(failure: failure);
      return false;
    }
  }
}

final NotifierProvider<ProposalChoiceController, ChoiceState>
proposalChoiceControllerProvider =
    NotifierProvider.autoDispose<ProposalChoiceController, ChoiceState>(
      ProposalChoiceController.new,
    );
