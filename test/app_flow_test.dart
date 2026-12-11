import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/auth/session_state.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/features/auth/application/session_controller.dart';

import 'helpers/fakes.dart';
import 'helpers/pump_yougc.dart';

void main() {
  group('démarrage', () {
    testWidgets('sans session : écran de connexion, en français', (
      tester,
    ) async {
      final h = await pumpYouGc(tester, server: serverFor('BRAND'));

      expect(find.text('Connexion'), findsWidgets);
      expect(find.text('Se connecter'), findsOneWidget);
      expect(h.server.requests, isEmpty, reason: 'aucun jeton : aucun appel');
    });

    testWidgets('langue du système anglaise', (tester) async {
      await pumpYouGc(tester, server: serverFor('BRAND'), language: 'en');

      expect(find.text('Sign in'), findsWidgets);
    });

    testWidgets('langue non gérée : repli sur le français', (tester) async {
      await pumpYouGc(tester, server: serverFor('BRAND'), language: 'de');

      expect(find.text('Se connecter'), findsOneWidget);
    });

    testWidgets('rester connecté après redémarrage : accueil direct', (
      tester,
    ) async {
      final h = await pumpYouGc(
        tester,
        server: serverFor('BRAND'),
        tokens: storedTokens,
      );

      expect(find.text('Aucune production pour le moment'), findsOneWidget);
      expect(h.server.to('POST /api/v1/auth/refresh'), hasLength(1));
      expect(h.store.data['yougc.refresh_token'], 'r2', reason: 'rotation');
    });

    testWidgets('session refusée au démarrage : retour à la connexion', (
      tester,
    ) async {
      final server = FakeServer()
        ..on(
          'POST /api/v1/auth/refresh',
          (_) => problem(401, 'INVALID_REFRESH_TOKEN'),
        );
      final h = await pumpYouGc(tester, server: server, tokens: storedTokens);

      expect(find.text('Se connecter'), findsOneWidget);
      expect(h.store.data, isEmpty);
    });

    testWidgets('serveur injoignable : « Réessayer » puis accueil', (
      tester,
    ) async {
      var online = false;
      final server = serverFor('BRAND')
        ..on('POST /api/v1/auth/refresh', (_) {
          if (!online) throw const ApiFailure.network().asDio();
          return jsonResponse(200, tokenJson());
        });
      await pumpYouGc(tester, server: server, tokens: storedTokens);

      expect(find.text('Réessayer'), findsOneWidget);
      expect(find.textContaining('Pas de connexion'), findsOneWidget);

      online = true;
      await tester.tap(find.text('Réessayer'));
      await tester.pumpAndSettle();
      expect(find.text('Aucune production pour le moment'), findsOneWidget);
    });
  });

  group('connexion', () {
    testWidgets('champs vides : validation locale, aucun appel réseau', (
      tester,
    ) async {
      final h = await pumpYouGc(tester, server: serverFor('BRAND'));

      await h.tapText('Se connecter');

      expect(find.text('Ce champ est obligatoire.'), findsNWidgets(2));
      expect(h.server.to('POST /api/v1/auth/login'), isEmpty);
    });

    testWidgets('e-mail invalide signalé sous le champ', (tester) async {
      final h = await pumpYouGc(tester, server: serverFor('BRAND'));

      await h.type('Adresse e-mail', 'pas-un-email');
      await h.type('Mot de passe', 'x');
      await h.tapText('Se connecter');

      expect(find.text('Adresse e-mail invalide.'), findsOneWidget);
    });

    for (final c in const [
      ('BRAND', 'Aucune production pour le moment'),
      ('ADMIN', 'Administration'),
    ]) {
      testWidgets('connexion ${c.$1} : accueil du rôle', (tester) async {
        final h = await pumpYouGc(tester, server: serverFor(c.$1));

        await h.type('Adresse e-mail', 'user@example.com');
        await h.type('Mot de passe', 'Passw0rdx');
        await h.tapText('Se connecter');

        expect(find.text(c.$2), findsOneWidget);
        expect(h.server.lastBody('POST /api/v1/auth/login'), {
          'email': 'user@example.com',
          'password': 'Passw0rdx',
        });
        expect(h.store.data['yougc.access_token'], 'access-1');
      });
    }

    testWidgets('mauvais identifiants : message localisé, jamais le detail', (
      tester,
    ) async {
      final server = serverFor('BRAND')
        ..on(
          'POST /api/v1/auth/login',
          (_) => problem(401, 'INVALID_CREDENTIALS'),
        );
      final h = await pumpYouGc(tester, server: server);

      await h.type('Adresse e-mail', 'user@example.com');
      await h.type('Mot de passe', 'Mauvais1x');
      await h.tapText('Se connecter');

      expect(
        find.text('Adresse e-mail ou mot de passe incorrect.'),
        findsOneWidget,
      );
      expect(find.textContaining('English detail'), findsNothing);
      expect(h.store.data, isEmpty);
    });

    testWidgets('e-mail non vérifié : propose de vérifier', (tester) async {
      final server = serverFor('BRAND')
        ..on(
          'POST /api/v1/auth/login',
          (_) => problem(403, 'EMAIL_NOT_VERIFIED'),
        );
      final h = await pumpYouGc(tester, server: server);

      await h.type('Adresse e-mail', 'user@example.com');
      await h.type('Mot de passe', 'Passw0rdx');
      await h.tapText('Se connecter');
      expect(find.text('Vérifier mon adresse e-mail'), findsOneWidget);

      await h.tapText('Vérifier mon adresse e-mail');
      expect(find.text('Vérifiez votre adresse e-mail'), findsOneWidget);
      expect(find.textContaining('user@example.com'), findsWidgets);
    });

    testWidgets('trop de tentatives (429) et compte verrouillé (423)', (
      tester,
    ) async {
      var status = 429;
      final server = serverFor('BRAND')
        ..on(
          'POST /api/v1/auth/login',
          (_) => status == 429
              ? problem(429, 'RATE_LIMITED')
              : problem(423, 'ACCOUNT_LOCKED'),
        );
      final h = await pumpYouGc(tester, server: server);
      await h.type('Adresse e-mail', 'user@example.com');
      await h.type('Mot de passe', 'Passw0rdx');

      await h.tapText('Se connecter');
      expect(find.textContaining('Trop de tentatives'), findsOneWidget);

      status = 423;
      await h.tapText('Se connecter');
      expect(find.textContaining('Compte verrouillé'), findsOneWidget);
    });

    testWidgets("pas de double envoi pendant l'appel", (tester) async {
      final server = serverFor('BRAND')
        ..on('POST /api/v1/auth/login', (_) async {
          await Future<void>.delayed(const Duration(seconds: 1));
          return jsonResponse(200, tokenJson());
        });
      final h = await pumpYouGc(tester, server: server);
      await h.type('Adresse e-mail', 'user@example.com');
      await h.type('Mot de passe', 'Passw0rdx');

      await tester.tap(find.text('Se connecter'));
      await tester.pump();
      await tester.tap(find.byType(FilledButton), warnIfMissed: false);
      await tester.tap(find.byType(FilledButton), warnIfMissed: false);
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();

      expect(h.server.to('POST /api/v1/auth/login'), hasLength(1));
    });
  });

  group('inscription', () {
    testWidgets('marque : envoie companyName, puis page de vérification', (
      tester,
    ) async {
      final server = serverFor('BRAND')
        ..on(
          'POST /api/v1/auth/register',
          (_) => jsonResponse(201, {
            'userId': '3f2b6c1e-0000-4000-8000-000000000001',
            'email': 'marque@example.com',
            'userType': 'BRAND',
            'emailVerificationRequired': true,
          }),
        );
      final h = await pumpYouGc(tester, server: server);

      await h.tapText('Créer un compte');
      await h.type("Nom de l'entreprise", 'Acme');
      await h.type('Adresse e-mail', 'marque@example.com');
      await h.type('Nouveau mot de passe', 'Passw0rdx');
      await h.tapText('Créer mon compte');

      expect(h.server.lastBody('POST /api/v1/auth/register'), {
        'email': 'marque@example.com',
        'password': 'Passw0rdx',
        'userType': 'BRAND',
        'companyName': 'Acme',
        'locale': 'fr',
      });
      expect(find.text('Vérifiez votre adresse e-mail'), findsOneWidget);
      expect(
        find.text(
          'Nous avons envoyé un lien de confirmation à marque@example.com.',
        ),
        findsOneWidget,
      );
      expect(
        h.store.data,
        isEmpty,
        reason: 'pas de session avant vérification',
      );
    });

    testWidgets('créateur : métier obligatoire, puis envoi complet', (
      tester,
    ) async {
      final server = serverFor('CREATOR')
        ..on(
          'POST /api/v1/auth/register',
          (_) => jsonResponse(201, {
            'userId': '3f2b6c1e-0000-4000-8000-000000000001',
            'email': 'lea@example.com',
            'userType': 'CREATOR',
            'emailVerificationRequired': true,
          }),
        );
      final h = await pumpYouGc(tester, server: server);

      await h.tapText('Créer un compte');
      await h.tapText('Un créateur');
      await h.type("Nom d'affichage", 'Léa');
      await h.type('Adresse e-mail', 'lea@example.com');
      await h.type('Nouveau mot de passe', 'Passw0rdx');
      await h.type('Téléphone (facultatif)', '+33 6 12 34 56 78');

      await h.tapText('Créer mon compte');
      expect(
        find.text('Ce champ est obligatoire.'),
        findsOneWidget,
        reason: 'métier principal manquant',
      );
      expect(h.server.to('POST /api/v1/auth/register'), isEmpty);

      await tester.tap(find.text('Métier principal'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Vidéaste').last);
      await tester.pumpAndSettle();
      await h.tapText('Créer mon compte');

      expect(h.server.lastBody('POST /api/v1/auth/register'), {
        'email': 'lea@example.com',
        'password': 'Passw0rdx',
        'userType': 'CREATOR',
        'phone': '+33 6 12 34 56 78',
        'displayName': 'Léa',
        'primaryRole': 'VIDEOGRAPHER',
        'locale': 'fr',
      });
      expect(find.text('Vérifiez votre adresse e-mail'), findsOneWidget);
    });

    testWidgets('mot de passe trop faible refusé localement', (tester) async {
      final h = await pumpYouGc(tester, server: serverFor('BRAND'));

      await h.tapText('Créer un compte');
      await h.type("Nom de l'entreprise", 'Acme');
      await h.type('Adresse e-mail', 'a@b.co');
      await h.type('Nouveau mot de passe', 'court');
      await h.tapText('Créer mon compte');

      expect(
        find.text('8 à 72 caractères, avec au moins une lettre et un chiffre.'),
        findsOneWidget,
      );
      expect(h.server.to('POST /api/v1/auth/register'), isEmpty);
    });

    testWidgets('erreurs du serveur sous le bon champ, en français', (
      tester,
    ) async {
      final server = serverFor('BRAND')
        ..on(
          'POST /api/v1/auth/register',
          (_) => problem(
            400,
            'VALIDATION_FAILED',
            errors: [
              {
                'field': 'email',
                'message': 'must be a well-formed email address',
              },
              {'field': 'phone', 'message': 'something unexpected'},
            ],
          ),
        );
      final h = await pumpYouGc(tester, server: server);

      await h.tapText('Créer un compte');
      await h.type("Nom de l'entreprise", 'Acme');
      await h.type('Adresse e-mail', 'a@b.co');
      await h.type('Nouveau mot de passe', 'Passw0rdx');
      await h.tapText('Créer mon compte');

      expect(find.text('Adresse e-mail invalide.'), findsOneWidget);
      expect(
        find.text('Valeur invalide.'),
        findsOneWidget,
        reason: 'message serveur inconnu : générique, jamais le texte brut',
      );
      expect(find.textContaining('something unexpected'), findsNothing);
      expect(find.textContaining('English detail'), findsNothing);
    });

    testWidgets('e-mail déjà utilisé (409)', (tester) async {
      final server = serverFor('BRAND')
        ..on(
          'POST /api/v1/auth/register',
          (_) => problem(409, 'EMAIL_ALREADY_REGISTERED'),
        );
      final h = await pumpYouGc(tester, server: server);

      await h.tapText('Créer un compte');
      await h.type("Nom de l'entreprise", 'Acme');
      await h.type('Adresse e-mail', 'a@b.co');
      await h.type('Nouveau mot de passe', 'Passw0rdx');
      await h.tapText('Créer mon compte');

      expect(
        find.text('Un compte existe déjà avec cette adresse e-mail.'),
        findsOneWidget,
      );
    });
  });

  group("vérification d'e-mail", () {
    testWidgets('lien profond ?token= : validé automatiquement', (
      tester,
    ) async {
      final server = serverFor('BRAND')
        ..on('POST /api/v1/auth/verify-email', (_) => jsonResponse(204, null));
      final h = await pumpYouGc(tester, server: server);

      h.go('${AppRoutes.verifyEmail}?token=abc123');
      await h.settle();

      expect(h.server.lastBody('POST /api/v1/auth/verify-email'), {
        'token': 'abc123',
      });
      expect(
        find.text('Adresse e-mail confirmée. Vous pouvez vous connecter.'),
        findsOneWidget,
      );
    });

    testWidgets('jeton expiré : message clair', (tester) async {
      final server = serverFor('BRAND')
        ..on(
          'POST /api/v1/auth/verify-email',
          (_) => problem(400, 'INVALID_TOKEN'),
        );
      final h = await pumpYouGc(tester, server: server);

      h.go('${AppRoutes.verifyEmail}?token=perime');
      await h.settle();

      expect(find.textContaining("n'est plus valable"), findsOneWidget);
    });

    testWidgets("renvoyer l'e-mail", (tester) async {
      final server = serverFor('BRAND')
        ..on(
          'POST /api/v1/auth/resend-verification',
          (_) => jsonResponse(204, null),
        );
      final h = await pumpYouGc(tester, server: server);
      h.go(AppRoutes.verifyEmail);
      await h.settle();

      await h.type('Adresse e-mail', 'user@example.com');
      await h.tapText("Renvoyer l'e-mail");

      expect(h.server.lastBody('POST /api/v1/auth/resend-verification'), {
        'email': 'user@example.com',
      });
      expect(
        find.textContaining("nouvel e-mail vient d'être envoyé"),
        findsOneWidget,
      );
    });
  });

  group('mot de passe oublié', () {
    testWidgets('demande puis réinitialisation', (tester) async {
      final server = serverFor('BRAND')
        ..on(
          'POST /api/v1/auth/forgot-password',
          (_) => jsonResponse(204, null),
        )
        ..on(
          'POST /api/v1/auth/reset-password',
          (_) => jsonResponse(204, null),
        );
      final h = await pumpYouGc(tester, server: server);

      await h.tapText('Mot de passe oublié ?');
      await h.type('Adresse e-mail', 'user@example.com');
      await h.tapText('Envoyer le lien');
      expect(
        find.textContaining("un e-mail vient d'être envoyé"),
        findsOneWidget,
      );
      expect(h.server.lastBody('POST /api/v1/auth/forgot-password'), {
        'email': 'user@example.com',
      });

      h.go('${AppRoutes.resetPassword}?token=tok-9');
      await h.settle();
      await h.type('Nouveau mot de passe', 'NouveauMdp1');
      await h.type('Confirmer le mot de passe', 'Different12');
      await h.tapText('Enregistrer');
      expect(
        find.text('Les mots de passe ne correspondent pas.'),
        findsOneWidget,
      );
      expect(h.server.to('POST /api/v1/auth/reset-password'), isEmpty);

      await h.type('Confirmer le mot de passe', 'NouveauMdp1');
      await h.tapText('Enregistrer');
      expect(h.server.lastBody('POST /api/v1/auth/reset-password'), {
        'token': 'tok-9',
        'newPassword': 'NouveauMdp1',
      });
      expect(find.textContaining('Mot de passe modifié'), findsOneWidget);
    });

    testWidgets('lien sans jeton : message et retour à la demande', (
      tester,
    ) async {
      final h = await pumpYouGc(tester, server: serverFor('BRAND'));

      h.go(AppRoutes.resetPassword);
      await h.settle();

      expect(
        find.text('Lien invalide ou incomplet. Demandez un nouveau lien.'),
        findsOneWidget,
      );
    });
  });

  group('rôles et navigation', () {
    testWidgets("un créateur ne peut pas ouvrir l'espace marque ni admin", (
      tester,
    ) async {
      final h = await pumpYouGc(
        tester,
        server: serverFor('CREATOR'),
        tokens: storedTokens,
      );
      expect(find.text('Espace créateur'), findsOneWidget);

      h.go('/brand');
      await h.settle();
      expect(find.text('Espace créateur'), findsOneWidget);

      h.go('/admin');
      await h.settle();
      expect(find.text('Espace créateur'), findsOneWidget);
    });

    testWidgets('créateur non validé : « profil en cours de validation »', (
      tester,
    ) async {
      await pumpYouGc(
        tester,
        server: serverFor('CREATOR', verification: 'PENDING'),
        tokens: storedTokens,
      );

      expect(find.text('Profil en cours de validation'), findsOneWidget);
      expect(find.text('Espace créateur'), findsNothing);
    });

    testWidgets('créateur refusé', (tester) async {
      await pumpYouGc(
        tester,
        server: serverFor('CREATOR', verification: 'REJECTED'),
        tokens: storedTokens,
      );

      expect(find.text('Profil refusé'), findsOneWidget);
    });

    testWidgets('créateur validé après « Actualiser »', (tester) async {
      var status = 'PENDING';
      final server = serverFor('CREATOR')
        ..on(
          'GET /api/v1/creators/me',
          (_) => jsonResponse(200, {'verificationStatus': status}),
        );
      await pumpYouGc(tester, server: server, tokens: storedTokens);
      expect(find.text('Profil en cours de validation'), findsOneWidget);

      status = 'VERIFIED';
      await tester.tap(find.text('Actualiser'));
      await tester.pumpAndSettle();

      expect(find.text('Espace créateur'), findsOneWidget);
    });

    testWidgets('créateur : erreur réseau sur le statut → Réessayer', (
      tester,
    ) async {
      var fail = true;
      final server = serverFor('CREATOR')
        ..on('GET /api/v1/creators/me', (_) {
          if (fail) throw const ApiFailure.network().asDio();
          return jsonResponse(200, {'verificationStatus': 'VERIFIED'});
        });
      await pumpYouGc(tester, server: server, tokens: storedTokens);
      expect(find.text('Réessayer'), findsOneWidget);

      fail = false;
      await tester.tap(find.text('Réessayer'));
      await tester.pumpAndSettle();
      expect(find.text('Espace créateur'), findsOneWidget);
    });

    testWidgets('déconnexion depuis les réglages', (tester) async {
      final h = await pumpYouGc(
        tester,
        server: serverFor('BRAND'),
        tokens: storedTokens,
      );

      await h.tapText('Réglages');
      expect(find.text('user@example.com'), findsOneWidget);
      expect(find.text('Marque'), findsOneWidget);
      await h.tapText('Se déconnecter');

      expect(find.text('Se connecter'), findsOneWidget);
      expect(h.store.data, isEmpty);
      expect(h.server.to('POST /api/v1/auth/logout'), hasLength(1));
      expect(h.container.read(sessionProvider), isA<SessionSignedOut>());
    });

    testWidgets("session expirée en cours d'usage : retour à la connexion", (
      tester,
    ) async {
      final server = serverFor('CREATOR');
      final h = await pumpYouGc(tester, server: server, tokens: storedTokens);
      expect(find.text('Espace créateur'), findsOneWidget);

      // Le jeton d'accès expire, et le serveur refuse aussi le refresh.
      server
        ..on(
          'POST /api/v1/auth/refresh',
          (_) => problem(401, 'INVALID_REFRESH_TOKEN'),
        )
        ..on('GET /api/v1/creators/me', (_) => problem(401, 'UNAUTHENTICATED'));
      await tester.tap(find.text('Réglages'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Accueil'));
      await tester.pumpAndSettle();

      expect(find.text('Se connecter'), findsOneWidget);
      expect(h.store.data, isEmpty);
    });
  });

  group('accessibilité et petits écrans', () {
    for (final route in [
      AppRoutes.login,
      AppRoutes.register,
      AppRoutes.forgotPassword,
    ]) {
      testWidgets('$route : écran 320 px, texte ×2, sans débordement', (
        tester,
      ) async {
        final h = await pumpYouGc(tester, server: serverFor('BRAND'));
        tester.view.physicalSize = const Size(320, 568);
        tester.platformDispatcher.textScaleFactorTestValue = 2;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

        h.go(route);
        await h.settle();

        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('thème sombre sans erreur', (tester) async {
      tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

      await pumpYouGc(tester, server: serverFor('BRAND'));

      expect(tester.takeException(), isNull);
      expect(find.text('Se connecter'), findsOneWidget);
    });
  });
}
