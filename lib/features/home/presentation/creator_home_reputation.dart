import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/media_widgets.dart';
import 'package:yougc/design_system/components/photo_widgets.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/enrichment/application/enrichment_providers.dart';
import 'package:yougc/features/enrichment/domain/enrichment_labels.dart';
import 'package:yougc/features/home/application/creator_home_providers.dart';
import 'package:yougc/features/onboarding/application/onboarding_providers.dart';
import 'package:yougc/features/profile/application/profile_providers.dart';
import 'package:yougc/features/reviews/application/public_review_providers.dart';
import 'package:yougc/features/reviews/presentation/public_reviews_section.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

// Sections silencieuses pendant le chargement et en cas d'erreur : ce sont des
// rappels, jamais un blocage. Badges, statistiques, note et vues sont calculés
// par le serveur ; l'écran n'en invente aucun.

/// Taille d'une vignette du portfolio.
const double _thumbSize = 96;

/// Nombre de vignettes du portfolio montrées sur l'accueil.
const int _thumbCount = 6;

/// « Votre réputation » : note, badges, taux de réussite, délai de réponse,
/// vues du profil (seulement si le serveur en donne un, c'est-à-dire au-delà de
/// son seuil de confidentialité) et avancement du profil.
class CreatorReputationCard extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final profile = ref.watch(ownCreatorProfileProvider).value;
    final id = profile?.id;
    if (profile == null || id == null) return const SizedBox.shrink();
    final enrichment = ref.watch(creatorEnrichmentProvider(id)).value;
    final views = ref.watch(creatorHomeProvider).value?.profileViewsLast7Days;
    final onboarding = ref.watch(onboardingProvider).value;

    final stats = enrichment?.stats;
    final badges = [
      for (final b in enrichment?.badges ?? const <CreatorBadge>[])
        if (badgeLabel(l10n, b) != null) b,
    ];
    final total = onboarding?.totalCount ?? 0;
    final percent = total > 0
        ? (onboarding!.doneCount ?? 0) * 100 ~/ total
        : 100;
    final incomplete = onboarding != null && total > 0 && percent < 100;
    final rating = profile.ratingAvg;
    final ratingCount = profile.ratingCount ?? 0;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  InitialsAvatar(name: profile.displayName ?? ''),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Semantics(
                          header: true,
                          child: Text(
                            l10n.chProfileTitle,
                            style: context.text.titleMedium,
                          ),
                        ),
                        if (rating != null && ratingCount > 0)
                          Row(
                            children: [
                              const ExcludeSemantics(
                                child: Icon(
                                  Icons.star_rounded,
                                  color: AppPalette.honey,
                                  size: AppSpacing.lg,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.xs),
                              Text(
                                '${NumberFormat.decimalPatternDigits(locale: locale, decimalDigits: 1).format(rating)} ($ratingCount)',
                                style: context.text.bodyMedium,
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              if (badges.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xs,
                  children: [
                    for (final b in badges)
                      Tooltip(
                        message: badgeHint(l10n, b) ?? '',
                        child: Chip(label: Text(badgeLabel(l10n, b)!)),
                      ),
                  ],
                ),
              ],
              const SizedBox(height: AppSpacing.md),
              if (stats?.successPercent == null &&
                  stats?.avgResponseHours == null)
                Text(
                  l10n.chProfileNoStats,
                  style: context.text.bodySmall?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                )
              else ...[
                if (stats?.successPercent != null)
                  Text(
                    l10n.chProfileSuccess(stats!.successPercent!),
                    style: context.text.bodyMedium,
                  ),
                if (stats?.avgResponseHours != null)
                  Text(
                    l10n.chProfileResponse(stats!.avgResponseHours!),
                    style: context.text.bodyMedium,
                  ),
              ],
              if (views != null) ...[
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    ExcludeSemantics(
                      child: Icon(
                        Icons.visibility_rounded,
                        color: context.semantic.accent,
                        size: AppSpacing.lg,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        l10n.chViews(views),
                        style: context.text.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ],
              if (incomplete) ...[
                const SizedBox(height: AppSpacing.md),
                Text(
                  l10n.chProfileComplete(percent),
                  style: context.text.labelLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                ExcludeSemantics(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadii.pill),
                    child: LinearProgressIndicator(
                      value: percent / 100,
                      minHeight: AppSpacing.sm,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: AppButton(
                    label: l10n.chProfileFinish,
                    variant: AppButtonVariant.secondary,
                    onPressed: () =>
                        unawaited(context.push(AppRoutes.creatorProfile)),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// « Dernier avis reçu » : l'avis le plus récent avec, si le serveur l'autorise
/// (`canReply`), le bouton « Répondre » (même carte que sur le profil public).
class CreatorLastReviewSection extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final id = ref.watch(ownCreatorProfileProvider).value?.id;
    if (id == null) return const SizedBox.shrink();
    final reviews = ref.watch(creatorReviewsProvider(id)).value?.items;
    if (reviews == null || reviews.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(title: l10n.chLastReview),
          const SizedBox(height: AppSpacing.sm),
          PublicReviewCard(review: reviews.first),
        ],
      ),
    );
  }
}

/// Portfolio en tête de l'accueil : les premières vignettes et « Ajouter un
/// projet ». Sans projet, une invitation à montrer son travail.
class CreatorPortfolioStrip extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final profile = ref.watch(ownCreatorProfileProvider).value;
    if (profile == null) return const SizedBox.shrink();
    final items = [
      for (final p in profile.portfolio ?? const <PortfolioItemView>[])
        if ((p.mediaUrl ?? '').isNotEmpty) p,
    ];
    void open() => unawaited(context.push(AppRoutes.creatorPortfolio));

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(title: l10n.chPortfolioTitle),
          const SizedBox(height: AppSpacing.sm),
          if (items.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(l10n.chPortfolioEmpty, style: context.text.bodyMedium),
                    const SizedBox(height: AppSpacing.md),
                    AppButton(
                      label: l10n.chPortfolioAdd,
                      icon: Icons.add_rounded,
                      onPressed: open,
                    ),
                  ],
                ),
              ),
            )
          else ...[
            SizedBox(
              height: _thumbSize,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: items.length > _thumbCount
                    ? _thumbCount
                    : items.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(width: AppSpacing.sm),
                itemBuilder: (context, i) => SizedBox.square(
                  dimension: _thumbSize,
                  child: MediaThumbnail(
                    url: items[i].mediaUrl!,
                    type: items[i].mediaType ?? MediaType.IMAGE,
                    semanticLabel: items[i].title ?? l10n.chPortfolioTitle,
                    onTap: open,
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: AppButton(
                label: l10n.chPortfolioAdd,
                icon: Icons.add_rounded,
                variant: AppButtonVariant.secondary,
                onPressed: open,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
