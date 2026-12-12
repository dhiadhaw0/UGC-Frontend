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
  group('contenu public (légal, aide, ressources, métiers)', () {
    const paths = [
      '/welcome',
      '/help',
      '/resources',
      '/resources/write-a-good-brief',
      '/legal/TERMS',
      '/metiers/PHOTOGRAPHER',
    ];

    test('ouvert à un visiteur, à tout rôle et à un e-mail non vérifié', () {
      for (final p in paths) {
        expect(
          redirectForSession(const SessionState.signedOut(), p),
          isNull,
          reason: p,
        );
        for (final role in AppRole.values) {
          expect(redirectForSession(_in(role), p), isNull, reason: p);
        }
        expect(
          redirectForSession(_in(AppRole.brand, verified: false), p),
          isNull,
          reason: p,
        );
      }
    });

    test('un préfixe seul ou voisin n’est pas public', () {
      for (final p in [
        '/legal/',
        '/legal',
        '/resources/',
        '/metiers',
        '/helpx',
      ]) {
        expect(
          redirectForSession(const SessionState.signedOut(), p),
          AppRoutes.login,
          reason: p,
        );
      }
    });

    test('pendant la restauration de la session : démarrage', () {
      expect(
        redirectForSession(const SessionState.restoring(), '/welcome'),
        AppRoutes.splash,
      );
    });

    test('accueil public d’abord (web) : seulement depuis la racine', () {
      const out = SessionState.signedOut();
      expect(
        redirectForSession(out, AppRoutes.splash, landingFirst: true),
        AppRoutes.welcome,
      );
      expect(
        redirectForSession(out, '/brand', landingFirst: true),
        AppRoutes.login,
      );
      expect(redirectForSession(out, AppRoutes.splash), AppRoutes.login);
      // Connecté : la racine mène à l'accueil du rôle, jamais à l'accueil public.
      expect(
        redirectForSession(
          _in(AppRole.brand),
          AppRoutes.splash,
          landingFirst: true,
        ),
        '/brand',
      );
    });
  });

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
