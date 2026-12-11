import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/async/action_state.dart';
import 'package:yougc/features/booking/application/booking_list_controller.dart';
import 'package:yougc/features/booking/application/invitations_provider.dart';
import 'package:yougc/features/booking/data/booking_repository.dart';

/// Actions sur une réservation : réponse à une invitation (créateur) et
/// annulation (marque). Le serveur est la source de vérité : après chaque
/// action — réussie **ou refusée** (invitation expirée, statut déjà changé) —
/// on invalide et on relit.
class BookingActionsController extends ActionNotifier {
  Future<bool> accept(String bookingId, String memberId) => _run(
    bookingId,
    () => ref.read(bookingRepositoryProvider).accept(bookingId, memberId),
  );

  Future<bool> decline(String bookingId, String memberId) => _run(
    bookingId,
    () => ref.read(bookingRepositoryProvider).decline(bookingId, memberId),
  );

  Future<bool> cancel(String bookingId, {String? reason}) => _run(
    bookingId,
    () => ref.read(bookingRepositoryProvider).cancel(bookingId, reason: reason),
  );

  Future<bool> _run(String bookingId, Future<Object?> Function() action) async {
    try {
      return await run(() async {
        await action();
      });
    } finally {
      if (ref.mounted) _refresh(bookingId);
    }
  }

  void _refresh(String bookingId) {
    ref
      ..invalidate(bookingByIdProvider(bookingId))
      ..invalidate(bookingHistoryProvider(bookingId))
      ..invalidate(bookingListProvider)
      ..invalidate(pendingInvitationsProvider);
  }
}

final NotifierProvider<BookingActionsController, ActionState>
bookingActionsProvider =
    NotifierProvider.autoDispose<BookingActionsController, ActionState>(
      BookingActionsController.new,
    );
