import 'package:dio/dio.dart';
import 'package:yougc/core/errors/api_failure.dart';

/// Convertit toute erreur Dio en [ApiFailure] (stockée dans `DioException.error`).
///
/// Placé **après** l'intercepteur d'authentification : celui-ci doit voir la
/// réponse 401 brute. Idempotent (un rejeu passe deux fois ici).
class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.error is ApiFailure) return handler.next(err);
    handler.next(err.copyWith(error: ApiFailure.fromDio(err)));
  }
}
