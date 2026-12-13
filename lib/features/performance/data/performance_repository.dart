import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc_api/yougc_api.dart';

/// Tableaux de bord de performance (`GET /brands/me/performance` et
/// `GET /creators/me/performance`). Lecture seule : l'app n'additionne, ne
/// compare et ne calcule rien, elle affiche ce que le serveur fournit.
class PerformanceRepository {
  new(this._api);

  final PerformanceApi _api;

  Future<BrandPerformanceView> brand() => guardApi(() async {
    final response = await _api.brandPerformance();
    return response.data ?? BrandPerformanceView();
  });

  Future<CreatorPerformanceView> creator() => guardApi(() async {
    final response = await _api.creatorPerformance();
    return response.data ?? CreatorPerformanceView();
  });
}

final performanceRepositoryProvider = Provider<PerformanceRepository>(
  (ref) => PerformanceRepository(PerformanceApi(ref.watch(dioProvider))),
);
