import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc_api/yougc_api.dart';

/// Référentiel en lecture seule : types de production, tailles de campagne,
/// fourchettes de tarifs.
class CatalogRepository {
  new(this._api);

  final CatalogApi _api;

  Future<List<ProductionTypeView>> productionTypes() => guardApi(() async {
    final response = await _api.productionTypes();
    return response.data ?? const <ProductionTypeView>[];
  });

  Future<List<CampaignSizeView>> campaignSizes() => guardApi(() async {
    final response = await _api.campaignSizes();
    return response.data ?? const <CampaignSizeView>[];
  });

  /// `GET /rate-ranges` (`rateRanges1`).
  Future<List<RateRangeView>> rateRanges() => guardApi(() async {
    final response = await _api.rateRanges1();
    return response.data ?? const <RateRangeView>[];
  });
}

final catalogRepositoryProvider = Provider<CatalogRepository>(
  (ref) => CatalogRepository(CatalogApi(ref.watch(dioProvider))),
);
