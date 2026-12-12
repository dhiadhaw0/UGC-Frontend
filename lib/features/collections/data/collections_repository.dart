import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc_api/yougc_api.dart';

/// Favoris, listes de créateurs, récemment vus et recommandations de la marque
/// connectée (`/brands/me/…`). Tout est privé à la marque ; les
/// recommandations viennent du serveur (l'app n'en calcule aucune).
class CollectionsRepository {
  new(this._api);

  final BrandCollectionsApi _api;

  static const _invalid = ApiFailure(
    kind: FailureKind.unknown,
    code: 'INVALID_RESPONSE',
  );

  PageChunk<CreatorSummaryView> _chunk(
    PageResponseCreatorSummaryView body,
    int page,
  ) => PageChunk(
    items: body.content ?? const [],
    page: body.page ?? page,
    totalPages: body.totalPages ?? 0,
    totalElements: body.totalElements ?? 0,
  );

  Future<PageChunk<CreatorSummaryView>> favorites(int page) =>
      guardApi(() async {
        final r = await _api.myFavoriteCreators(page: page);
        return _chunk(r.data ?? (throw _invalid), page);
      });

  Future<Set<String>> favoriteIds() => guardApi(() async {
    final r = await _api.myFavoriteIds();
    return {...?(r.data ?? (throw _invalid)).creatorIds};
  });

  Future<void> addFavorite(String creatorId) =>
      guardApi(() => _api.addFavoriteCreator(creatorId: creatorId));

  Future<void> removeFavorite(String creatorId) =>
      guardApi(() => _api.removeFavoriteCreator(creatorId: creatorId));

  Future<List<CreatorListView>> lists() => guardApi(() async {
    final r = await _api.myCreatorLists();
    return r.data ?? (throw _invalid);
  });

  Future<void> createList(String name) => guardApi(
    () => _api.createCreatorList(
      creatorListRequest: CreatorListRequest(name: name),
    ),
  );

  Future<void> renameList(String listId, String name) => guardApi(
    () => _api.renameCreatorList(
      listId: listId,
      creatorListRequest: CreatorListRequest(name: name),
    ),
  );

  Future<void> deleteList(String listId) =>
      guardApi(() => _api.deleteCreatorList(listId: listId));

  Future<PageChunk<CreatorSummaryView>> listCreators(String listId, int page) =>
      guardApi(() async {
        final r = await _api.creatorsOfList(listId: listId, page: page);
        return _chunk(r.data ?? (throw _invalid), page);
      });

  Future<void> addToList(String listId, String creatorId) => guardApi(
    () => _api.addCreatorToList(listId: listId, creatorId: creatorId),
  );

  Future<void> removeFromList(String listId, String creatorId) => guardApi(
    () => _api.removeCreatorFromList(listId: listId, creatorId: creatorId),
  );

  Future<void> recordView(String creatorId) =>
      guardApi(() => _api.recordCreatorView(creatorId: creatorId));

  Future<List<CreatorSummaryView>> recentlyViewed() => guardApi(() async {
    final r = await _api.recentlyViewedCreators();
    return r.data ?? (throw _invalid);
  });

  Future<List<CreatorSummaryView>> recommended() => guardApi(() async {
    final r = await _api.recommendedCreators();
    return r.data ?? (throw _invalid);
  });
}

final collectionsRepositoryProvider = Provider<CollectionsRepository>(
  (ref) => CollectionsRepository(BrandCollectionsApi(ref.watch(dioProvider))),
);
