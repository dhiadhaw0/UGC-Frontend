import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/ugc/application/ugc_providers.dart';
import 'package:yougc/features/ugc/domain/ugc_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Mes offres de campagne (créateur) : celles qu'on m'a envoyées, avec le
/// prix et l'échéance. Le détail permet d'accepter, de refuser, puis de
/// livrer les contenus.
class OffersPage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final offers = ref.watch(myOffersProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.ugcOffersMineTitle)),
      body: AsyncValueView<Paged<OfferView>>(
        value: offers,
        onRetry: () => ref.invalidate(myOffersProvider),
        errorMessage: (e) => errorMessageOf(l10n, e),
        isEmpty: (page) => page.items.isEmpty,
        empty: EmptyView(
          icon: Icons.local_offer_outlined,
          title: l10n.ugcOffersEmpty,
          message: l10n.ugcOffersEmptyHint,
        ),
        data: (page) => RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(myOffersProvider);
            await ref.read(myOffersProvider.future);
          },
          child: ListView(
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
                      for (final o in page.items)
                        if (o.campaignCreatorId != null) OfferCard(offer: o),
                      if (page.isLoadingMore)
                        const Padding(
                          padding: EdgeInsets.all(AppSpacing.lg),
                          child: Center(child: CircularProgressIndicator()),
                        )
                      else if (page.loadMoreFailure != null || page.hasMore)
                        Center(
                          child: AppButton(
                            label: page.loadMoreFailure != null
                                ? l10n.commonRetry
                                : l10n.brandHomeLoadMore,
                            variant: AppButtonVariant.text,
                            onPressed: () => unawaited(
                              ref.read(myOffersProvider.notifier).fetchMore(),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Ligne de liste d'une offre.
class OfferCard extends StatelessWidget {
  const new({required this.offer, super.key});

  final OfferView offer;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final status = offer.status ?? CreatorCampaignStatus.unknownDefaultOpenApi;
    final lines = <String>[
      if ((offer.brandName ?? '').isNotEmpty) offer.brandName!,
      if (offer.price != null) formatMoney(offer.price!, locale: locale),
      if (status == CreatorCampaignStatus.PENDING &&
          offer.offerExpiresAt != null)
        l10n.ugcOfferExpiresOn(
          shortDate(context, offer.offerExpiresAt!.toLocal()),
        ),
    ];
    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadii.md),
        onTap: () =>
            context.push(AppRoutes.creatorOffer(offer.campaignCreatorId!)),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      offer.campaignName ?? l10n.ugcCampaignUnnamed,
                      style: context.text.titleMedium,
                    ),
                    if (lines.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        lines.join(' · '),
                        style: context.text.bodyMedium?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              StatusBadge(
                label: creatorCampaignStatusLabel(l10n, status),
                tone: creatorCampaignStatusTone(status),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
