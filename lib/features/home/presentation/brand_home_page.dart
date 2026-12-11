import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/brief/application/brief_list_controller.dart';
import 'package:yougc/features/brief/domain/brief_status_label.dart';
import 'package:yougc/features/catalog/application/catalog_providers.dart';
import 'package:yougc/features/notifications/presentation/notification_bell.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Accueil de la marque : ses productions (briefs) et le raccourci
/// « Nouvelle production » ; les campagnes UGC ont leur entrée « Mes campagnes
/// UGC ».
class BrandHomePage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final briefs = ref.watch(briefListControllerProvider);

    return AsyncValueView<Paged<BriefView>>(
      value: briefs,
      onRetry: () => ref.invalidate(briefListControllerProvider),
      errorMessage: (e) =>
          e is ApiFailure ? failureMessage(l10n, e) : l10n.errorUnexpected,
      isEmpty: (page) => page.items.isEmpty,
      empty: CustomScrollView(
        slivers: [
          const SliverPadding(
            padding: EdgeInsets.all(AppSpacing.lg),
            sliver: SliverToBoxAdapter(child: _Header()),
          ),
          SliverFillRemaining(
            hasScrollBody: false,
            child: EmptyView(
              title: l10n.brandHomeEmpty,
              message: l10n.brandHomeEmptyHint,
              icon: Icons.add_photo_alternate_outlined,
              actionLabel: l10n.brandHomeNewProduction,
              onAction: () => context.go(AppRoutes.brandBriefNew),
            ),
          ),
        ],
      ),
      data: (page) => _BriefList(page: page),
    );
  }
}

class _BriefList extends ConsumerWidget {
  const new({required this.page});

  final Paged<BriefView> page;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final types = ref.watch(productionTypesProvider).value ?? const [];
    String typeName(String? id) {
      for (final t in types) {
        if (t.id == id && t.name != null) return t.name!;
      }
      return l10n.brandHomeUntitledProduction;
    }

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
                const _Header(),
                for (final (index, brief) in page.items.indexed)
                  Reveal(
                    index: index,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: _BriefCard(
                        brief: brief,
                        title: typeName(brief.productionTypeId),
                      ),
                    ),
                  ),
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
                            .read(briefListControllerProvider.notifier)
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

class _BriefCard extends StatelessWidget {
  const new({required this.brief, required this.title});

  final BriefView brief;
  final String title;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final status = brief.status ?? BriefStatus.unknownDefaultOpenApi;
    final id = brief.id;
    final objective = (brief.objective ?? '').trim();
    final budget = brief.budgetAmount == null
        ? null
        : formatMoney(
            brief.budgetAmount!,
            currency: brief.currency,
            locale: locale,
          );

    final action = id == null
        ? null
        : switch (status) {
            BriefStatus.DRAFT => (
              l10n.brandHomeResume,
              AppRoutes.brandBriefEdit(id),
            ),
            BriefStatus.SUBMITTED || BriefStatus.MATCHED => (
              brief.bookingMode == BookingMode.BUILD
                  ? l10n.briefSubmitBuild
                  : l10n.brandHomeSeeProposals,
              brief.bookingMode == BookingMode.BUILD
                  ? AppRoutes.brandBriefBuild(id)
                  : AppRoutes.brandBriefProposals(id),
            ),
            BriefStatus.BOOKED => (
              l10n.brandHomeOpen,
              AppRoutes.brandBriefProposals(id),
            ),
            BriefStatus.CANCELLED || BriefStatus.unknownDefaultOpenApi => null,
          };

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(child: Text(title, style: context.text.titleMedium)),
                StatusBadge(
                  label: briefStatusLabel(l10n, status),
                  tone: briefStatusTone(status),
                ),
              ],
            ),
            if (objective.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(
                objective,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: context.text.bodyMedium?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ],
            if (budget != null) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(budget, style: context.text.bodyMedium),
            ],
            if (action != null) ...[
              const SizedBox(height: AppSpacing.md),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: AppButton(
                  label: action.$1,
                  variant: AppButtonVariant.secondary,
                  onPressed: () => context.go(action.$2),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Bandeau jaune (titre, « Nouvelle production », cloche) et raccourcis vers
/// les campagnes UGC et le catalogue.
class _Header extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Reveal(
          child: HeroBanner(
            header: const HeroHeader(trailing: NotificationBell()),
            title: l10n.brandHomeTitle,
            subtitle: l10n.brandHeroSubtitle,
            actions: [
              AppButton(
                label: l10n.brandHomeNewProduction,
                icon: Icons.add,
                variant: AppButtonVariant.dark,
                onPressed: () => context.go(AppRoutes.brandBriefNew),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Reveal(
          index: 1,
          child: ActionTile(
            icon: Icons.campaign_rounded,
            label: l10n.ugcCampaignsTitle,
            subtitle: l10n.brandHomeUgcHint,
            onTap: () => unawaited(context.push(AppRoutes.brandUgc)),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Reveal(
          index: 2,
          child: ActionTile(
            icon: Icons.category_rounded,
            label: l10n.brandHomeBrowseCatalog,
            subtitle: l10n.brandHomeCatalogHint,
            onTap: () => unawaited(context.push(AppRoutes.brandCatalog)),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Reveal(
          index: 3,
          child: ActionTile(
            icon: Icons.work_outline_rounded,
            label: l10n.brandJobsTitle,
            subtitle: l10n.brandHomeJobsHint,
            onTap: () => unawaited(context.push(AppRoutes.brandJobs)),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Reveal(
          index: 4,
          child: ActionTile(
            icon: Icons.storefront_rounded,
            label: l10n.gigsBrowseTitle,
            subtitle: l10n.brandHomeGigsHint,
            onTap: () => unawaited(context.push(AppRoutes.brandGigs)),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Reveal(
          index: 5,
          child: ActionTile(
            icon: Icons.request_quote_rounded,
            label: l10n.quotesTitle,
            subtitle: l10n.brandHomeQuotesHint,
            onTap: () => unawaited(context.push(AppRoutes.brandQuotes)),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
      ],
    );
  }
}
