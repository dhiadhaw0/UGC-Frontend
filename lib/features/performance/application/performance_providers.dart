import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/features/performance/data/performance_repository.dart';
import 'package:yougc_api/yougc_api.dart';

/// Performance de la marque connectée. `autoDispose` : disparaît à la déconnexion.
final FutureProvider<BrandPerformanceView> brandPerformanceProvider =
    FutureProvider.autoDispose<BrandPerformanceView>(
      (ref) => ref.watch(performanceRepositoryProvider).brand(),
    );

/// Performance du créateur connecté.
final FutureProvider<CreatorPerformanceView> creatorPerformanceProvider =
    FutureProvider.autoDispose<CreatorPerformanceView>(
      (ref) => ref.watch(performanceRepositoryProvider).creator(),
    );
