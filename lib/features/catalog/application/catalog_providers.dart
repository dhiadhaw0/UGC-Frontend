import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/features/catalog/data/catalog_repository.dart';
import 'package:yougc_api/yougc_api.dart';

final FutureProvider<List<ProductionTypeView>> productionTypesProvider =
    FutureProvider.autoDispose<List<ProductionTypeView>>(
      (ref) => ref.watch(catalogRepositoryProvider).productionTypes(),
    );

final FutureProvider<List<CampaignSizeView>> campaignSizesProvider =
    FutureProvider.autoDispose<List<CampaignSizeView>>(
      (ref) => ref.watch(catalogRepositoryProvider).campaignSizes(),
    );

final FutureProvider<List<RateRangeView>> rateRangesProvider =
    FutureProvider.autoDispose<List<RateRangeView>>(
      (ref) => ref.watch(catalogRepositoryProvider).rateRanges(),
    );
