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
import 'package:yougc/features/ugc/application/ugc_providers.dart';
import 'package:yougc/features/ugc/domain/ugc_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Mes campagnes UGC (marque) : liste paginée filtrable par statut.
class CampaignsPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<CampaignsPage> createState() => _CampaignsPageState();
}

class _CampaignsPageState extends ConsumerState<CampaignsPage> {
  CampaignStatus? _status;

  static const List<CampaignStatus> _filters = [
    CampaignStatus.SETUP,
    CampaignStatus.MATCHING,
    CampaignStatus.ACTIVE,
    CampaignStatus.REVIEWING,
    CampaignStatus.COMPLETED,
    CampaignStatus.CANCELLED,
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final list = ref.watch(campaignListProvider(_status));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.ugcCampaignsTitle)),
      body: Column(
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppBreakpoints.contentMax,
              ),
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(
                  AppSpacing.lg,
                  AppSpacing.lg,
                  AppSpacing.lg,
                  AppSpacing.sm,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppButton(
                      label: l10n.ugcCampaignNew,
                      icon: Icons.add,
                      onPressed: () => context.push(AppRoutes.brandUgcNew),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _Chip(
                            label: l10n.bookingsFilterAll,
                            selected: _status == null,
                            onSelected: () => setState(() => _status = null),
                          ),
                          for (final s in _filters)
                            _Chip(
                              label: campaignStatusLabel(l10n, s),
                              selected: _status == s,
                              onSelected: () => setState(() => _status = s),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: AsyncValueView<Paged<CampaignSummaryView>>(
              value: list,
              onRetry: () => ref.invalidate(campaignListProvider),
              errorMessage: (e) => errorMessageOf(l10n, e),
              isEmpty: (page) => page.items.isEmpty,
              empty: EmptyView(
                icon: Icons.campaign_outlined,
                title: l10n.ugcCampaignsEmpty,
                message: _status != null
                    ? l10n.bookingsEmptyFiltered
                    : l10n.ugcCampaignsEmptyHint,
              ),
              data: (page) => _List(page: page, status: _status),
            ),
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const new({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(end: AppSpacing.sm),
    child: ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onSelected(),
    ),
  );
}

class _List extends ConsumerWidget {
  const new({required this.page, required this.status});

  final Paged<CampaignSummaryView> page;
  final CampaignStatus? status;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return ListView(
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
                for (final c in page.items)
                  if (c.id != null) CampaignCard(campaign: c),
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
                        ref
                            .read(campaignListProvider(status).notifier)
                            .fetchMore(),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Ligne de liste d'une campagne.
class CampaignCard extends StatelessWidget {
  const new({required this.campaign, super.key});

  final CampaignSummaryView campaign;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final status = campaign.status ?? CampaignStatus.unknownDefaultOpenApi;
    final objective = campaign.objective;
    final lines = <String>[
      ?(objective == null ? null : campaignObjectiveLabel(l10n, objective)),
      if (campaign.expectedCreators != null)
        l10n.ugcCreatorsCount(campaign.expectedCreators!),
      if (campaign.budgetTotal != null)
        formatMoney(campaign.budgetTotal!, locale: locale),
    ];
    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadii.md),
        onTap: () => context.push(AppRoutes.brandUgcCampaign(campaign.id!)),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      campaign.name ?? l10n.ugcCampaignUnnamed,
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
                label: campaignStatusLabel(l10n, status),
                tone: campaignStatusTone(status),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
