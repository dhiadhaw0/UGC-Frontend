import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/app/route_guard.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/auth/session_state.dart';
import 'package:yougc/core/errors/api_failure.dart';

SessionState _in(AppRole role, {bool verified = true}) => SessionState.signedIn(
  AppUser(id: 'u', email: 'u@example.com', role: role, emailVerified: verified),
);

void main() {
  group('session en cours de restauration', () {
    test('tout renvoie vers le démarrage', () {
      const s = SessionState.restoring();
      expect(redirectForSession(s, AppRoutes.login), AppRoutes.splash);
      expect(redirectForSession(s, '/brand'), AppRoutes.splash);
      expect(redirectForSession(s, AppRoutes.splash), isNull);
    });

    test('échec temporaire : reste sur le démarrage (Réessayer)', () {
      const s = SessionState.restoreFailed(ApiFailure.network());
      expect(redirectForSession(s, '/brand'), AppRoutes.splash);
      expect(redirectForSession(s, AppRoutes.splash), isNull);
    });
  });

  group('non connecté', () {
    const s = SessionState.signedOut();

    test('les pages publiques sont accessibles', () {
      for (final p in AppRoutes.public) {
        expect(redirectForSession(s, p), isNull, reason: p);
      }
    });

    test('le reste renvoie vers la connexion', () {
      for (final p in ['/', '/brand', '/creator', '/admin', '/settings']) {
        expect(redirectForSession(s, p), AppRoutes.login, reason: p);
      }
    });
  });

  group('connecté', () {
    test("quitte démarrage et pages publiques vers l'accueil de son rôle", () {
      expect(redirectForSession(_in(AppRole.brand), '/'), '/brand');
      expect(redirectForSession(_in(AppRole.creator), '/login'), '/creator');
      expect(redirectForSession(_in(AppRole.admin), '/register'), '/admin');
    });

    test('chaque rôle accède à son espace et aux réglages', () {
      expect(redirectForSession(_in(AppRole.brand), '/brand'), isNull);
      expect(
        redirectForSession(_in(AppRole.brand), '/brand/bookings/1'),
        isNull,
      );
      expect(redirectForSession(_in(AppRole.creator), '/creator/me'), isNull);
      expect(redirectForSession(_in(AppRole.admin), '/admin/payments'), isNull);
      expect(redirectForSession(_in(AppRole.creator), '/settings'), isNull);
    });

    test("refuse l'espace d'un autre rôle", () {
      expect(redirectForSession(_in(AppRole.brand), '/admin'), '/brand');
      expect(redirectForSession(_in(AppRole.brand), '/creator/me'), '/brand');
      expect(
        redirectForSession(_in(AppRole.creator), '/brand/bookings'),
        '/creator',
      );
      expect(
        redirectForSession(_in(AppRole.creator), '/admin/disputes'),
        '/creator',
      );
      expect(redirectForSession(_in(AppRole.admin), '/brand'), '/admin');
    });

    test(
      'profil public /creators/:id : accessible à tous les rôles connectés',
      () {
        for (final role in AppRole.values) {
          expect(redirectForSession(_in(role), '/creators/abc'), isNull);
        }
      },
    );

    test("/creators/:id (pluriel) n'est pas l'espace créateur (/creator)", () {
      expect(redirectForSession(_in(AppRole.brand), '/creators/abc'), isNull);
      expect(redirectForSession(_in(AppRole.brand), '/creator/me'), '/brand');
    });

    test('pages de profil : chacune dans son espace', () {
      expect(redirectForSession(_in(AppRole.brand), '/brand/profile'), isNull);
      expect(redirectForSession(_in(AppRole.brand), '/brand/catalog'), isNull);
      expect(redirectForSession(_in(AppRole.brand), '/brand/creators'), isNull);
      expect(
        redirectForSession(_in(AppRole.creator), '/creator/me/portfolio'),
        isNull,
      );
      expect(
        redirectForSession(_in(AppRole.creator), '/brand/creators'),
        '/creator',
      );
      expect(redirectForSession(_in(AppRole.admin), '/creator/me'), '/admin');
    });

    test("un chemin voisin n'est pas confondu (/brandx)", () {
      expect(redirectForSession(_in(AppRole.creator), '/brandx'), isNull);
    });

    test('e-mail non vérifié : seulement la vérification', () {
      final s = _in(AppRole.brand, verified: false);
      expect(redirectForSession(s, '/brand'), AppRoutes.verifyEmail);
      expect(redirectForSession(s, '/'), AppRoutes.verifyEmail);
      expect(redirectForSession(s, AppRoutes.verifyEmail), isNull);
    });

    test('un lien de réinitialisation reste utilisable connecté', () {
      expect(
        redirectForSession(_in(AppRole.brand), AppRoutes.resetPassword),
        isNull,
      );
    });
  });
}
