import 'package:dio/dio.dart';
import 'package:yougc/core/auth/auth_result.dart';
import 'package:yougc/core/auth/token_store.dart';
import 'package:yougc/core/errors/api_failure.dart';

/// Ajoute le jeton Bearer et gère l'expiration du jeton d'accès.
///
/// Sur un `401` :
/// - **un seul** `POST /auth/refresh` pour toutes les requêtes en attente
///   (verrou partagé) — la rotation du backend révoque l'ancien jeton, deux
///   rafraîchissements concurrents se casseraient mutuellement ;
/// - la requête est rejouée **une fois** avec le nouveau jeton ;
/// - si le serveur refuse le rafraîchissement, les jetons sont effacés et la
///   session est terminée ; si le serveur est injoignable, la session est
///   conservée et l'erreur réseau remonte.
class AuthInterceptor extends Interceptor {
  new({
    required this.tokens,
    required this.refresher,
    required this.dio,
    this.onRefreshed,
    this.onSessionExpired,
  });

  static const _retriedKey = 'yougc.auth_retried';

  final TokenStore tokens;

  /// Appelle `POST /auth/refresh` sur un client **sans** intercepteur
  /// d'authentification (sinon boucle infinie).
  final Future<AuthResult> Function(String refreshToken) refresher;

  /// Client sur lequel rejouer la requête.
  final Dio dio;

  final void Function(AuthResult result)? onRefreshed;
  final void Function()? onSessionExpired;

  Future<_Outcome>? _refreshing;

  /// Les routes `/auth/*` sont publiques : ni jeton, ni rafraîchissement.
  static bool isAuthPath(String path) => path.contains('/auth/');

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!isAuthPath(options.path)) {
      final current = await tokens.read();
      if (current != null) {
        options.headers['Authorization'] = 'Bearer ${current.accessToken}';
      }
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final request = err.requestOptions;
    if (err.response?.statusCode != 401 ||
        isAuthPath(request.path) ||
        request.extra[_retriedKey] == true) {
      return handler.next(err);
    }

    final current = await tokens.read();
    if (current == null) return handler.next(err); // pas de session

    final sent = _bearerOf(request.headers['Authorization']);
    final _Outcome outcome;
    if (sent != current.accessToken) {
      // Un autre appel a déjà renouvelé le jeton depuis l'envoi de celui-ci.
      outcome = _Outcome.refreshed;
    } else {
      outcome = await (_refreshing ??= _refresh(current.refreshToken)
          .whenComplete(() => _refreshing = null));
    }

    switch (outcome) {
      case _Outcome.rejected:
        return handler.next(err);
      case _Outcome.unavailable:
        return handler.next(err.copyWith(error: const ApiFailure.network()));
      case _Outcome.refreshed:
        break;
    }

    final fresh = await tokens.read();
    if (fresh == null) return handler.next(err); // déconnecté entre-temps
    try {
      final response = await dio.fetch<dynamic>(
        request.copyWith(
          headers: {
            ...request.headers,
            'Authorization': 'Bearer ${fresh.accessToken}',
          },
          extra: {...request.extra, _retriedKey: true},
        ),
      );
      handler.resolve(response);
    } on DioException catch (e) {
      handler.next(e);
    }
  }

  Future<_Outcome> _refresh(String refreshToken) async {
    try {
      final result = await refresher(refreshToken);
      await tokens.write(result.tokens);
      onRefreshed?.call(result);
      return _Outcome.refreshed;
    } on ApiFailure catch (failure) {
      // Serveur injoignable ou saturé : on garde la session, rien n'est perdu.
      final temporary =
          failure.isNetwork ||
          failure.isRateLimited ||
          (failure.status ?? 0) >= 500;
      if (temporary) return _Outcome.unavailable;
      await tokens.clear();
      onSessionExpired?.call();
      return _Outcome.rejected;
    }
  }

  static String? _bearerOf(Object? header) {
    if (header is! String || !header.startsWith('Bearer ')) return null;
    return header.substring(7);
  }
}

enum _Outcome { refreshed, rejected, unavailable }
