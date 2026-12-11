import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/auth/session_state.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/features/auth/application/session_controller.dart';

import '../../helpers/fakes.dart';

const _stored = {
  'yougc.access_token': 'old-access',
  'yougc.refresh_token': 'old-refresh',
};

Future<SessionState> _settle(ProviderContainer container) async {
  SessionState current() => container.read(sessionProvider);
  // Laisse la restauration asynchrone se terminer.
  for (var i = 0; i < 50 && current() is SessionRestoring; i++) {
    await Future<void>.delayed(Duration.zero);
  }
  return current();
}

void main() {
  tearDown(disposeContainers);

  group('restauration au démarrage', () {
    test('aucun jeton → déconnecté, sans appel réseau', () async {
      final adapter = FakeAdapter((_) => problem(500, 'INTERNAL_ERROR'));
      final c = fakeContainer(adapter: adapter);

      expect(c.read(sessionProvider), isA<SessionRestoring>());
      expect(await _settle(c), isA<SessionSignedOut>());
      expect(adapter.requests, isEmpty);
    });

    test('jeton valide → connecté, jetons renouvelés (rotation)', () async {
      final store = MemorySecureStore(_stored);
      final adapter = FakeAdapter(
        (_) => jsonResponse(
          200,
          tokenJson(access: 'a2', refresh: 'r2', role: 'CREATOR'),
        ),
      );
      final c = fakeContainer(adapter: adapter, store: store);

      final s = await _settle(c);

      expect(s, isA<SessionSignedIn>());
      expect((s as SessionSignedIn).user.role, AppRole.creator);
      expect(store.data['yougc.refresh_token'], 'r2');
      expect(adapter.requests.single.path, '/api/v1/auth/refresh');
      // URL réellement appelée : pas de préfixe /api/v1 en double.
      expect(
        adapter.requests.single.uri.toString(),
        'http://api.test/api/v1/auth/refresh',
      );
    });

    test('refresh refusé → jetons effacés, déconnecté', () async {
      final store = MemorySecureStore(_stored);
      final c = fakeContainer(
        adapter: FakeAdapter((_) => problem(401, 'INVALID_REFRESH_TOKEN')),
        store: store,
      );

      expect(await _settle(c), isA<SessionSignedOut>());
      expect(store.data, isEmpty);
    });

    test('serveur injoignable → « Réessayer », jetons conservés', () async {
      final store = MemorySecureStore(_stored);
      var online = false;
      final adapter = FakeAdapter((_) {
        if (!online) throw const ApiFailure.network().asDio();
        return jsonResponse(200, tokenJson());
      });
      final c = fakeContainer(adapter: adapter, store: store);

      final s = await _settle(c);
      expect(s, isA<SessionRestoreFailed>());
      expect(store.data, isNotEmpty);

      online = true;
      await c.read(sessionProvider.notifier).restore();
      expect(c.read(sessionProvider), isA<SessionSignedIn>());
    });

    test('rôle inconnu du backend → pas de session', () async {
      final store = MemorySecureStore(_stored);
      final c = fakeContainer(
        adapter: FakeAdapter(
          (_) => jsonResponse(200, tokenJson(role: 'AGENCY')),
        ),
        store: store,
      );

      expect(await _settle(c), isA<SessionSignedOut>());
      expect(store.data, isEmpty);
    });
  });

  group('connexion / déconnexion', () {
    test('signIn enregistre les jetons et ouvre la session', () async {
      final store = MemorySecureStore();
      final adapter = FakeAdapter((_) => jsonResponse(200, tokenJson()));
      final c = fakeContainer(adapter: adapter, store: store);
      await _settle(c);

      await c
          .read(sessionProvider.notifier)
          .signIn(email: 'user@example.com', password: 'Passw0rdx');

      expect(c.read(sessionProvider), isA<SessionSignedIn>());
      expect(store.data['yougc.access_token'], 'access-1');
      expect(adapter.requests.last.path, '/api/v1/auth/login');
      expect(adapter.requests.last.headers['Authorization'], isNull);
    });

    test('identifiants refusés → ApiFailure, pas de session', () async {
      final store = MemorySecureStore();
      final c = fakeContainer(
        adapter: FakeAdapter((_) => problem(401, 'INVALID_CREDENTIALS')),
        store: store,
      );
      await _settle(c);

      await expectLater(
        c.read(sessionProvider.notifier).signIn(email: 'a@b.co', password: 'x'),
        throwsA(
          isA<ApiFailure>().having(
            (f) => f.code,
            'code',
            'INVALID_CREDENTIALS',
          ),
        ),
      );
      expect(c.read(sessionProvider), isA<SessionSignedOut>());
      expect(store.data, isEmpty);
    });

    test('e-mail non vérifié → 403 EMAIL_NOT_VERIFIED', () async {
      final c = fakeContainer(
        adapter: FakeAdapter((_) => problem(403, 'EMAIL_NOT_VERIFIED')),
      );
      await _settle(c);

      await expectLater(
        c.read(sessionProvider.notifier).signIn(email: 'a@b.co', password: 'x'),
        throwsA(isA<ApiFailure>().having((f) => f.status, 'status', 403)),
      );
    });

    test('signOut : session fermée tout de suite, jetons effacés, jeton révoqué côté serveur', () async {
      final store = MemorySecureStore(_stored);
      final adapter = FakeAdapter(
        (r) => r.path.endsWith('/auth/refresh')
            ? jsonResponse(200, tokenJson(refresh: 'r2'))
            : jsonResponse(204, null),
      );
      final c = fakeContainer(adapter: adapter, store: store);
      await _settle(c);

      await c.read(sessionProvider.notifier).signOut();

      expect(c.read(sessionProvider), isA<SessionSignedOut>());
      expect(store.data, isEmpty);
      final logout = adapter.requests.last;
      expect(logout.path, '/api/v1/auth/logout');
      final body = logout.data is String
          ? jsonDecode(logout.data as String) as Map<String, dynamic>
          : logout.data as Map<String, dynamic>;
      expect(body['refreshToken'], 'r2');
    });

    test('signOut hors ligne : on est quand même déconnecté', () async {
      final store = MemorySecureStore(_stored);
      var down = false;
      final adapter = FakeAdapter((r) {
        if (down) throw const ApiFailure.network().asDio();
        return jsonResponse(200, tokenJson());
      });
      final c = fakeContainer(adapter: adapter, store: store);
      await _settle(c);
      down = true;

      await c.read(sessionProvider.notifier).signOut();

      expect(c.read(sessionProvider), isA<SessionSignedOut>());
      expect(store.data, isEmpty);
    });
  });
}
