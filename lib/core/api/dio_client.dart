import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/auth_interceptor.dart';
import 'package:yougc/core/api/date_query_interceptor.dart';
import 'package:yougc/core/api/error_interceptor.dart';
import 'package:yougc/core/auth/auth_result.dart';
import 'package:yougc/core/auth/session_signals.dart';
import 'package:yougc/core/auth/token_store.dart';
import 'package:yougc/core/config/app_config.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc_api/yougc_api.dart';

/// Adaptateur HTTP. `null` en production (adaptateur par défaut de Dio) ;
/// les tests y branchent un faux serveur.
final httpAdapterProvider = Provider<HttpClientAdapter?>((ref) => null);

Dio _newDio(AppConfig config, HttpClientAdapter? adapter) {
  final dio = Dio(
    BaseOptions(
      // Le client généré porte déjà `/api/v1` dans ses chemins : on vise l'origine.
      baseUrl: config.serverOrigin,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
      headers: const {'Accept': 'application/json'},
    ),
  );
  if (adapter != null) dio.httpClientAdapter = adapter;
  return dio;
}

/// Client sans authentification : sert uniquement au rafraîchissement du jeton.
///
/// Aucun journal de requête : un jeton, un e-mail ou une adresse ne doivent
/// jamais finir dans les logs.
final bareDioProvider = Provider<Dio>((ref) {
  return _newDio(ref.watch(appConfigProvider), ref.watch(httpAdapterProvider))
    ..interceptors.add(ErrorInterceptor());
});

/// Client HTTP de l'application : jeton Bearer, rafraîchissement unique sur
/// 401, erreurs RFC 7807 converties en [ApiFailure].
final dioProvider = Provider<Dio>((ref) {
  final dio = _newDio(
    ref.watch(appConfigProvider),
    ref.watch(httpAdapterProvider),
  );
  final bare = ref.watch(bareDioProvider);
  final signals = ref.watch(sessionSignalsProvider);

  dio.interceptors.addAll([
    DateQueryInterceptor(),
    AuthInterceptor(
      tokens: ref.watch(tokenStoreProvider),
      dio: dio,
      refresher: (refreshToken) => guardApi(() async {
        final response = await AuthApi(
          bare,
        ).refresh(refreshRequest: RefreshRequest(refreshToken: refreshToken));
        return AuthResult.fromResponse(response.data);
      }),
      onRefreshed: (result) => signals.onRefreshed?.call(result),
      onSessionExpired: () => signals.onExpired?.call(),
    ),
    ErrorInterceptor(),
  ]);
  return dio;
});
