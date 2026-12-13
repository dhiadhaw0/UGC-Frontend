import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/inline_async_view.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/admin/presentation/admin_dialogs.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/reviews/application/public_review_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Avis reçus par un créateur ([ofBrand] faux) ou par une marque ([ofBrand]
/// vrai), page par page, avec la réponse éventuelle. Le bouton « Répondre »
/// n'apparaît que si le serveur l'autorise (`canReply`).
class PublicReviewsSection extends ConsumerWidget {
  const new({required this.ownerId, required this.ofBrand, super.key});

  final String ownerId;
  final bool ofBrand;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final provider = ofBrand
        ? brandReviewsProvider(ownerId)
        : creatorReviewsProvider(ownerId);

    Future<void> loadMore() => ofBrand
        ? ref.read(brandReviewsProvider(ownerId).notifier).fetchMore()
        : ref.read(creatorReviewsProvider(ownerId).notifier).fetchMore();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MarketSectionTitle(l10n.reviewsTitle),
        InlineAsyncView(
          value: ref.watch(provider),
          onRetry: () => ref.invalidate(provider),
          errorMessage: (e) => errorMessageOf(l10n, e),
          isEmpty: (page) => page.items.isEmpty,
          emptyMessage: l10n.reviewsEmpty,
          data: (page) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final review in page.items) PublicReviewCard(review: review),
              if (page.loadMoreFailure != null)
                Text(
                  l10n.reviewsLoadMoreFailed,
                  style: context.text.bodySmall?.copyWith(
                    color: context.colors.error,
                  ),
                ),
              if (page.hasMore)
                AppButton(
                  label: l10n.reviewsLoadMore,
                  variant: AppButtonVariant.text,
                  isLoading: page.isLoadingMore,
                  onPressed: () => unawaited(loadMore()),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class PublicReviewCard extends ConsumerWidget {
  const new({required this.review, super.key});

  final PublicReviewView review;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final rating = review.rating ?? 0;
    final created = review.createdAt;
    final comment = review.comment;
    final reply = review.reply;
    final state = ref.watch(reviewReplyActionsProvider);

    Future<void> answer() async {
      final text = await showReasonDialog(
        context,
        title: l10n.reviewReplyTitle,
        label: l10n.reviewReplyLabel,
        confirmLabel: l10n.reviewReplySend,
        body: l10n.reviewReplyBody,
        requiredMessage: l10n.reviewReplyRequired,
      );
      final id = review.id;
      if (text == null || id == null || !context.mounted) return;
      final messenger = ScaffoldMessenger.of(context);
      final done = await ref
          .read(reviewReplyActionsProvider.notifier)
          .reply(id, text);
      final failure = ref.read(reviewReplyActionsProvider).failure;
      final message = done
          ? l10n.reviewReplied
          : (failure == null ? null : failureMessage(l10n, failure));
      if (message != null) {
        messenger.showSnackBar(SnackBar(content: Text(message)));
      }
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Semantics(
                  label: l10n.reviewStarsLabel(rating),
                  child: ExcludeSemantics(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        for (var i = 1; i <= 5; i++)
                          Icon(
                            i <= rating
                                ? Icons.star_rounded
                                : Icons.star_outline_rounded,
                            color: AppPalette.honey,
                            size: AppSpacing.xl - AppSpacing.xs,
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    review.reviewerName ?? '',
                    style: context.text.titleSmall,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (created != null)
                  Text(
                    shortDate(context, created.toLocal()),
                    style: context.text.bodySmall?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
            if (comment != null && comment.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(comment, style: context.text.bodyMedium),
            ],
            if (reply != null && reply.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.md),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: context.colors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(AppRadii.md),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.reviewReplyHeading,
                        style: context.text.labelLarge,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(reply, style: context.text.bodyMedium),
                    ],
                  ),
                ),
              ),
            ],
            if (review.canReply ?? false) ...[
              const SizedBox(height: AppSpacing.sm),
              AppButton(
                label: l10n.reviewReplyAction,
                variant: AppButtonVariant.text,
                isLoading: state.isSubmitting,
                onPressed: () => unawaited(answer()),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
