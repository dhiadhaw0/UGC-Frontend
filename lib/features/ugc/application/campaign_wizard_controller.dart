import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/features/ugc/application/ugc_providers.dart';
import 'package:yougc/features/ugc/data/ugc_repository.dart';
import 'package:yougc/features/ugc/domain/campaign_draft.dart';

/// Les 7 étapes de l'assistant de campagne.
enum CampaignStep {
  objective,
  product,
  platforms,
  tone,
  dates,
  size,
  recap;

  int get number => index + 1;
  static int get total => values.length;
}

class CampaignWizardState {
  const new({
    this.draft = const CampaignDraft(),
    this.step = CampaignStep.objective,
    this.estimating = false,
    this.submitting = false,
    this.failure,
    this.createdId,
  });

  final CampaignDraft draft;
  final CampaignStep step;
  final bool estimating;
  final bool submitting;
  final ApiFailure? failure;

  /// Identifiant de la campagne enregistrée (création ou mise à jour réussie).
  final String? createdId;

  /// L'étape courante est complète : on peut continuer.
  bool get canContinue => switch (step) {
    CampaignStep.objective =>
      draft.name.trim().isNotEmpty && draft.objective != null,
    CampaignStep.product => draft.productType.trim().isNotEmpty,
    CampaignStep.platforms => draft.platforms.isNotEmpty,
    CampaignStep.tone => true,
    CampaignStep.dates =>
      draft.startDate == null ||
          draft.endDate == null ||
          !draft.endDate!.isBefore(draft.startDate!),
    CampaignStep.size => draft.plan != null,
    CampaignStep.recap => draft.request != null,
  };

  CampaignWizardState copyWith({
    CampaignDraft? draft,
    CampaignStep? step,
    bool? estimating,
    bool? submitting,
    ApiFailure? failure,
    bool clearFailure = false,
    String? createdId,
  }) => CampaignWizardState(
    draft: draft ?? this.draft,
    step: step ?? this.step,
    estimating: estimating ?? this.estimating,
    submitting: submitting ?? this.submitting,
    failure: clearFailure ? null : (failure ?? this.failure),
    createdId: createdId ?? this.createdId,
  );
}

/// Assistant de campagne. [campaignId] `null` : nouvelle campagne ; sinon
/// modification d'une campagne en `SETUP` (`PUT`).
///
/// Les réponses restent sur l'appareil : le serveur ne crée une campagne
/// qu'avec le plan chiffré (étape « taille »). Le plan affiché est toujours
/// celui du serveur ; changer la grandeur saisie l'invalide.
class CampaignWizardController extends Notifier<CampaignWizardState> {
  new(this.campaignId);

  final String? campaignId;

  @override
  CampaignWizardState build() => const CampaignWizardState();

  /// Pré-remplit depuis la campagne existante (une seule fois).
  void seed(CampaignDraft draft) {
    state = CampaignWizardState(draft: draft);
  }

  /// Modifie une réponse. Toucher à la grandeur de taille invalide le plan.
  void update(CampaignDraft Function(CampaignDraft) change) {
    final before = state.draft;
    var next = change(before);
    if (next.sizeMode != before.sizeMode || next.sizeText != before.sizeText) {
      next = next.copyWith(clearPlan: true);
    }
    state = state.copyWith(draft: next, clearFailure: true);
  }

  void next() {
    if (!state.canContinue || state.step == CampaignStep.recap) return;
    state = state.copyWith(
      step: CampaignStep.values[state.step.index + 1],
      clearFailure: true,
    );
  }

  void back() {
    if (state.step.index == 0) return;
    state = state.copyWith(
      step: CampaignStep.values[state.step.index - 1],
      clearFailure: true,
    );
  }

  void goTo(CampaignStep step) =>
      state = state.copyWith(step: step, clearFailure: true);

  /// `POST /ugc/campaigns/estimate` : le serveur chiffre le plan.
  Future<void> estimate() async {
    final request = state.draft.planRequest;
    if (request == null || state.estimating) return;
    state = state.copyWith(estimating: true, clearFailure: true);
    try {
      final plan = await ref.read(ugcRepositoryProvider).estimate(request);
      if (!ref.mounted) return;
      state = state.copyWith(
        estimating: false,
        draft: state.draft.copyWith(plan: plan),
      );
    } on ApiFailure catch (failure) {
      if (ref.mounted) {
        state = state.copyWith(estimating: false, failure: failure);
      }
    }
  }

  /// Crée (ou met à jour) la campagne. Jamais deux envois à la fois.
  Future<void> submit() async {
    final request = state.draft.request;
    if (request == null || state.submitting) return;
    state = state.copyWith(submitting: true, clearFailure: true);
    try {
      final repository = ref.read(ugcRepositoryProvider);
      final id = campaignId;
      final view = id == null
          ? await repository.create(request)
          : await repository.update(id, request);
      if (!ref.mounted) return;
      ref
        ..invalidate(campaignListProvider)
        ..invalidate(campaignProvider(view.id ?? ''));
      state = state.copyWith(submitting: false, createdId: view.id);
    } on ApiFailure catch (failure) {
      if (ref.mounted) {
        state = state.copyWith(submitting: false, failure: failure);
      }
    }
  }
}

// Le type d'un provider `family` n'est pas exporté : on le laisse inféré.
// ignore: specify_nonobvious_property_types
final campaignWizardProvider = NotifierProvider.autoDispose
    .family<CampaignWizardController, CampaignWizardState, String?>(
      CampaignWizardController.new,
    );
