import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/features/matching/data/creator_search_repository.dart';
import 'package:yougc/features/matching/domain/creator_filters.dart';
import 'package:yougc_api/yougc_api.dart';

/// Critères courants de la recherche.
class CreatorFiltersNotifier extends Notifier<CreatorFilters> {
  @override
  CreatorFilters build() => const CreatorFilters();

  /// Remplace tous les critères.
  // ignore: use_setters_to_change_properties, rien à expliquer de plus.
  void set(CreatorFilters filters) => state = filters;

  void setQuery(String? query) => state = state.copyWith(query: query);

  void reset() => state = CreatorFilters(query: state.query);
}

final NotifierProvider<CreatorFiltersNotifier, CreatorFilters>
creatorFiltersProvider =
    NotifierProvider.autoDispose<CreatorFiltersNotifier, CreatorFilters>(
      CreatorFiltersNotifier.new,
    );

/// Résultats paginés. Un changement de critères relance depuis la page 0 ;
/// [fetchMore] ajoute la page suivante.
class CreatorSearchController extends AsyncNotifier<Paged<CreatorSummaryView>> {
  @override
  Future<Paged<CreatorSummaryView>> build() async {
    final filters = ref.watch(creatorFiltersProvider);
    final chunk = await ref
        .read(creatorSearchRepositoryProvider)
        .search(filters, page: 0);
    return Paged(
      items: chunk.items,
      page: chunk.page,
      totalPages: chunk.totalPages,
      totalElements: chunk.totalElements,
    );
  }

  /// Charge la page suivante. Sans effet s'il n'y en a plus ou si un
  /// chargement est déjà en cours (pas de doublon). Un échec garde la liste
  /// affichée et expose [Paged.loadMoreFailure].
  Future<void> fetchMore() async {
    final current = state.value;
    if (current == null || !current.hasMore || current.isLoadingMore) return;

    final filters = ref.read(creatorFiltersProvider);
    state = AsyncData(
      current.copyWith(isLoadingMore: true, clearFailure: true),
    );
    try {
      final chunk = await ref
          .read(creatorSearchRepositoryProvider)
          .search(filters, page: current.page + 1);
      if (!ref.mounted || ref.read(creatorFiltersProvider) != filters) {
        return; // critères changés pendant l'appel : la reconstruction gagne
      }
      final known = {for (final c in current.items) c.id};
      state = AsyncData(
        current.copyWith(
          items: [
            ...current.items,
            for (final c in chunk.items)
              if (!known.contains(c.id)) c,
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

final AsyncNotifierProvider<CreatorSearchController, Paged<CreatorSummaryView>>
creatorSearchControllerProvider =
    AsyncNotifierProvider.autoDispose<
      CreatorSearchController,
      Paged<CreatorSummaryView>
    >(CreatorSearchController.new);
