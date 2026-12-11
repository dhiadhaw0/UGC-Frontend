import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/inline_async_view.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/delivery/domain/delivery_labels.dart';
import 'package:yougc/features/delivery/presentation/deliveries_page.dart';
import 'package:yougc/features/delivery/presentation/delivery_file_tile.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/review/presentation/dispute_section.dart';
import 'package:yougc/features/ugc/application/ugc_actions.dart';
import 'package:yougc/features/ugc/application/ugc_providers.dart';
import 'package:yougc/features/ugc/domain/ugc_labels.dart';
import 'package:yougc/features/ugc/presentation/insight_form_dialog.dart';
import 'package:yougc/features/ugc/presentation/shipping_section.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Un contenu UGC : fichier (lien seulement si l'analyse est `CLEAN`), statut,
/// révisions et commentaire de la marque.
class UgcDeliverableCard extends StatelessWidget {
  const new({required this.deliverable, this.actions, super.key});

  final UgcDeliverableView deliverable;

  /// Boutons propres à l'écran (revue de la marque, nouvel envoi…).
  final Widget? actions;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final status =
        deliverable.status ?? DeliverableStatus.unknownDefaultOpenApi;
    final used = deliverable.revisionCount ?? 0;
    final max = deliverable.maxRevisions;
    final comment = (deliverable.reviewComment ?? '').trim();
    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    deliverableTypeLabel(
                      l10n,
                      deliverable.type ?? DeliverableType.unknownDefaultOpenApi,
                    ),
                    style: context.text.titleSmall,
                  ),
                ),
                StatusBadge(
                  label: deliverableStatusLabel(l10n, status),
                  tone: deliverableStatusTone(status),
                ),
              ],
            ),
            DeliveryFileTile(
              file: DeliveryFileView(
                id: deliverable.id,
                fileUrl: deliverable.fileUrl,
                fileType: deliverable.type,
                mediaType: deliverable.mediaType,
                sizeBytes: deliverable.sizeBytes,
                uploadedAt: deliverable.uploadedAt,
                scanStatus: deliverable.scanStatus,
              ),
            ),
            if (deliverable.uploadedAt != null)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.sm),
                child: Text(
                  l10n.deliverySubmittedOn(
                    shortDate(context, deliverable.uploadedAt!.toLocal()),
                  ),
                  style: context.text.bodyMedium?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              ),
            if (max != null)
              Text(
                l10n.deliveryRevisionCount(used, max),
                style: context.text.bodyMedium,
              ),
            if (comment.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.sm),
                child: Text(l10n.deliveryYourComment(comment)),
              ),
            if (actions != null) ...[
              const SizedBox(height: AppSpacing.md),
              actions!,
            ],
          ],
        ),
      ),
    );
  }
}

/// Contenus d'un créateur de campagne, vus par la marque : approuver (le FINAL
/// libère la part du créateur, côté serveur) ou demander une révision.
class CampaignContentsPage extends ConsumerWidget {
  const new({
    required this.campaignId,
    required this.campaignCreatorId,
    super.key,
  });

  final String campaignId;
  final String campaignCreatorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final contents = ref.watch(ugcDeliverablesProvider(campaignCreatorId));
    final action = ref.watch(campaignActionsProvider(campaignId));
    final creator = ref
        .watch(campaignCreatorsProvider(campaignId))
        .value
        ?.items
        .where((c) => c.id == campaignCreatorId)
        .firstOrNull;
    final name = creator?.displayName;
    // L'envoi n'existe qu'une fois l'offre acceptée (liste non chargée : on
    // laisse le serveur répondre).
    final accepted =
        creator == null ||
        creator.status == CreatorCampaignStatus.ACCEPTED ||
        creator.status == CreatorCampaignStatus.DELIVERED ||
        creator.status == CreatorCampaignStatus.PAID;

    final shipsProduct =
        ref.watch(campaignProvider(campaignId)).value?.shipsProduct ?? false;

    return Scaffold(
      appBar: AppBar(title: Text(name ?? l10n.ugcContentsTitle)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppBreakpoints.contentMax,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (shipsProduct && accepted) ...[
                    ShippingSection(
                      campaignCreatorId: campaignCreatorId,
                      asCreator: false,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                  ],
                  FailureBanner(failure: action.failure),
                  InlineAsyncView<List<UgcDeliverableView>>(
                    value: contents,
                    onRetry: () => ref.invalidate(
                      ugcDeliverablesProvider(campaignCreatorId),
                    ),
                    errorMessage: (e) => errorMessageOf(l10n, e),
                    isEmpty: (list) => list.isEmpty,
                    emptyMessage: l10n.ugcContentsNone,
                    data: (list) {
                      final hasApprovedFinal = list.any(
                        (d) =>
                            d.type == DeliverableType.FINAL &&
                            d.status == DeliverableStatus.APPROVED,
                      );
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (final d in list)
                            UgcDeliverableCard(
                              deliverable: d,
                              actions: _ReviewActions(
                                campaignId: campaignId,
                                deliverable: d,
                                creatorName: name ?? '',
                              ),
                            ),
                          if (hasApprovedFinal) ...[
                            AppButton(
                              label: l10n.ugcInsightRecord,
                              icon: Icons.bar_chart_outlined,
                              variant: AppButtonVariant.secondary,
                              expand: true,
                              onPressed: () => showDialog<bool>(
                                context: context,
                                builder: (_) => InsightFormDialog(
                                  campaignCreatorId: campaignCreatorId,
                                ),
                              ),
                            ),
                            _InsightHistory(
                              campaignCreatorId: campaignCreatorId,
                            ),
                          ],
                        ],
                      );
                    },
                  ),
                  // Litige sur la part de ce créateur (les autres continuent).
                  // Le serveur revérifie : NOTHING_IN_ESCROW, CAMPAIGN_NOT_ACTIVE.
                  const SizedBox(height: AppSpacing.xl),
                  DisputeSection(
                    provider: openCampaignDisputeProvider(campaignCreatorId),
                    history: campaignCreatorDisputesProvider(campaignCreatorId),
                    canOpen: creator?.status == CreatorCampaignStatus.ACCEPTED,
                    campaign: true,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewActions extends ConsumerWidget {
  const new({
    required this.campaignId,
    required this.deliverable,
    required this.creatorName,
  });

  final String campaignId;
  final UgcDeliverableView deliverable;
  final String creatorName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final id = deliverable.id;
    final awaiting = deliverable.status == DeliverableStatus.PENDING;
    // RAW : le serveur ne les montre qu'après le paiement du créateur ; une
    // revue n'a de sens que sur DRAFT et FINAL.
    final reviewable = deliverable.type != DeliverableType.RAW;
    if (id == null || !awaiting || !reviewable) {
      return const SizedBox.shrink();
    }
    final action = ref.watch(campaignActionsProvider(campaignId));
    final clean = deliverable.scanStatus == FileScanStatus.CLEAN;
    final used = deliverable.revisionCount ?? 0;
    final max = deliverable.maxRevisions;
    final limitReached = max != null && used >= max;
    final isFinal = deliverable.type == DeliverableType.FINAL;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!clean)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Text(l10n.deliveryScanPending),
          ),
        if (limitReached)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Text(l10n.deliveryRevisionLimit),
          ),
        AppButton(
          label: l10n.deliveryApprove,
          icon: Icons.check_circle_outline,
          expand: true,
          isLoading: action.isSubmitting,
          onPressed: clean
              ? () => unawaited(_approve(context, ref, id, isFinal: isFinal))
              : null,
        ),
        const SizedBox(height: AppSpacing.sm),
        AppButton(
          label: l10n.deliveryRequestRevision,
          variant: AppButtonVariant.secondary,
          expand: true,
          onPressed: action.isSubmitting || limitReached
              ? null
              : () => unawaited(_revise(context, ref, id)),
        ),
      ],
    );
  }

  Future<void> _approve(
    BuildContext context,
    WidgetRef ref,
    String id, {
    required bool isFinal,
  }) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.ugcApproveTitle),
        content: Text(
          isFinal
              ? l10n.deliveryApproveBody(creatorName)
              : l10n.ugcApproveDraftBody,
        ),
        actions: [
          AppButton(
            label: l10n.commonCancel,
            variant: AppButtonVariant.text,
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
          AppButton(
            label: l10n.deliveryApprove,
            onPressed: () => Navigator.of(dialogContext).pop(true),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(campaignActionsProvider(campaignId).notifier).approve(id);
  }

  Future<void> _revise(BuildContext context, WidgetRef ref, String id) async {
    final comment = await showDialog<String>(
      context: context,
      builder: (_) => const RevisionCommentDialog(),
    );
    if (comment == null) return;
    await ref
        .read(campaignActionsProvider(campaignId).notifier)
        .requestRevision(id, comment);
  }
}

class _InsightHistory extends ConsumerWidget {
  const new({required this.campaignCreatorId});

  final String campaignCreatorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final history = ref.watch(insightHistoryProvider(campaignCreatorId)).value;
    if (history == null || history.isEmpty) return const SizedBox.shrink();
    final number = NumberFormat.decimalPattern(locale);
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.md),
      child: Card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Text(
                l10n.ugcInsightHistory,
                style: context.text.titleSmall,
              ),
            ),
            for (final i in history)
              ListTile(
                dense: true,
                title: Text(l10n.ugcInsightViewsCount(number.format(i.views))),
                subtitle: Text(
                  i.fetchedAt == null
                      ? ''
                      : shortDate(context, i.fetchedAt!.toLocal()),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
