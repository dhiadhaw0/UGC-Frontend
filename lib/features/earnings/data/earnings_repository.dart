import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc_api/yougc_api.dart';

/// Gains du créateur (`GET /creators/me/earnings`) : totaux par devise et parts
/// paginées. L'app n'additionne rien : elle affiche ce que le serveur calcule.
class EarningsRepository {
  new(this._api);

  final CreatorProfileApi _api;

  /// Totaux par devise (une seule ligne par devise : jamais de somme entre
  /// devises). Ne lit qu'un élément de la liste : seuls les totaux comptent.
  Future<List<EarningsTotal>> totals() => guardApi(() async {
    final response = await _api.myEarnings(size: 1);
    return response.data?.totals ?? const [];
  });

  /// Une page de parts, les plus récentes d'abord (tri du serveur).
  Future<PageChunk<EarningItem>> items({int page = 0}) => guardApi(() async {
    final response = await _api.myEarnings(page: page);
    final items = response.data?.items;
    return PageChunk(
      items: items?.content ?? const [],
      page: items?.page ?? page,
      totalPages: items?.totalPages ?? 0,
      totalElements: items?.totalElements ?? 0,
    );
  });
}

final earningsRepositoryProvider = Provider<EarningsRepository>(
  (ref) => EarningsRepository(CreatorProfileApi(ref.watch(dioProvider))),
);
