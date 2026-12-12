import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/features/matching/domain/creator_filters.dart';
import 'package:yougc_api/yougc_api.dart';

/// Recherche de créateurs vérifiés (`GET /creators`, rôles BRAND et ADMIN).
class CreatorSearchRepository {
  new(this._api);

  /// Taille de page demandée.
  static const int pageSize = 20;

  final CreatorProfileApi _api;

  Future<PageChunk<CreatorSummaryView>> search(
    CreatorFilters filters, {
    required int page,
    int size = pageSize,
  }) => guardApi(() async {
    final query = filters.query?.trim();
    final response = await _api.search(
      role: filters.role,
      country: filters.country,
      budgetTier: filters.budgetTier,
      minRate: filters.minRate,
      maxRate: filters.maxRate,
      available: filters.availableOnly ? true : null,
      availableFrom: filters.availableFrom,
      availableTo: filters.availableTo,
      q: query == null || query.isEmpty ? null : query,
      skill: filters.skill,
      language: filters.language,
      sector: filters.sector,
      badge: filters.badge,
      maxTurnaroundDays: filters.maxTurnaroundDays,
      minRating: filters.minRating,
      page: page,
      size: size,
      sort: [filters.sort.param],
    );
    final body = response.data;
    if (body == null) {
      throw const ApiFailure(
        kind: FailureKind.unknown,
        code: 'INVALID_RESPONSE',
      );
    }
    return PageChunk(
      items: body.content ?? const [],
      page: body.page ?? page,
      totalPages: body.totalPages ?? 0,
      totalElements: body.totalElements ?? 0,
    );
  });
}

final creatorSearchRepositoryProvider = Provider<CreatorSearchRepository>(
  (ref) => CreatorSearchRepository(CreatorProfileApi(ref.watch(dioProvider))),
);
