import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/inline_async_view.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/auth/application/current_user.dart';
import 'package:yougc/features/brand_public/application/brand_public_providers.dart';
import 'package:yougc/features/marketplace/domain/marketplace_labels.dart';
import 'package:yougc/features/marketplace/presentation/brand_jobs_page.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/features/reviews/presentation/public_reviews_section.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Page publique d'une marque (`/brands/:id`) : identité, chiffres du serveur
/// (missions, délai de paiement), historique des missions et avis reçus des
/// créateurs. Rien n'est calculé ici.
class BrandPublicPage extends ConsumerWidget {
  const new({required this.brandId, super.key});

  final String brandId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.brandPublicTitle)),
      body: AsyncValueView<BrandPublicView>(
        value: ref.watch(brandPublicProvider(brandId)),
        onRetry: () => ref.invalidate(brandPublicProvider(brandId)),
        errorMessage: (e) => isNotFoundFailure(e)
            ? l10n.brandPublicNotFound
            : errorMessageOf(l10n, e),
        data: (brand) => _Body(brandId: brandId, brand: brand),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const new({required this.brandId, required this.brand});

  final String brandId;
  final BrandPublicView brand;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final subtitle = [
      if (brand.industry != null && brand.industry!.isNotEmpty) brand.industry!,
      if (brand.location != null && brand.location!.isNotEmpty) brand.location!,
    ].join(' · ');
    final website = brand.website;
    final description = brand.description;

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
                Reveal(
                  child: ProfileHeader(
                    name: brand.companyName ?? '',
                    subtitle: subtitle.isEmpty ? null : subtitle,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Reveal(index: 1, child: _Figures(brand: brand)),
                if (description != null && description.isNotEmpty) ...[
                  MarketSectionTitle(l10n.creatorPublicAbout),
                  Text(description, style: context.text.bodyLarge),
                ],
                if (website != null &&
                    (website.startsWith('https://') ||
                        website.startsWith('http://'))) ...[
                  const SizedBox(height: AppSpacing.md),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: AppButton(
                      label: l10n.creatorPublicWebsite,
                      icon: Icons.open_in_new,
                      variant: AppButtonVariant.text,
                      onPressed: () => unawaited(
                        launchUrl(
                          Uri.parse(website),
                          mode: LaunchMode.externalApplication,
                        ),
                      ),
                    ),
                  ),
                ],
                _Jobs(brandId: brandId),
                PublicReviewsSection(ownerId: brandId, ofBrand: true),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Figures extends StatelessWidget {
  const new({required this.brand});

  final BrandPublicView brand;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final stats = brand.stats;
    final count = brand.ratingCount ?? 0;
    final rating = brand.ratingAvg;
    final hours = stats?.avgPaymentHours;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  count > 0 ? Icons.star_rounded : Icons.star_outline_rounded,
                  color: AppPalette.honey,
                ),
                const SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: Text(
                    count > 0 && rating != null
                        ? l10n.creatorsRatingValue(
                            rating.toStringAsFixed(1),
                            count,
                          )
                        : l10n.creatorsNoRating,
                  ),
                ),
              ],
            ),
            if (stats != null) ...[
              const SizedBox(height: AppSpacing.md),
              Text(l10n.brandPublicStats, style: context.text.titleSmall),
              const SizedBox(height: AppSpacing.xs),
              Text(l10n.brandPublicPublishedJobs(stats.publishedJobs ?? 0)),
              Text(l10n.brandPublicFilledJobs(stats.filledJobs ?? 0)),
              Text(l10n.brandPublicCompleted(stats.completedBookings ?? 0)),
              const SizedBox(height: AppSpacing.xs),
              Text(
                hours == null
                    ? l10n.brandPublicNoPayment
                    : l10n.brandPublicPaymentDelay(hours),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Jobs extends ConsumerWidget {
  const new({required this.brandId});

  final String brandId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final provider = brandPublicJobsProvider(brandId);
    final isCreator = ref.watch(currentRoleProvider) == AppRole.creator;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MarketSectionTitle(l10n.brandPublicJobs),
        InlineAsyncView(
          value: ref.watch(provider),
          onRetry: () => ref.invalidate(provider),
          errorMessage: (e) => errorMessageOf(l10n, e),
          isEmpty: (page) => page.items.isEmpty,
          emptyMessage: l10n.brandPublicJobsEmpty,
          data: (page) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final job in page.items)
                MarketCard(
                  title: job.title ?? '',
                  badge: StatusBadge(
                    label: jobStatusLabel(
                      l10n,
                      job.status ?? JobStatus.unknownDefaultOpenApi,
                    ),
                    tone: jobStatusTone(
                      job.status ?? JobStatus.unknownDefaultOpenApi,
                    ),
                  ),
                  // le nom de la marque est déjà dans l'en-tête de la page
                  details: [
                    for (final d in jobCardDetails(context, job))
                      if (d != job.brandName) d,
                  ],
                  onTap: isCreator && job.id != null
                      ? () => unawaited(
                          context.push(AppRoutes.creatorJob(job.id!)),
                        )
                      : null,
                ),
              if (page.loadMoreFailure != null)
                Text(
                  l10n.reviewsLoadMoreFailed,
                  style: context.text.bodySmall?.copyWith(
                    color: context.colors.error,
                  ),
                ),
              if (page.hasMore)
                AppButton(
                  label: l10n.brandPublicJobsMore,
                  variant: AppButtonVariant.text,
                  isLoading: page.isLoadingMore,
                  onPressed: () =>
                      unawaited(ref.read(provider.notifier).fetchMore()),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
