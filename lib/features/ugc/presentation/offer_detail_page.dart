import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/core/storage/file_pick_service.dart';
import 'package:yougc/core/storage/upload_source.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/form_layout.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/ink_card.dart';
import 'package:yougc/design_system/components/inline_async_view.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/delivery/domain/delivery_labels.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/review/presentation/dispute_section.dart';
import 'package:yougc/features/ugc/application/ugc_actions.dart';
import 'package:yougc/features/ugc/application/ugc_providers.dart';
import 'package:yougc/features/ugc/domain/ugc_labels.dart';
import 'package:yougc/features/ugc/presentation/campaign_contents_page.dart';
import 'package:yougc/features/ugc/presentation/insight_form_dialog.dart';
import 'package:yougc/features/ugc/presentation/shipping_section.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Une offre de campagne vue par le créateur : brief, prix, échéance, puis
/// « Accepter » / « Refuser ». Une fois acceptée, on dépose ici les contenus
/// (brouillon, final, brut) et on saisit les statistiques.
///
/// Une offre se lit seule (`GET /ugc/offers/{id}`) : elle s'ouvre même si elle
/// est loin dans la liste « Mes offres ».
class OfferDetailPage extends ConsumerWidget {
  const new({required this.campaignCreatorId, super.key});

  final String campaignCreatorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final offerValue = ref.watch(myOfferProvider(campaignCreatorId));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.ugcOfferTitle)),
      body: AsyncValueView<OfferView?>(
        value: offerValue,
        onRetry: () => ref.invalidate(myOfferProvider(campaignCreatorId)),
        errorMessage: (e) => errorMessageOf(l10n, e),
        isEmpty: (offer) => offer == null,
        empty: EmptyView(
          icon: Icons.local_offer_outlined,
          message: l10n.ugcOfferNotFound,
        ),
        data: (offer) {
          if (offer == null) return const SizedBox.shrink();
          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppBreakpoints.contentMax,
                ),
                child: _Offer(offer: offer),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Offer extends ConsumerWidget {
  const new({required this.offer});

  final OfferView offer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final id = offer.campaignCreatorId!;
    final status = offer.status ?? CreatorCampaignStatus.unknownDefaultOpenApi;
    final action = ref.watch(offerActionsProvider);
    final objective = offer.objective;
    final open = status == CreatorCampaignStatus.PENDING;
    final worked =
        status == CreatorCampaignStatus.ACCEPTED ||
        status == CreatorCampaignStatus.DELIVERED ||
        status == CreatorCampaignStatus.PAID;
    // Produit à recevoir avant de livrer : le serveur tranche (PRODUCT_NOT_RECEIVED),
    // ici on évite seulement un envoi voué au refus.
    final shippingStatus = offer.shippingStatus;
    final locked =
        (offer.shipsProduct ?? false) &&
        shippingStatus != null &&
        shippingStatus != ShippingStatus.RECEIVED;
    final facts = <(String, String)>[
      if ((offer.brandName ?? '').isNotEmpty)
        (l10n.ugcOfferBrand, offer.brandName!),
      if (objective != null)
        (l10n.ugcRecapObjective, campaignObjectiveLabel(l10n, objective)),
      if ((offer.productType ?? '').isNotEmpty)
        (l10n.ugcFieldProductType, offer.productType!),
      if ((offer.tone ?? '').isNotEmpty) (l10n.ugcFieldTone, offer.tone!),
      if (offer.deliveryDeadline != null)
        (
          l10n.ugcOfferDeadline,
          shortDate(context, offer.deliveryDeadline!.toLocal()),
        ),
      if (offer.offerExpiresAt != null && open)
        (
          l10n.ugcOfferExpires,
          shortDate(context, offer.offerExpiresAt!.toLocal()),
        ),
    ];
    final brief = (offer.briefText ?? '').trim();
    final guidelines = (offer.briefGuidelines ?? '').trim();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                offer.campaignName ?? l10n.ugcCampaignUnnamed,
                style: context.text.headlineSmall,
              ),
            ),
            StatusBadge(
              label: creatorCampaignStatusLabel(l10n, status),
              tone: creatorCampaignStatusTone(status),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        if (offer.price != null) ...[
          InkCard(
            icon: Icons.local_offer_outlined,
            label: l10n.ugcOfferPrice,
            value: formatMoney(offer.price!, locale: locale),
          ),
          const SizedBox(height: AppSpacing.md),
        ],
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              children: [
                for (final f in facts)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.xs,
                    ),
                    child: Row(
                      children: [
                        Expanded(child: Text(f.$1)),
                        Flexible(
                          child: Text(
                            f.$2,
                            style: context.text.titleSmall,
                            textAlign: TextAlign.end,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
        if (brief.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          FormSection(
            title: l10n.ugcBriefTitle,
            icon: Icons.edit_note_outlined,
            children: [Text(brief)],
          ),
        ],
        if (guidelines.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          FormSection(
            title: l10n.ugcBriefGuidelines,
            icon: Icons.rule_outlined,
            children: [Text(guidelines)],
          ),
        ],
        if (offer.shipsProduct ?? false) ...[
          const SizedBox(height: AppSpacing.lg),
          Text(l10n.ugcOfferShips),
          if (worked) ...[
            const SizedBox(height: AppSpacing.md),
            ShippingSection(campaignCreatorId: id, asCreator: true),
          ],
        ],
        const SizedBox(height: AppSpacing.lg),
        FailureBanner(failure: action.failure),
        if (open) ...[
          const SizedBox(height: AppSpacing.sm),
          AppButton(
            label: l10n.ugcOfferAccept,
            icon: Icons.check_circle_outline,
            expand: true,
            isLoading: action.isSubmitting,
            onPressed: () =>
                unawaited(ref.read(offerActionsProvider.notifier).accept(id)),
          ),
          const SizedBox(height: AppSpacing.sm),
          AppButton(
            label: l10n.ugcOfferDecline,
            variant: AppButtonVariant.secondary,
            expand: true,
            onPressed: action.isSubmitting
                ? null
                : () => unawaited(_decline(context, ref, id)),
          ),
        ],
        if (worked) ...[
          const SizedBox(height: AppSpacing.lg),
          _Contents(campaignCreatorId: id, locked: locked),
        ],
        // Litige : seulement tant que la part est en séquestre (le serveur
        // revérifie : `NOTHING_IN_ESCROW`, `CAMPAIGN_NOT_ACTIVE`).
        if (status == CreatorCampaignStatus.ACCEPTED ||
            status == CreatorCampaignStatus.PAID ||
            status == CreatorCampaignStatus.REMOVED) ...[
          const SizedBox(height: AppSpacing.lg),
          DisputeSection(
            provider: openCampaignDisputeProvider(id),
            history: campaignCreatorDisputesProvider(id),
            canOpen: status == CreatorCampaignStatus.ACCEPTED,
            campaign: true,
          ),
        ],
      ],
    );
  }

  Future<void> _decline(BuildContext context, WidgetRef ref, String id) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.ugcOfferDeclineTitle),
        content: Text(l10n.ugcOfferDeclineBody),
        actions: [
          AppButton(
            label: l10n.commonCancel,
            variant: AppButtonVariant.text,
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
          AppButton(
            label: l10n.ugcOfferDecline,
            variant: AppButtonVariant.destructive,
            onPressed: () => Navigator.of(dialogContext).pop(true),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(offerActionsProvider.notifier).decline(id);
  }
}

// ------------------------------------------------------------------- contenus

class _Contents extends ConsumerStatefulWidget {
  const new({required this.campaignCreatorId, this.locked = false});

  final String campaignCreatorId;

  /// Le produit n'est pas encore reçu : le dépôt est fermé.
  final bool locked;

  @override
  ConsumerState<_Contents> createState() => _ContentsState();
}

class _ContentsState extends ConsumerState<_Contents> {
  DeliverableType _type = DeliverableType.DRAFT;
  UploadSource? _last;

  Future<void> _pick() async {
    final picked = await ref
        .read(filePickServiceProvider)
        .pickImagesAndVideos(multiple: false);
    if (picked.isEmpty || !mounted) return;
    _last = picked.first;
    await _send();
  }

  Future<void> _send() async {
    final source = _last;
    if (source == null) return;
    await ref
        .read(ugcUploadProvider(widget.campaignCreatorId).notifier)
        .upload(source, _type);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final id = widget.campaignCreatorId;
    final contents = ref.watch(ugcDeliverablesProvider(id));
    final upload = ref.watch(ugcUploadProvider(id));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.ugcContentsTitle, style: context.text.titleMedium),
        const SizedBox(height: AppSpacing.sm),
        InlineAsyncView<List<UgcDeliverableView>>(
          value: contents,
          onRetry: () => ref.invalidate(ugcDeliverablesProvider(id)),
          errorMessage: (e) => errorMessageOf(l10n, e),
          isEmpty: (list) => list.isEmpty,
          emptyMessage: l10n.ugcContentsNoneYet,
          data: (list) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final d in list) UgcDeliverableCard(deliverable: d),
              if (list.any(
                (d) =>
                    d.type == DeliverableType.FINAL &&
                    d.status == DeliverableStatus.APPROVED,
              ))
                AppButton(
                  label: l10n.ugcInsightRecord,
                  icon: Icons.bar_chart_outlined,
                  variant: AppButtonVariant.secondary,
                  expand: true,
                  onPressed: () => showDialog<bool>(
                    context: context,
                    builder: (_) => InsightFormDialog(campaignCreatorId: id),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(l10n.ugcUploadTitle, style: context.text.titleSmall),
        const SizedBox(height: AppSpacing.xs),
        Text(widget.locked ? l10n.shippingUploadLocked : l10n.ugcUploadHint),
        const SizedBox(height: AppSpacing.sm),
        SegmentedButton<DeliverableType>(
          segments: [
            for (final t in const [
              DeliverableType.DRAFT,
              DeliverableType.FINAL,
              DeliverableType.RAW,
            ])
              ButtonSegment(
                value: t,
                label: Text(deliverableTypeLabel(l10n, t)),
              ),
          ],
          selected: {_type},
          onSelectionChanged: upload.uploading
              ? null
              : (s) => setState(() => _type = s.first),
        ),
        const SizedBox(height: AppSpacing.md),
        if (upload.uploading)
          Semantics(
            label: l10n.ugcUploading,
            child: LinearProgressIndicator(value: upload.progress),
          ),
        if (upload.error != null)
          FailureBannerMessage(
            message: uploadErrorMessage(l10n, upload.error!),
          ),
        if (upload.done) SuccessBanner(message: l10n.ugcUploadDone),
        const SizedBox(height: AppSpacing.sm),
        if (upload.error != null && _last != null)
          AppButton(
            label: l10n.commonRetry,
            expand: true,
            onPressed: () => unawaited(_send()),
          )
        else
          AppButton(
            label: l10n.ugcUploadPick,
            icon: Icons.upload_file_outlined,
            expand: true,
            isLoading: upload.uploading,
            onPressed: widget.locked ? null : () => unawaited(_pick()),
          ),
      ],
    );
  }
}
