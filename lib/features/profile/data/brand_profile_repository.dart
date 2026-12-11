import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc_api/yougc_api.dart';

/// Profil de la marque connectée (`/brands/me`).
class BrandProfileRepository {
  new(this._api);

  final BrandProfileApi _api;

  /// `GET /brands/me` (le client généré le nomme `me2`).
  Future<BrandView> get() => guardApi(() async {
    final response = await _api.me2();
    final view = response.data;
    if (view == null) {
      throw const ApiFailure(
        kind: FailureKind.unknown,
        code: 'INVALID_RESPONSE',
      );
    }
    return view;
  });

  /// `PUT /brands/me` (`update4`).
  Future<BrandView> update(BrandUpdate update) => guardApi(() async {
    final response = await _api.update4(brandUpdate: update);
    final view = response.data;
    if (view == null) {
      throw const ApiFailure(
        kind: FailureKind.unknown,
        code: 'INVALID_RESPONSE',
      );
    }
    return view;
  });
}

final brandProfileRepositoryProvider = Provider<BrandProfileRepository>(
  (ref) => BrandProfileRepository(BrandProfileApi(ref.watch(dioProvider))),
);
