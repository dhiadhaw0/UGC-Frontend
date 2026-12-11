import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/features/booking/data/booking_repository.dart';
import 'package:yougc_api/yougc_api.dart';

/// Mes réservations, filtrées par statut (`null` : toutes). Le serveur limite
/// déjà la liste à l'utilisateur (marque : les siennes ; créateur : celles où
/// il est membre). La page suivante se charge à la demande.
class BookingListController extends AsyncNotifier<Paged<BookingSummaryView>> {
  new(this.status);

  final BookingStatus? status;

  @override
  Future<Paged<BookingSummaryView>> build() async {
    final chunk = await ref
        .read(bookingRepositoryProvider)
        .list(status: status);
    return Paged(
      items: chunk.items,
      page: chunk.page,
      totalPages: chunk.totalPages,
      totalElements: chunk.totalElements,
    );
  }

  Future<void> fetchMore() async {
    final current = state.value;
    if (current == null || !current.hasMore || current.isLoadingMore) return;
    state = AsyncData(
      current.copyWith(isLoadingMore: true, clearFailure: true),
    );
    try {
      final chunk = await ref
          .read(bookingRepositoryProvider)
          .list(status: status, page: current.page + 1);
      if (!ref.mounted) return;
      final known = {for (final b in current.items) b.id};
      state = AsyncData(
        current.copyWith(
          items: [
            ...current.items,
            for (final b in chunk.items)
              if (!known.contains(b.id)) b,
          ],
          page: chunk.page,
          totalPages: chunk.totalPages,
          totalElements: chunk.totalElements,
          isLoadingMore: false,
          clearFailure: true,
        ),
      );
    } on ApiFailure catch (failure) {
      if (!ref.mounted) return;
      state = AsyncData(
        current.copyWith(isLoadingMore: false, loadMoreFailure: failure),
      );
    }
  }
}

// Le type d'un provider `family` n'est pas exporté : on le laisse inféré.
// ignore: specify_nonobvious_property_types
final bookingListProvider = AsyncNotifierProvider.autoDispose
    .family<BookingListController, Paged<BookingSummaryView>, BookingStatus?>(
      BookingListController.new,
    );
