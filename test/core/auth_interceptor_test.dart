import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/api/auth_interceptor.dart';
import 'package:yougc/core/api/error_interceptor.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/auth/auth_result.dart';
import 'package:yougc/core/auth/token_store.dart';
import 'package:yougc/core/errors/api_failure.dart';

import '../helpers/fakes.dart';

const _user = AppUser(
  id: 'u1',
  email: 'user@example.com',
  role: AppRole.brand,
  emailVerified: true,
);

AuthResult _fresh() => const AuthResult(
  tokens: TokenPair(accessToken: 'new', refreshToken: 'refresh-2'),
  user: _user,
);

class _Setup {
  new({required this.refresher, String? access = 'old', FakeHandler? server}) {
    store = MemorySecureStore(
      access == null
          ? {}
          : {'yougc.access_token': access, 'yougc.refresh_token': 'refresh-1'},
    );
    tokens = TokenStore(store);
    // Serveur par défaut : seul le jeton « new » est accepté.
    adapter = FakeAdapter(
      server ??
          (r) => r.headers['Authorization'] == 'Bearer new'
              ? jsonResponse(200, {'ok': true})
              : problem(401, 'UNAUTHENTICATED'),
    );
    dio = Dio(BaseOptions(baseUrl: 'http://api.test'))
      ..httpClientAdapter = adapter;
    dio.interceptors.addAll([
      AuthInterceptor(
        tokens: tokens,
        dio: dio,
        refresher: (t) {
          refreshCalls++;
          return refresher(t);
        },
        onRefreshed: (_) => refreshed++,
        onSessionExpired: () => expired++,
      ),
      ErrorInterceptor(),
    ]);
  }

  late final MemorySecureStore store;
  late final TokenStore tokens;
  late final FakeAdapter adapter;
  late final Dio dio;
  final Future<AuthResult> Function(String) refresher;
  int refreshCalls = 0;
  int refreshed = 0;
  int expired = 0;
}

void main() {
  test('ajoute le jeton Bearer aux requêtes', () async {
    final s = _Setup(refresher: (_) async => _fresh());

    await s.dio.get<dynamic>('/api/v1/bookings');

    expect(s.adapter.requests.first.headers['Authorization'], 'Bearer old');
  });

  test(
    'les routes /auth/* ne reçoivent ni jeton ni rafraîchissement',
    () async {
      final s = _Setup(
        server: (_) => problem(401, 'INVALID_CREDENTIALS'),
        refresher: (_) async => _fresh(),
      );

      await expectLater(
        s.dio.post<dynamic>('/api/v1/auth/login'),
        throwsA(isA<DioException>()),
      );

      expect(s.adapter.requests.single.headers['Authorization'], isNull);
      expect(s.refreshCalls, 0);
    },
  );

  test(
    '401 → un rafraîchissement → la requête est rejouée avec le nouveau jeton',
    () async {
      final s = _Setup(refresher: (_) async => _fresh());

      final response = await s.dio.get<dynamic>('/api/v1/bookings');

      expect(response.statusCode, 200);
      expect(s.refreshCalls, 1);
      expect(s.refreshed, 1);
      expect(s.adapter.requests.length, 2); // essai + rejeu
      expect(s.adapter.requests.last.headers['Authorization'], 'Bearer new');
      expect(
        (await s.tokens.read())!.refreshToken,
        'refresh-2',
      ); // rotation conservée
    },
  );

  test(
    '5 requêtes en 401 simultanées → UN SEUL rafraîchissement, toutes rejouées',
    () async {
      final gate = Completer<AuthResult>();
      final s = _Setup(refresher: (_) => gate.future);

      final calls = [
        for (var i = 0; i < 5; i++) s.dio.get<dynamic>('/api/v1/bookings?i=$i'),
      ];
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(s.refreshCalls, 1, reason: "verrou partagé pendant l'attente");

      gate.complete(_fresh());
      final responses = await Future.wait(calls);

      expect(responses.every((r) => r.statusCode == 200), isTrue);
      expect(s.refreshCalls, 1);
      expect(s.refreshed, 1);
    },
  );

  test('une requête dont le jeton est déjà périmé est rejouée sans nouveau rafraîchissement', () async {
    final s = _Setup(refresher: (_) async => _fresh());
    // Une première requête renouvelle le jeton.
    await s.dio.get<dynamic>('/api/v1/a');
    expect(s.refreshCalls, 1);

    // Requête partie AVANT le renouvellement, dont le 401 arrive après.
    final late = RequestOptions(
      path: '/api/v1/b',
      headers: {'Authorization': 'Bearer old'},
    );
    final response = await s.dio.fetch<dynamic>(late);

    expect(response.statusCode, 200);
    expect(s.refreshCalls, 1, reason: 'pas de 2e rotation inutile');
  });

  test('refresh refusé (401) → jetons effacés, session terminée, erreur 401 remontée', () async {
    final s = _Setup(
      refresher: (_) async => throw const ApiFailure(
        kind: FailureKind.server,
        status: 401,
        code: 'INVALID_REFRESH_TOKEN',
      ),
    );

    await expectLater(
      s.dio.get<dynamic>('/api/v1/bookings'),
      throwsA(
        isA<DioException>().having(
          (e) => (e.error! as ApiFailure).status,
          'status',
          401,
        ),
      ),
    );

    expect(s.expired, 1);
    expect(await s.tokens.read(), isNull);
    expect(s.store.data, isEmpty);
  });

  test('refresh impossible (réseau) → la session est CONSERVÉE, erreur réseau remontée', () async {
    final s = _Setup(refresher: (_) async => throw const ApiFailure.network());

    await expectLater(
      s.dio.get<dynamic>('/api/v1/bookings'),
      throwsA(
        isA<DioException>().having(
          (e) => (e.error! as ApiFailure).isNetwork,
          'réseau',
          isTrue,
        ),
      ),
    );

    expect(s.expired, 0);
    expect((await s.tokens.read())!.refreshToken, 'refresh-1');
  });

  test('refresh en 5xx → session conservée', () async {
    final s = _Setup(
      refresher: (_) async =>
          throw const ApiFailure(kind: FailureKind.server, status: 503),
    );

    await expectLater(
      s.dio.get<dynamic>('/api/v1/bookings'),
      throwsA(isA<DioException>()),
    );

    expect(s.expired, 0);
    expect(await s.tokens.read(), isNotNull);
  });

  test('un rejeu qui échoue encore en 401 ne boucle pas', () async {
    final s = _Setup(
      server: (_) => problem(401, 'UNAUTHENTICATED'), // même « new » refusé
      refresher: (_) async => _fresh(),
    );

    await expectLater(
      s.dio.get<dynamic>('/api/v1/bookings'),
      throwsA(isA<DioException>()),
    );

    expect(s.refreshCalls, 1);
    expect(s.adapter.requests.length, 2);
  });

  test('sans session, un 401 est remonté sans rafraîchissement', () async {
    final s = _Setup(access: null, refresher: (_) async => _fresh());

    await expectLater(
      s.dio.get<dynamic>('/api/v1/bookings'),
      throwsA(isA<DioException>()),
    );

    expect(s.refreshCalls, 0);
  });

  test('une erreur autre que 401 ne déclenche rien', () async {
    final s = _Setup(
      server: (_) => problem(403, 'ACCESS_DENIED'),
      refresher: (_) async => _fresh(),
    );

    await expectLater(
      s.dio.get<dynamic>('/api/v1/admin/x'),
      throwsA(
        isA<DioException>().having(
          (e) => (e.error! as ApiFailure).code,
          'code',
          'ACCESS_DENIED',
        ),
      ),
    );

    expect(s.refreshCalls, 0);
  });

  test("un jeton ne s'affiche jamais dans toString", () {
    expect(
      const TokenPair(
        accessToken: 'secret-a',
        refreshToken: 'secret-r',
      ).toString(),
      isNot(contains('secret')),
    );
  });
}
