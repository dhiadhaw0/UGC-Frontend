import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/pagination/paged.dart';

/// Base d'une liste paginée côté serveur : la page 0 se charge au `build`, la
/// suivante à la demande (`fetchMore`). Pas de doublon (par [idOf]) ; un
/// échec conserve la liste déjà affichée et propose « Réessayer ».
abstract class PagedNotifier<T> extends AsyncNotifier<Paged<T>> {
  /// Charge la page [page] (numérotée depuis 0).
  Future<PageChunk<T>> load(int page);

  /// Identifiant stable d'un élément (pour écarter les doublons).
  String? idOf(T item);

  @override
  Future<Paged<T>> build() async {
    final chunk = await load(0);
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
      final chunk = await load(current.page + 1);
      if (!ref.mounted) return;
      final known = {for (final i in current.items) idOf(i)};
      state = AsyncData(
        current.copyWith(
          items: [
            ...current.items,
            for (final i in chunk.items)
              if (!known.contains(idOf(i))) i,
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
