import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/components/photo_widgets.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/brief/application/brief_list_controller.dart';
import 'package:yougc/features/catalog/application/catalog_providers.dart';
import 'package:yougc/features/catalog/domain/catalog_labels.dart';
import 'package:yougc/features/catalog/presentation/category_icon.dart';
import 'package:yougc/features/collections/application/collections_providers.dart';
import 'package:yougc/features/collections/presentation/collection_widgets.dart';
import 'package:yougc/features/profile/domain/creative_role_label.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

// Sections d'inspiration : silencieuses pendant le chargement et en cas
// d'erreur (un accueil ne doit jamais être bloqué par une suggestion).

/// Bande de départ rapide : une photo par catégorie ; elle ouvre un brief dont
/// le type de production est déjà choisi (le catalogue s'ouvre si le type n'est
/// pas encore chargé).
class BrandQuickStartStrip extends ConsumerWidget {
  const new({super.key});

  static const List<ProductionCategory> _categories = [
    ProductionCategory.PHOTO_PRODUCTION,
    ProductionCategory.VIDEO_PRODUCTION,
    ProductionCategory.UGC_CONTENT,
    ProductionCategory.PODCAST_INTERVIEW,
    ProductionCategory.EVENT_COVERAGE,
    ProductionCategory.CAMPAIGN_PRODUCTION,
  ];

  /// Premier type de production actif de la catégorie, ou `null`.
  static String? typeIdOf(
    List<ProductionTypeView> types,
    ProductionCategory category,
  ) {
    for (final t in types) {
      if (t.category == category && t.id != null && (t.active ?? true)) {
        return t.id;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final types = ref.watch(productionTypesProvider).value ?? const [];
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
                onTap: () {
                  final typeId = typeIdOf(types, category);
                  unawaited(
                    context.push(
                      typeId == null
                          ? AppRoutes.brandCatalog
                          : AppRoutes.brandBriefNewWithType(typeId),
                    ),
                  );
                },
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Carrousel de créateurs recommandés (règle du serveur) avec le cœur favori.
class BrandRecommendedSection extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final creators = ref.watch(recommendedCreatorsProvider).value;
    if (creators == null || creators.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(
            title: l10n.bhRecoTitle,
            actionLabel: l10n.commonSeeAll,
            onAction: () => unawaited(context.push(AppRoutes.brandCollections)),
          ),
          const SizedBox(height: AppSpacing.sm),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final (i, creator) in creators.take(10).indexed) ...[
                  if (i > 0) const SizedBox(width: AppSpacing.md),
                  SizedBox(
                    width: AppSpacing.xxl * 6,
                    child: _CreatorTile(creator: creator),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CreatorTile extends StatelessWidget {
  const new({required this.creator});

  final CreatorSummaryView creator;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final id = creator.id;
    final name = creator.displayName ?? '';
    final role = creator.primaryRole;
    final count = creator.ratingCount ?? 0;
    final rating = creator.ratingAvg;
    final ratingText = count > 0 && rating != null
        ? l10n.creatorsRatingValue(rating.toStringAsFixed(1), count)
        : l10n.creatorsNoRating;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: id == null
            ? null
            : () => unawaited(context.push(AppRoutes.creatorPublic(id))),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ExcludeSemantics(
                    child: InitialsAvatar(
                      name: name,
                      imageUrl: creator.coverUrl,
                    ),
                  ),
                  const Spacer(),
                  if (id != null) FavoriteToggleButton(creatorId: id),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.text.titleSmall,
              ),
              if (role != null)
                Text(
                  creativeRoleLabel(l10n, role),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.bodySmall?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              const SizedBox(height: AppSpacing.xs),
              Row(
                children: [
                  ExcludeSemantics(
                    child: Icon(
                      Icons.star_rounded,
                      size: AppSpacing.lg,
                      color: context.semantic.accent,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: Text(
                      ratingText,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.labelMedium,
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

/// « Reprendre où vous étiez » : le brief commencé et les derniers profils
/// consultés. Rien ne s'affiche s'il n'y a ni l'un ni l'autre.
class BrandResumeSection extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final briefs = ref.watch(briefListControllerProvider).value?.items;
    final draft = briefs
        ?.where((b) => b.status == BriefStatus.DRAFT && b.id != null)
        .firstOrNull;
    final recent = ref.watch(recentlyViewedProvider).value ?? const [];
    if (draft == null && recent.isEmpty) return const SizedBox.shrink();

    final types = ref.watch(productionTypesProvider).value ?? const [];
    String? draftTitle() {
      for (final t in types) {
        if (t.id == draft?.productionTypeId && t.name != null) return t.name;
      }
      return null;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(title: l10n.bhResumeTitle),
          const SizedBox(height: AppSpacing.sm),
          if (draft != null)
            Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => unawaited(
                  context.push(AppRoutes.brandBriefEdit(draft.id!)),
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    minHeight: AppSpacing.minTapTarget,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Row(
                      children: [
                        ExcludeSemantics(
                          child: Icon(
                            Icons.edit_note_rounded,
                            color: context.semantic.accent,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.bhResumeDraft,
                                style: context.text.titleSmall,
                              ),
                              if (draftTitle() != null)
                                Text(
                                  draftTitle()!,
                                  style: context.text.bodyMedium,
                                ),
                            ],
                          ),
                        ),
                        const ExcludeSemantics(
                          child: Icon(Icons.chevron_right),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          if (recent.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            Text(l10n.bhResumeProfiles, style: context.text.labelLarge),
            const SizedBox(height: AppSpacing.sm),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              clipBehavior: Clip.none,
              child: Row(
                children: [
                  for (final (i, creator) in recent.take(10).indexed) ...[
                    if (i > 0) const SizedBox(width: AppSpacing.md),
                    _RecentChip(creator: creator),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _RecentChip extends StatelessWidget {
  const new({required this.creator});

  final CreatorSummaryView creator;

  @override
  Widget build(BuildContext context) {
    final id = creator.id;
    final name = creator.displayName ?? '';
    return PressScale(
      child: InkWell(
        onTap: id == null
            ? null
            : () => unawaited(context.push(AppRoutes.creatorPublic(id))),
        borderRadius: BorderRadius.circular(AppRadii.md),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minWidth: AppSpacing.minTapTarget,
            minHeight: AppSpacing.minTapTarget,
            maxWidth: AppSpacing.xxl * 3,
          ),
          child: Semantics(
            button: true,
            label: name,
            excludeSemantics: true,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                InitialsAvatar(name: name, imageUrl: creator.coverUrl),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.labelMedium,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
