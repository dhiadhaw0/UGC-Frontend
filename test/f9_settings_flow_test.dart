import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/preferences/app_preferences.dart';
import 'package:yougc/core/storage/file_save_service.dart';
import 'package:yougc/design_system/components/app_button.dart';

import 'helpers/f2_fixtures.dart';
import 'helpers/f7_fixtures.dart';
import 'helpers/f9_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/pump_yougc.dart';
import 'helpers/ui_helpers.dart';

void main() {
  late MemoryPreferencesStore prefs;
  late FakeFileSave saver;
  late FakeServer server;
  late FakeAccountBackend account;

  setUp(() {
    prefs = MemoryPreferencesStore();
    saver = FakeFileSave();
    server = brandServer();
    account = FakeAccountBackend(server);
  });

  Future<YouGcHarness> open(WidgetTester tester, [String path = '/settings']) =>
      openAt(
        tester,
        server,
        path,
        overrides: [
          preferencesStoreProvider.overrideWithValue(prefs),
          fileSaveServiceProvider.overrideWithValue(saver),
        ],
      );

  group('affichage', () {
    testWidgets('changer de langue traduit l’app et se mémorise', (
      tester,
    ) async {
      await open(tester);
      expect(text('Réglages'), findsWidgets);

      await tapLabel(tester, 'English');

      expect(text('Settings'), findsWidgets);
      expect(text('Display'), findsOneWidget);
      expect(prefs.data['yougc.language'], 'en');
    });

    testWidgets('la langue mémorisée est reprise au démarrage', (tester) async {
      prefs.data['yougc.language'] = 'en';
      await open(tester);

      expect(text('Settings'), findsWidgets);
      expect(text('Réglages'), findsNothing);
    });

    testWidgets('thème sombre : appliqué et mémorisé', (tester) async {
      await open(tester);
      final app = find.byType(MaterialApp);
      expect(tester.widget<MaterialApp>(app).themeMode, ThemeMode.system);

      await tapLabel(tester, 'Sombre');

      expect(tester.widget<MaterialApp>(app).themeMode, ThemeMode.dark);
      expect(prefs.data['yougc.theme'], 'dark');
    });

    testWidgets('valeur mémorisée inconnue : repli sur le système', (
      tester,
    ) async {
      prefs.data['yougc.theme'] = 'neon';
      prefs.data['yougc.language'] = 'klingon';
      await open(tester);

      expect(
        tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
        ThemeMode.system,
      );
      expect(text('Réglages'), findsWidgets);
    });
  });

  group('mes informations', () {
    testWidgets('modifier prénom, nom et téléphone', (tester) async {
      final h = await open(tester, '/settings/account');

      expect(text('user@example.com'), findsNothing, reason: 'champ');
      expect(find.widgetWithText(TextFormField, 'Camille'), findsOneWidget);

      await h.type('Prénom', 'Camille-Anne');
      await tapLabel(tester, 'Enregistrer');

      expect(account.updates.single, {
        'firstName': 'Camille-Anne',
        'lastName': 'Durand',
        'phone': '+33 6 12 34 56 78',
      });
      expect(text('Informations enregistrées.'), findsOneWidget);
    });

    testWidgets('téléphone invalide : rien n’est envoyé', (tester) async {
      final h = await open(tester, '/settings/account');

      await h.type('Téléphone', 'abc');
      await tapLabel(tester, 'Enregistrer');

      expect(account.updates, isEmpty);
    });

    testWidgets('refus du serveur : message traduit', (tester) async {
      account.updateFailure = problem(500, 'INTERNAL_ERROR');
      await open(tester, '/settings/account');

      await tapLabel(tester, 'Enregistrer');

      expect(find.textContaining('English detail'), findsNothing);
      expect(text('Informations enregistrées.'), findsNothing);
    });
  });

  group('mes données', () {
    testWidgets('l’export est enregistré tel que le serveur l’a envoyé', (
      tester,
    ) async {
      await open(tester);

      await tapLabel(tester, 'Télécharger mes données');

      expect(account.exports, 1);
      final file = saver.saved.single;
      expect(file.fileName, endsWith('.json'));
      expect(file.mimeType, 'application/json');
      expect(utf8.decode(file.bytes), account.exportJson);
      expect(text('Fichier enregistré.'), findsOneWidget);
    });

    testWidgets('annulation de l’enregistrement : pas de succès affiché', (
      tester,
    ) async {
      saver.result = false;
      await open(tester);

      await tapLabel(tester, 'Télécharger mes données');

      expect(text('Fichier enregistré.'), findsNothing);
    });
  });

  group('suppression du compte', () {
    Future<void> openDialog(WidgetTester tester) async {
      await tapLabel(tester, 'Supprimer mon compte');
      expect(text('Supprimer votre compte ?'), findsOneWidget);
    }

    testWidgets('le mot de passe est obligatoire', (tester) async {
      await open(tester);
      await openDialog(tester);

      await tapLabel(tester, 'Supprimer définitivement');

      expect(text('Ce champ est obligatoire.'), findsOneWidget);
      expect(account.erasures, isEmpty);
    });

    testWidgets('annuler ne supprime rien', (tester) async {
      await open(tester);
      await openDialog(tester);

      await tapLabel(tester, 'Annuler');

      expect(account.erasures, isEmpty);
      expect(text('Supprimer votre compte ?'), findsNothing);
    });

    testWidgets('mot de passe correct : compte effacé, retour à la connexion', (
      tester,
    ) async {
      final h = await open(tester);
      await openDialog(tester);

      await h.type('Mot de passe pour confirmer', 'Passw0rdx');
      await tapLabel(tester, 'Supprimer définitivement');

      expect(account.erasures.single, {'password': 'Passw0rdx'});
      expect(h.store.data['yougc.access_token'], isNull);
      expect(h.store.data['yougc.refresh_token'], isNull);
      expect(find.widgetWithText(AppButton, 'Se connecter'), findsOneWidget);
      // Pas d'appel de déconnexion : le compte n'existe plus.
      expect(server.to('POST /api/v1/auth/logout'), isEmpty);
    });

    testWidgets('engagements en cours : le serveur dit lesquels', (
      tester,
    ) async {
      account.erasureResult = problem(
        422,
        'ACCOUNT_HAS_OPEN_OBLIGATIONS',
        errors: [
          {'field': 'bookings', 'code': 'X', 'message': 'en'},
          {'field': 'funds', 'code': 'X', 'message': 'en'},
        ],
      );
      final h = await open(tester);
      await openDialog(tester);

      await h.type('Mot de passe pour confirmer', 'Passw0rdx');
      await tapLabel(tester, 'Supprimer définitivement');

      expect(text('Suppression impossible pour le moment'), findsOneWidget);
      expect(text('Des réservations sont en cours.'), findsOneWidget);
      expect(text('Des fonds sont encore en séquestre.'), findsOneWidget);
      expect(text('Des campagnes sont en cours.'), findsNothing);
      // La session reste ouverte.
      expect(h.store.data['yougc.access_token'], isNotNull);
    });

    testWidgets('mauvais mot de passe : message traduit', (tester) async {
      account.erasureResult = problem(400, 'INVALID_PASSWORD');
      final h = await open(tester);
      await openDialog(tester);

      await h.type('Mot de passe pour confirmer', 'faux');
      await tapLabel(tester, 'Supprimer définitivement');

      expect(text('Mot de passe incorrect.'), findsOneWidget);
      expect(find.textContaining('English detail'), findsNothing);
    });
  });
}
