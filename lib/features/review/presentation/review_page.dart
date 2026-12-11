import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/inline_async_view.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/auth/application/current_user.dart';
import 'package:yougc/features/booking/data/booking_repository.dart';
import 'package:yougc/features/review/application/review_controllers.dart';
import 'package:yougc/features/review/application/review_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Avis croisés après `COMPLETED` : la marque note chaque créateur de l'équipe,
/// chaque créateur note la marque. Les avis déjà donnés ou reçus se relisent
/// (`GET /bookings/{id}/reviews`) ; le serveur garde le dernier mot
/// (`409 REVIEW_ALREADY_POSTED`).
class ReviewPage extends ConsumerWidget {
  const new({required this.bookingId, super.key});

  final String bookingId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final booking = ref.watch(bookingByIdProvider(bookingId));
    final role = ref.watch(currentRoleProvider) ?? AppRole.brand;
    final myId = ref.watch(currentUserIdProvider);
    final reviews = ref.watch(bookingReviewsProvider(bookingId));
    final written = [
      for (final r in reviews.value ?? const <ReviewView>[])
        if (r.reviewerId != null && r.reviewerId == myId) r,
    ];
    final received = [
      for (final r in reviews.value ?? const <ReviewView>[])
        if (r.revieweeId != null && r.revieweeId == myId) r,
    ];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.reviewTitle)),
      body: AsyncValueView<BookingView>(
        value: booking,
        onRetry: () => ref.invalidate(bookingByIdProvider(bookingId)),
        errorMessage: (e) =>
            e is ApiFailure ? failureMessage(l10n, e) : l10n.errorUnexpected,
        data: (view) {
          final targets = role == AppRole.brand
              ? [
                  for (final m in view.members ?? const <BookingMemberView>[])
                    if (m.inviteStatus == MemberInviteStatus.ACCEPTED &&
                        m.replacedByMemberId == null &&
                        m.creatorId != null)
                      (
                        bookingId: bookingId,
                        creatorId: m.creatorId,
                        name: m.displayName ?? '',
                      ),
                ]
              : [
                  (
                    bookingId: bookingId,
                    creatorId: null,
                    name: l10n.reviewBrand,
                  ),
                ];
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
                      Text(
                        role == AppRole.brand
                            ? l10n.reviewBrandIntro
                            : l10n.reviewCreatorIntro,
                        style: context.text.bodyLarge,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      InlineAsyncView<List<ReviewView>>(
                        value: reviews,
                        onRetry: () =>
                            ref.invalidate(bookingReviewsProvider(bookingId)),
                        errorMessage: (e) => errorMessageOf(l10n, e),
                        data: (_) => _ReviewsSummary(
                          written: written,
                          received: received,
                        ),
                      ),
                      for (final t in targets)
                        _ReviewCard(
                          key: ValueKey(t.creatorId ?? 'brand'),
                          target: (
                            bookingId: t.bookingId,
                            creatorId: t.creatorId,
                          ),
                          name: t.name,
                          // Un créateur ne note que la marque : s'il l'a déjà
                          // fait, la carte le dit. Côté marque, les avis ne
                          // portent pas le profil noté : le serveur tranche.
                          alreadyPosted:
                              role != AppRole.brand && written.isNotEmpty,
                        ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Avis donnés et reçus sur cette réservation (note et commentaire).
class _ReviewsSummary extends StatelessWidget {
  const new({required this.written, required this.received});

  final List<ReviewView> written;
  final List<ReviewView> received;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (written.isEmpty && received.isEmpty) return const SizedBox.shrink();
    Widget section(String title, List<ReviewView> list) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: context.text.titleMedium),
        const SizedBox(height: AppSpacing.xs),
        for (final r in list)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Text(
              (r.comment ?? '').isEmpty
                  ? l10n.reviewsRating(r.rating ?? 0)
                  : '${l10n.reviewsRating(r.rating ?? 0)} — ${r.comment}',
            ),
          ),
      ],
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (written.isNotEmpty) section(l10n.reviewsGivenTitle, written),
          if (received.isNotEmpty) section(l10n.reviewsReceivedTitle, received),
        ],
      ),
    );
  }
}

class _ReviewCard extends ConsumerStatefulWidget {
  const new({
    required this.target,
    required this.name,
    this.alreadyPosted = false,
    super.key,
  });

  final ReviewTarget target;
  final String name;

  /// Le serveur dit déjà que cet avis existe.
  final bool alreadyPosted;

  @override
  ConsumerState<_ReviewCard> createState() => _ReviewCardState();
}

class _ReviewCardState extends ConsumerState<_ReviewCard> {
  final _comment = TextEditingController();
  int _rating = 0;
  bool _missingRating = false;

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (_rating == 0) {
      setState(() => _missingRating = true);
      return;
    }
    await ref
        .read(postReviewProvider(widget.target).notifier)
        .post(rating: _rating, comment: _comment.text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(postReviewProvider(widget.target));
    final already =
        widget.alreadyPosted || state.failure?.code == 'REVIEW_ALREADY_POSTED';
    final done = state.succeeded || already;

    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(widget.name, style: context.text.titleMedium),
            const SizedBox(height: AppSpacing.sm),
            if (done)
              Row(
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    color: context.colors.primary,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(already ? l10n.reviewAlready : l10n.reviewDone),
                  ),
                ],
              )
            else ...[
              Row(
                children: [
                  for (var star = 1; star <= 5; star++)
                    IconButton(
                      tooltip: l10n.reviewStars(star),
                      isSelected: star <= _rating,
                      icon: const Icon(Icons.star_border),
                      selectedIcon: const Icon(Icons.star),
                      onPressed: state.isSubmitting
                          ? null
                          : () => setState(() {
                              _rating = star;
                              _missingRating = false;
                            }),
                    ),
                ],
              ),
              if (_missingRating)
                Text(
                  l10n.reviewRatingRequired,
                  style: context.text.bodyMedium?.copyWith(
                    color: context.colors.error,
                  ),
                ),
              const SizedBox(height: AppSpacing.sm),
              AppTextField(
                label: l10n.reviewComment,
                controller: _comment,
                maxLines: 3,
                maxLength: 2000,
              ),
              const SizedBox(height: AppSpacing.sm),
              FailureBanner(failure: state.failure),
              AppButton(
                label: l10n.reviewSend,
                expand: true,
                isLoading: state.isSubmitting,
                onPressed: () => unawaited(_send()),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
