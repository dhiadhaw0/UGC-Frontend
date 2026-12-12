import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/async/action_state.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/core/pagination/paged_notifier.dart';
import 'package:yougc/features/collections/data/collections_repository.dart';
import 'package:yougc_api/yougc_api.dart';

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore_for_file: specify_nonobvious_property_types

/// Identifiants des créateurs favoris (pour afficher le cœur sans relire
/// chaque profil).
final FutureProvider<Set<String>> favoriteIdsProvider =
    FutureProvider.autoDispose<Set<String>>(
      (ref) => ref.watch(collectionsRepositoryProvider).favoriteIds(),
    );

final FutureProvider<List<CreatorListView>> myCreatorListsProvider =
    FutureProvider.autoDispose<List<CreatorListView>>(
      (ref) => ref.watch(collectionsRepositoryProvider).lists(),
    );

final FutureProvider<List<CreatorSummaryView>> recentlyViewedProvider =
    FutureProvider.autoDispose<List<CreatorSummaryView>>(
      (ref) => ref.watch(collectionsRepositoryProvider).recentlyViewed(),
    );

final FutureProvider<List<CreatorSummaryView>> recommendedCreatorsProvider =
    FutureProvider.autoDispose<List<CreatorSummaryView>>(
      (ref) => ref.watch(collectionsRepositoryProvider).recommended(),
    );

/// Mes favoris, page par page.
class FavoriteCreatorsController extends PagedNotifier<CreatorSummaryView> {
  @override
  Future<PageChunk<CreatorSummaryView>> load(int page) =>
      ref.read(collectionsRepositoryProvider).favorites(page);

  @override
  String? idOf(CreatorSummaryView item) => item.id;
}

final favoriteCreatorsProvider =
    AsyncNotifierProvider.autoDispose<
      FavoriteCreatorsController,
      Paged<CreatorSummaryView>
    >(FavoriteCreatorsController.new);

/// Créateurs d'une de mes listes, page par page.
class ListCreatorsController extends PagedNotifier<CreatorSummaryView> {
  new(this.listId);

  final String listId;

  @override
  Future<PageChunk<CreatorSummaryView>> load(int page) =>
      ref.read(collectionsRepositoryProvider).listCreators(listId, page);

  @override
  String? idOf(CreatorSummaryView item) => item.id;
}

final listCreatorsProvider = AsyncNotifierProvider.autoDispose
    .family<ListCreatorsController, Paged<CreatorSummaryView>, String>(
      ListCreatorsController.new,
    );

/// Note la consultation d'un profil (les 20 derniers sont gardés par le
/// serveur). Un échec est sans importance pour l'utilisateur : on l'ignore.
final recordViewProvider = FutureProvider.autoDispose.family<void, String>((
  ref,
  creatorId,
) async {
  try {
    await ref.read(collectionsRepositoryProvider).recordView(creatorId);
    ref.invalidate(recentlyViewedProvider);
  } on Object {
    // pas de « récemment vus » cette fois : rien à montrer
  }
});

/// Actions de la marque sur ses favoris et ses listes. Après **chaque**
/// action, réussie ou refusée, on relit le serveur (il tranche).
class CollectionsActions extends ActionNotifier {
  Future<bool> _act(
    Future<void> Function(CollectionsRepository r) call, {
    bool favorites = false,
    bool lists = false,
  }) => run(() async {
    try {
      await call(ref.read(collectionsRepositoryProvider));
    } finally {
      if (favorites) {
        ref
          ..invalidate(favoriteIdsProvider)
          ..invalidate(favoriteCreatorsProvider)
          ..invalidate(recommendedCreatorsProvider);
      }
      if (lists) {
        ref
          ..invalidate(myCreatorListsProvider)
          ..invalidate(listCreatorsProvider);
      }
    }
  });

  /// Remet l'état à zéro à l'ouverture d'un écran (état partagé).
  void reset() => state = const ActionState();

  Future<bool> setFavorite(String creatorId, {required bool favorite}) => _act(
    (r) => favorite ? r.addFavorite(creatorId) : r.removeFavorite(creatorId),
    favorites: true,
  );

  Future<bool> createList(String name) =>
      _act((r) => r.createList(name), lists: true);

  Future<bool> renameList(String listId, String name) =>
      _act((r) => r.renameList(listId, name), lists: true);

  Future<bool> deleteList(String listId) =>
      _act((r) => r.deleteList(listId), lists: true);

  Future<bool> addToList(String listId, String creatorId) =>
      _act((r) => r.addToList(listId, creatorId), lists: true);

  Future<bool> removeFromList(String listId, String creatorId) =>
      _act((r) => r.removeFromList(listId, creatorId), lists: true);
}

final NotifierProvider<CollectionsActions, ActionState>
collectionsActionsProvider =
    NotifierProvider.autoDispose<CollectionsActions, ActionState>(
      CollectionsActions.new,
    );
