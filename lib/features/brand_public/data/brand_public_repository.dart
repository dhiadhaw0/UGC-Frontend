import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc_api/yougc_api.dart';

/// Page publique d'une marque (`/brands/{id}/public`, `/brands/{id}/jobs`).
/// La note et les chiffres (missions, délai de paiement) viennent du serveur.
class BrandPublicRepository {
  new(this._api);

  final BrandPublicPageApi _api;

  static const _invalid = ApiFailure(
    kind: FailureKind.unknown,
    code: 'INVALID_RESPONSE',
  );

  Future<BrandPublicView> page(String brandId) => guardApi(() async {
    final r = await _api.brandPublicPage(brandId: brandId);
    return r.data ?? (throw _invalid);
  });

  Future<PageChunk<JobView>> jobs(String brandId, int page) =>
      guardApi(() async {
        final r = await _api.brandPublicJobs(brandId: brandId, page: page);
        final b = r.data ?? (throw _invalid);
        return PageChunk(
          items: b.content ?? const [],
          page: b.page ?? page,
          totalPages: b.totalPages ?? 0,
          totalElements: b.totalElements ?? 0,
        );
      });
}

final brandPublicRepositoryProvider = Provider<BrandPublicRepository>(
  (ref) => BrandPublicRepository(BrandPublicPageApi(ref.watch(dioProvider))),
);
