import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/auth/application/current_user.dart';
import 'package:yougc/features/booking/application/booking_list_controller.dart';
import 'package:yougc/features/booking/domain/booking_labels.dart';
import 'package:yougc/features/booking/presentation/booking_card.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Mes réservations (marque) ou mes missions (créateur) : une liste filtrable
/// par statut, la même pour les deux rôles — le serveur limite déjà la liste
/// à l'utilisateur.
class BookingsPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<BookingsPage> createState() => _BookingsPageState();
}

class _BookingsPageState extends ConsumerState<BookingsPage> {
  BookingStatus? _status;

  static const List<BookingStatus> _filters = [
    BookingStatus.PENDING,
    BookingStatus.CONFIRMED,
    BookingStatus.IN_PROGRESS,
    BookingStatus.DELIVERED,
    BookingStatus.COMPLETED,
    BookingStatus.DISPUTED,
    BookingStatus.CANCELLED,
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final role = ref.watch(currentRoleProvider);
    final isCreator = role == AppRole.creator;
    final list = ref.watch(bookingListProvider(_status));

    return Column(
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
                  Row(
                    children: [
                      Expanded(
                        child: Semantics(
                          header: true,
                          child: Text(
                            isCreator ? l10n.missionsTitle : l10n.bookingsTitle,
                            style: context.text.headlineSmall,
                          ),
                        ),
                      ),
                      if (isCreator)
                        AppButton(
                          label: l10n.invitationsTitle,
                          icon: Icons.mail_outline,
                          variant: AppButtonVariant.secondary,
                          onPressed: () =>
                              context.push(AppRoutes.creatorInvitations),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _FilterChip(
                          label: l10n.bookingsFilterAll,
                          selected: _status == null,
                          onSelected: () => setState(() => _status = null),
                        ),
                        for (final s in _filters)
                          _FilterChip(
                            label: bookingStatusLabel(l10n, s),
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
          child: AsyncValueView<Paged<BookingSummaryView>>(
            value: list,
            onRetry: () => ref.invalidate(bookingListProvider),
            errorMessage: (e) => e is ApiFailure
                ? failureMessage(l10n, e)
                : l10n.errorUnexpected,
            isEmpty: (page) => page.items.isEmpty,
            empty: EmptyView(
              title: l10n.bookingsEmpty,
              message: _status != null
                  ? l10n.bookingsEmptyFiltered
                  : (isCreator
                        ? l10n.bookingsEmptyCreator
                        : l10n.bookingsEmptyBrand),
              icon: Icons.event_note_outlined,
            ),
            data: (page) => _List(
              page: page,
              status: _status,
              detailRoute: isCreator
                  ? AppRoutes.creatorBooking
                  : AppRoutes.brandBooking,
            ),
          ),
        ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  const new({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: AppSpacing.sm),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onSelected(),
      ),
    );
  }
}

class _List extends ConsumerWidget {
  const new({
    required this.page,
    required this.status,
    required this.detailRoute,
  });

  final Paged<BookingSummaryView> page;
  final BookingStatus? status;
  final String Function(String id) detailRoute;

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
                for (final (index, booking) in page.items.indexed)
                  if (booking.id != null)
                    Reveal(
                      index: index,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        child: BookingCard(
                          booking: booking,
                          route: detailRoute(booking.id!),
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
                            .read(bookingListProvider(status).notifier)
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
