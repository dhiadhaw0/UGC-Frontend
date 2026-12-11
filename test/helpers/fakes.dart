import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/config/app_config.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/storage/secure_store.dart';

/// Stockage sécurisé en mémoire.
class MemorySecureStore implements SecureKeyValueStore {
  new([Map<String, String>? initial]) : data = {...?initial};

  final Map<String, String> data;

  @override
  Future<String?> read(String key) async => data[key];

  @override
  Future<void> write(String key, String value) async => data[key] = value;

  @override
  Future<void> delete(String key) async => data.remove(key);
}

typedef FakeHandler = FutureOr<ResponseBody> Function(RequestOptions request);

/// Faux serveur HTTP : enregistre les requêtes et répond via [handler].
class FakeAdapter implements HttpClientAdapter {
  new(this.handler);

  FakeHandler handler;
  final List<RequestOptions> requests = [];

  /// Octets reçus par requête à corps en flux (envois de fichiers).
  final Map<RequestOptions, int> uploadedBytes = {};

  /// Nombre de requêtes vers un chemin donné.
  int count(String pathEnd) =>
      requests.where((r) => r.path.endsWith(pathEnd)).length;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    // Envoi de fichier : le corps est un flux (un corps JSON est une chaîne).
    if (requestStream != null && options.data is Stream) {
      // Émule un vrai adaptateur : lit le flux, notifie la progression et
      // respecte l'annulation.
      var cancelled = false;
      unawaited(cancelFuture?.then((_) => cancelled = true));
      var sent = 0;
      final total = int.tryParse(
        '${options.headers[Headers.contentLengthHeader]}',
      );
      await for (final chunk in requestStream) {
        sent += chunk.length;
        options.onSendProgress?.call(sent, total ?? sent);
        await Future<void>.delayed(Duration.zero);
        if (cancelled) {
          throw DioException.requestCancelled(
            requestOptions: options,
            reason: 'cancelled',
          );
        }
      }
      uploadedBytes[options] = sent;
    }
    return await handler(options);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody jsonResponse(
  int status,
  Object? body, {
  String contentType = 'application/json',
  Map<String, List<String>> headers = const {},
}) => ResponseBody.fromString(
  body == null ? '' : jsonEncode(body),
  status,
  headers: {
    Headers.contentTypeHeader: [contentType],
    ...headers,
  },
);

/// Erreur RFC 7807 du backend.
ResponseBody problem(
  int status,
  String code, {
  List<Map<String, String>>? errors,
  Map<String, List<String>> headers = const {},
}) => jsonResponse(
  status,
  {
    'type': 'urn:yougc:problem:${code.toLowerCase().replaceAll('_', '-')}',
    'title': 'Error',
    'status': status,
    'detail': 'English detail that must never be displayed',
    'code': code,
    'errors': ?errors,
  },
  contentType: 'application/problem+json',
  headers: headers,
);

/// Réponse `TokenResponse` du backend.
Map<String, Object?> tokenJson({
  String access = 'access-1',
  String refresh = 'refresh-1',
  String role = 'BRAND',
  bool verified = true,
}) => {
  'accessToken': access,
  'refreshToken': refresh,
  'tokenType': 'Bearer',
  'expiresIn': 900,
  'user': {
    'id': '3f2b6c1e-0000-4000-8000-000000000001',
    'email': 'user@example.com',
    'userType': role,
    'emailVerified': verified,
    'status': 'ACTIVE',
  },
};

/// Conteneur Riverpod relié à un faux serveur et à un stockage en mémoire.
ProviderContainer fakeContainer({
  required FakeAdapter adapter,
  MemorySecureStore? store,
  List<Object> extraOverrides = const [],
}) {
  final container = ProviderContainer(
    retry: (_, _) => null,
    overrides: [
      appConfigProvider.overrideWithValue(
        const AppConfig(
          environment: AppEnvironment.dev,
          apiBaseUrl: 'http://api.test/api/v1',
        ),
      ),
      secureStoreProvider.overrideWithValue(store ?? MemorySecureStore()),
      httpAdapterProvider.overrideWithValue(adapter),
    ],
  );
  addTearDownContainer(container);
  return container;
}

final List<ProviderContainer> _containers = [];
void addTearDownContainer(ProviderContainer c) => _containers.add(c);

/// À appeler dans `tearDown`.
void disposeContainers() {
  for (final c in _containers) {
    c.dispose();
  }
  _containers.clear();
}

/// Permet de simuler une panne réseau dans un [FakeHandler].
extension FailureAsDio on ApiFailure {
  DioException asDio() => DioException(
    requestOptions: RequestOptions(),
    type: DioExceptionType.connectionError,
    error: this,
  );
}
