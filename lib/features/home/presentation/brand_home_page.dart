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
import 'package:yougc/design_system/components/bento_widgets.dart';
import 'package:yougc/design_system/components/inline_async_view.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/components/photo_widgets.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_effects.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/brief/application/brief_list_controller.dart';
import 'package:yougc/features/brief/domain/brief_status_label.dart';
import 'package:yougc/features/catalog/application/catalog_providers.dart';
import 'package:yougc/features/catalog/domain/catalog_labels.dart';
import 'package:yougc/features/catalog/presentation/category_icon.dart';
import 'package:yougc/features/home/presentation/home_hero.dart';
import 'package:yougc/features/onboarding/presentation/onboarding_card.dart';
import 'package:yougc/features/profile/application/profile_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Accueil de la marque : grand en-tête noir (salutation, « Nouvelle
/// production »), puis une feuille claire avec les raccourcis en grille
/// « bento », les catégories en photos et ses productions (briefs).
class BrandHomePage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final briefs = ref.watch(briefListControllerProvider);
    final types = ref.watch(productionTypesProvider).value ?? const [];
    final name = ref.watch(brandProfileProvider).value?.companyName?.trim();
    void open(String route) => unawaited(context.push(route));

    String typeName(String? id) {
      for (final t in types) {
        if (t.id == id && t.name != null) return t.name!;
      }
      return l10n.brandHomeUntitledProduction;
    }

    ProductionCategory? categoryOf(String? id) {
      for (final t in types) {
        if (t.id == id) return t.category;
      }
      return null;
    }

    return HomeHeroSheet(
      name: (name == null || name.isEmpty) ? l10n.appName : name,
      headline: l10n.brandHeroTitle,
      photos: const [AppImages.portrait, AppImages.fashion],
      ctaLabel: l10n.brandHomeNewProduction,
      onCta: () => context.go(AppRoutes.brandBriefNew),
      children: [
        const SizedBox(height: AppSpacing.md),
        const OnboardingCard(brand: true),
        Reveal(
          child: BentoGrid(
            tiles: [
              BentoTile(
                icon: Icons.campaign_rounded,
                label: l10n.ugcCampaignsTitle,
                tone: BentoTone.sun,
                onTap: () => open(AppRoutes.brandUgc),
              ),
              BentoTile(
                icon: Icons.category_rounded,
                label: l10n.brandHomeBrowseCatalog,
                tone: BentoTone.ink,
                onTap: () => open(AppRoutes.brandCatalog),
              ),
              BentoTile(
                icon: Icons.work_outline_rounded,
                label: l10n.brandJobsTitle,
                onTap: () => open(AppRoutes.brandJobs),
              ),
              BentoTile(
                icon: Icons.storefront_rounded,
                label: l10n.gigsBrowseTitle,
                tone: BentoTone.sand,
                onTap: () => open(AppRoutes.brandGigs),
              ),
              BentoTile(
                icon: Icons.request_quote_rounded,
                label: l10n.quotesTitle,
                onTap: () => open(AppRoutes.brandQuotes),
              ),
              BentoTile(
                icon: Icons.event_repeat_rounded,
                label: l10n.retainersTitle,
                tone: BentoTone.sand,
                onTap: () => open(AppRoutes.brandRetainers),
              ),
              BentoTile(
                icon: Icons.calendar_month_rounded,
                label: l10n.agendaTitle,
                onTap: () => open(AppRoutes.brandAgenda),
              ),
              BentoTile(
                icon: Icons.favorite_border_rounded,
                label: l10n.collectionsTitle,
                tone: BentoTone.sand,
                onTap: () => open(AppRoutes.brandCollections),
              ),
              BentoTile(
                icon: Icons.insights_rounded,
                label: l10n.perfTitle,
                tone: BentoTone.sun,
                onTap: () => open(AppRoutes.brandPerformance),
              ),
              BentoTile(
                icon: Icons.workspace_premium_rounded,
                label: l10n.subscriptionTitle,
                tone: BentoTone.ink,
                onTap: () => open(AppRoutes.brandSubscription),
              ),
              BentoTile(
                icon: Icons.card_giftcard_rounded,
                label: l10n.rewardsTitle,
                onTap: () => open(AppRoutes.brandRewards),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        SectionHeader(
          title: l10n.brandHomeCategoriesTitle,
          actionLabel: l10n.commonSeeAll,
          onAction: () => open(AppRoutes.brandCatalog),
        ),
        const SizedBox(height: AppSpacing.sm),
        const _CategoryStrip(),
        const SizedBox(height: AppSpacing.xl),
        SectionHeader(title: l10n.brandHomeTitle),
        const SizedBox(height: AppSpacing.sm),
        InlineAsyncView<Paged<BriefView>>(
          value: briefs,
          onRetry: () => ref.invalidate(briefListControllerProvider),
          errorMessage: (e) =>
              e is ApiFailure ? failureMessage(l10n, e) : l10n.errorUnexpected,
          data: (page) => page.items.isEmpty
              ? const _EmptyProductions()
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final (index, brief) in page.items.indexed)
                      Reveal(
                        index: index,
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.md),
                          child: _BriefCard(
                            brief: brief,
                            title: typeName(brief.productionTypeId),
                            category: categoryOf(brief.productionTypeId),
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
      ],
    );
  }
}

/// Aucune production : une photo et deux lignes (le bouton « Nouvelle
/// production » est déjà dans l'en-tête).
class _EmptyProductions extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      children: [
        ExcludeSemantics(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppRadii.xl),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.asset(
                AppImages.team,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) =>
                    ColoredBox(color: context.colors.surfaceContainerHigh),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          l10n.brandHomeEmpty,
          textAlign: TextAlign.center,
          style: context.text.titleMedium,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          l10n.brandHomeEmptyHint,
          textAlign: TextAlign.center,
          style: context.text.bodyMedium?.copyWith(
            color: context.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _BriefCard extends StatelessWidget {
  const new({required this.brief, required this.title, this.category});

  final BriefView brief;
  final String title;
  final ProductionCategory? category;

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
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Thumbnail(category: category),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: context.text.titleMedium),
                      const SizedBox(height: AppSpacing.xs),
                      StatusBadge(
                        label: briefStatusLabel(l10n, status),
                        tone: briefStatusTone(status),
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
                        Text(budget, style: context.text.labelLarge),
                      ],
                    ],
                  ),
                ),
              ],
            ),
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

/// Vignette ronde-carrée de la catégorie d'une production.
class _Thumbnail extends StatelessWidget {
  const new({required this.category});

  final ProductionCategory? category;

  @override
  Widget build(BuildContext context) {
    const size = AppSpacing.xxl * 2;
    return ExcludeSemantics(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadii.md),
        child: SizedBox.square(
          dimension: size,
          child: Image.asset(
            productionCategoryImage(
              category ?? ProductionCategory.unknownDefaultOpenApi,
            ),
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) =>
                ColoredBox(color: context.colors.surfaceContainerHigh),
          ),
        ),
      ),
    );
  }
}

/// Bande horizontale de photos : une par catégorie, vers le catalogue.
class _CategoryStrip extends StatelessWidget {
  const new();

  static const List<ProductionCategory> _categories = [
    ProductionCategory.PHOTO_PRODUCTION,
    ProductionCategory.VIDEO_PRODUCTION,
    ProductionCategory.UGC_CONTENT,
    ProductionCategory.PODCAST_INTERVIEW,
    ProductionCategory.EVENT_COVERAGE,
    ProductionCategory.CAMPAIGN_PRODUCTION,
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: [
          for (final (i, category) in _categories.indexed) ...[
            if (i > 0) const SizedBox(width: AppSpacing.md),
            SizedBox(
              width: AppSpacing.xxl * 5,
              child: PhotoCard(
                image: productionCategoryImage(category),
                title: productionCategoryLabel(l10n, category),
                aspectRatio: 4 / 5,
                onTap: () => unawaited(context.push(AppRoutes.brandCatalog)),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
