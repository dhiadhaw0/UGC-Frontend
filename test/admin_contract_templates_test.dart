import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/preferences/app_preferences.dart';

import 'helpers/contract_templates_fixtures.dart';
import 'helpers/f8_fixtures.dart';
import 'helpers/pump_yougc.dart';
import 'helpers/ui_helpers.dart';

(FakeTemplatesBackend, FakeServer) templatesBackend() {
  final (_, server) = adminBackend();
  return (FakeTemplatesBackend(server), server);
}

void main() {
  group('administration — modèles de contrat', () {
    testWidgets('accessible depuis « Plus »', (tester) async {
      final (_, server) = templatesBackend();
      await openAt(tester, server, '/admin/more');

      expect(text('Modèles de contrat'), findsOneWidget);
    });

    testWidgets('vide : message et bouton', (tester) async {
      final (_, server) = templatesBackend();
      await openAt(tester, server, '/admin/contract-templates');

      expect(text('Aucun modèle de contrat.'), findsOneWidget);
      expect(text('Nouveau modèle'), findsOneWidget);
    });

    testWidgets('liste : titre, code, langue, inactif', (tester) async {
      final (backend, server) = templatesBackend();
      backend
        ..seed('Cession des droits')
        ..seed('Rights assignment', language: 'en', active: false);
      await openAt(tester, server, '/admin/contract-templates');

      expect(text('Cession des droits'), findsOneWidget);
      expect(text('USAGE_RIGHTS · FR'), findsOneWidget);
      expect(text('USAGE_RIGHTS · EN'), findsOneWidget);
      expect(text('Inactif'), findsOneWidget);
    });

    testWidgets('créer un modèle : validation puis envoi', (tester) async {
      final (backend, server) = templatesBackend();
      final h = await openAt(tester, server, '/admin/contract-templates');

      await tapLabel(tester, 'Nouveau modèle');
      await tapLabel(tester, 'Enregistrer');
      expect(text('Ce champ est obligatoire.'), findsWidgets);
      expect(backend.calls, isEmpty);

      await h.type('Code (lettres majuscules et _)', 'USAGE_RIGHTS');
      await h.type('Titre du contrat', 'Cession des droits');
      await h.type(
        'Texte du contrat',
        'Entre {{BRAND_NAME}} et {{CREATOR_NAME}}, pour {{BOOKING_TITLE}}.',
      );
      await tester.pump();
      await tapLabel(tester, 'Enregistrer');

      expect(backend.calls.single.$1, 'create');
      expect(backend.calls.single.$2['code'], 'USAGE_RIGHTS');
      expect(backend.calls.single.$2['language'], 'fr');
      expect(backend.calls.single.$2['active'], true);
      expect(text('Cession des droits'), findsOneWidget);
    });

    testWidgets('variable inconnue : message localisé, brouillon conservé', (
      tester,
    ) async {
      final (backend, server) = templatesBackend();
      final h = await openAt(tester, server, '/admin/contract-templates');

      await tapLabel(tester, 'Nouveau modèle');
      await h.type('Code (lettres majuscules et _)', 'USAGE_RIGHTS');
      await h.type('Titre du contrat', 'Cession');
      await h.type(
        'Texte du contrat',
        'Bonjour {{NOM_INCONNU}}, bienvenue chez nous.',
      );
      await tester.pump();
      await tapLabel(tester, 'Enregistrer');

      expect(text('Le texte contient une variable inconnue'), findsOneWidget);
      expect(find.textContaining('English detail'), findsNothing);
      expect(backend.templates, isEmpty);
      expect(text('Bonjour {{NOM_INCONNU}}'), findsNothing); // champ, pas Text
    });

    testWidgets('même code et même langue : refus du serveur', (tester) async {
      final (backend, server) = templatesBackend();
      backend.seed('Cession des droits');
      final h = await openAt(tester, server, '/admin/contract-templates');

      await tapLabel(tester, 'Nouveau modèle');
      await h.type('Code (lettres majuscules et _)', 'USAGE_RIGHTS');
      await h.type('Titre du contrat', 'Doublon');
      await h.type(
        'Texte du contrat',
        'Texte suffisamment long pour être accepté.',
      );
      await tester.pump();
      await tapLabel(tester, 'Enregistrer');

      expect(
        text('Un modèle existe déjà avec ce code dans cette langue.'),
        findsOneWidget,
      );
    });

    testWidgets('modifier : champs préremplis, désactiver', (tester) async {
      final (backend, server) = templatesBackend();
      backend.seed('Cession des droits');
      await openAt(tester, server, '/admin/contract-templates');

      await tapLabel(tester, 'Modifier');
      expect(find.text('USAGE_RIGHTS'), findsOneWidget);
      await tester.tap(find.byType(Switch));
      await tester.pump();
      await tapLabel(tester, 'Enregistrer');

      expect(backend.calls.single.$1, 'update');
      expect(backend.calls.single.$2['active'], false);
      expect(text('Inactif'), findsOneWidget);
    });

    testWidgets('supprimer demande confirmation', (tester) async {
      final (backend, server) = templatesBackend();
      backend.seed('Cession des droits');
      await openAt(tester, server, '/admin/contract-templates');

      await tapLabel(tester, 'Supprimer');
      expect(text('Supprimer ce modèle ?'), findsOneWidget);
      await tapLabel(tester, 'Supprimer');

      expect(backend.calls.single.$1, 'delete');
      expect(text('Aucun modèle de contrat.'), findsOneWidget);
    });
  });

  group('administration — modèles de contrat — accessibilité', () {
    testWidgets('texte à 200 %', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final (backend, server) = templatesBackend();
      backend.seed('Cession des droits pour une campagne très longue à lire');
      await openAt(tester, server, '/admin/contract-templates');
      await tapLabel(tester, 'Nouveau modèle');
      expect(tester.takeException(), isNull);
    });

    testWidgets('arabe à 150 %', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final prefs = MemoryPreferencesStore()..data['yougc.language'] = 'ar';
      final (backend, server) = templatesBackend();
      backend.seed('Cession des droits');
      await openAt(
        tester,
        server,
        '/admin/contract-templates',
        overrides: [preferencesStoreProvider.overrideWithValue(prefs)],
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('cibles tactiles et libellés', (tester) async {
      final semantics = tester.ensureSemantics();
      final (backend, server) = templatesBackend();
      backend.seed('Cession des droits');
      await openAt(tester, server, '/admin/contract-templates');
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      semantics.dispose();
    });
  });
}
