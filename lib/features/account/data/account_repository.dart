import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc_api/yougc_api.dart';

/// Compte de l'utilisateur connecté : informations, export de ses données
/// (droit d'accès) et effacement (droit à l'oubli).
class AccountRepository {
  new(this._me, this._privacy, this._dio);

  final MeApi _me;
  final PrivacyApi _privacy;
  final Dio _dio;

  static const _invalid = ApiFailure(
    kind: FailureKind.unknown,
    code: 'INVALID_RESPONSE',
  );

  Future<UserView> me() => guardApi(() async {
    final response = await _me.me();
    return response.data ?? (throw _invalid);
  });

  /// `PUT /me` : prénom, nom, téléphone (le serveur remplace ce qu'on envoie).
  Future<UserView> update({
    String? firstName,
    String? lastName,
    String? phone,
  }) => guardApi(() async {
    final response = await _me.update1(
      updateMeRequest: UpdateMeRequest(
        firstName: firstName,
        lastName: lastName,
        phone: phone,
      ),
    );
    return response.data ?? (throw _invalid);
  });

  /// `GET /me/export` : le JSON tel que le serveur l'envoie (octets bruts, le
  /// client généré le décoderait en objet et le réécrirait).
  Future<Uint8List> exportData() => guardApi(() async {
    final response = await _dio.get<List<int>>(
      '/api/v1/me/export',
      options: Options(responseType: ResponseType.bytes),
    );
    return Uint8List.fromList(response.data ?? (throw _invalid));
  });

  /// `POST /me/erasure` : anonymise le compte. `422
  /// ACCOUNT_HAS_OPEN_OBLIGATIONS` tant qu'un engagement est en cours.
  Future<void> erase(String password) => guardApi(() async {
    await _privacy.erase(erasureRequest: ErasureRequest(password: password));
  });
}

final accountRepositoryProvider = Provider<AccountRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return AccountRepository(MeApi(dio), PrivacyApi(dio), dio);
});
