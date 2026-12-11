import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/ugc/application/campaign_wizard_controller.dart';
import 'package:yougc/features/ugc/application/ugc_providers.dart';
import 'package:yougc/features/ugc/domain/campaign_draft.dart';
import 'package:yougc/features/ugc/presentation/campaign_wizard_steps.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Assistant de campagne UGC en 7 étapes (une question par écran, retour
/// possible). [campaignId] `null` : nouvelle campagne ; sinon modification
/// d'une campagne encore en `SETUP`.
class CampaignWizardPage extends ConsumerStatefulWidget {
  const new({this.campaignId, super.key});

  final String? campaignId;

  @override
  ConsumerState<CampaignWizardPage> createState() => _CampaignWizardPageState();
}

class _CampaignWizardPageState extends ConsumerState<CampaignWizardPage> {
  bool _seeded = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final id = widget.campaignId;

    ref.listen(campaignWizardProvider(id), (previous, next) {
      final created = next.createdId;
      if (created != null && previous?.createdId != created) {
        context.go(AppRoutes.brandUgcBrief(created));
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(
          id == null ? l10n.ugcWizardTitleNew : l10n.ugcWizardTitleEdit,
        ),
        leading: IconButton(
          tooltip: l10n.ugcWizardExit,
          icon: const Icon(Icons.close),
          onPressed: () => context.go(AppRoutes.brandUgc),
        ),
      ),
      body: id == null
          ? _WizardBody(campaignId: id)
          : AsyncValueView<CampaignView>(
              value: ref.watch(campaignProvider(id)),
              onRetry: () => ref.invalidate(campaignProvider(id)),
              errorMessage: (e) => errorMessageOf(l10n, e),
              data: (campaign) {
                // Hors `SETUP` plus rien ne se modifie : on va au suivi.
                if (campaign.status != CampaignStatus.SETUP) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (mounted) context.go(AppRoutes.brandUgcCampaign(id));
                  });
                  return const SizedBox.shrink();
                }
                if (!_seeded) {
                  // Le brouillon est rempli une fois, hors de la construction.
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (!mounted) return;
                    ref
                        .read(campaignWizardProvider(id).notifier)
                        .seed(CampaignDraft.fromCampaign(campaign));
                    setState(() => _seeded = true);
                  });
                  return const LoadingView();
                }
                return _WizardBody(campaignId: id);
              },
            ),
    );
  }
}

class _WizardBody extends ConsumerWidget {
  const new({required this.campaignId});

  final String? campaignId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(campaignWizardProvider(campaignId));
    final controller = ref.read(campaignWizardProvider(campaignId).notifier);
    final last = state.step == CampaignStep.recap;
    final progress = l10n.ugcWizardProgress(
      state.step.number,
      CampaignStep.total,
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppBreakpoints.contentMax,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                label: progress,
                child: ExcludeSemantics(
                  child: Row(
                    children: [
                      Expanded(
                        child: LinearProgressIndicator(
                          value: state.step.number / CampaignStep.total,
                          minHeight: AppSpacing.sm,
                          borderRadius: BorderRadius.circular(AppRadii.pill),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Text(progress, style: context.text.labelLarge),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              AnimatedSwitcher(
                duration: AppDurations.normal,
                child: KeyedSubtree(
                  key: ValueKey(state.step),
                  child: switch (state.step) {
                    CampaignStep.objective => ObjectiveStep(
                      state: state,
                      controller: controller,
                    ),
                    CampaignStep.product => ProductStep(
                      state: state,
                      controller: controller,
                    ),
                    CampaignStep.platforms => PlatformsStep(
                      state: state,
                      controller: controller,
                    ),
                    CampaignStep.tone => ToneStep(
                      state: state,
                      controller: controller,
                    ),
                    CampaignStep.dates => DatesStep(
                      state: state,
                      controller: controller,
                    ),
                    CampaignStep.size => SizeStep(
                      state: state,
                      controller: controller,
                    ),
                    CampaignStep.recap => RecapStep(state: state),
                  },
                ),
              ),
              if (state.failure != null) ...[
                const SizedBox(height: AppSpacing.lg),
                FailureBannerMessage(
                  message: failureMessage(l10n, state.failure!),
                ),
              ],
              const SizedBox(height: AppSpacing.xl),
              Row(
                children: [
                  if (state.step != CampaignStep.objective) ...[
                    Expanded(
                      child: AppButton(
                        label: l10n.ugcWizardBack,
                        variant: AppButtonVariant.secondary,
                        onPressed: state.submitting ? null : controller.back,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                  ],
                  Expanded(
                    flex: 2,
                    child: AppButton(
                      label: last
                          ? (campaignId == null ? l10n.ugcCreate : l10n.ugcSave)
                          : l10n.ugcWizardContinue,
                      isLoading: state.submitting,
                      onPressed: !state.canContinue
                          ? null
                          : last
                          ? () => unawaited(controller.submit())
                          : controller.next,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
