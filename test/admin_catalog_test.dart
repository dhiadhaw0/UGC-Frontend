import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/preferences/app_preferences.dart';
import 'package:yougc_api/yougc_api.dart';

import 'helpers/admin_catalog_fixtures.dart';
import 'helpers/ui_helpers.dart';

/// Catalogue en écriture et paramètres lisibles : le serveur juge, l'écran
/// saisit, envoie et explique les refus.
void main() {
  group('paramètres', () {
    testWidgets('affiche la valeur actuelle et préremplit le formulaire', (
      tester,
    ) async {
      final (server, backend) = adminCatalog();
      await openAt(tester, server, '/admin/settings');

      expect(text('Valeurs actuelles'), findsOneWidget);
      expect(text('10'), findsOneWidget);
      expect(text('ugc_min_creators'), findsOneWidget);

      await tester.tap(find.byType(ListTile).first);
      await tester.pump();
      expect(
        tester.widget<TextField>(find.byType(TextField).first).controller!.text,
        '10',
      );
      await tester.enterText(find.byType(TextField).first, '12');
      await tapLabel(tester, 'Enregistrer le paramètre');
      await tester.pumpAndSettle();
      expect(backend.settingWrites.single['value'], '12');
      // la liste est relue : la valeur affichée est celle du serveur
      expect(text('12'), findsWidgets);
    });
  });

  group('types de production', () {
    testWidgets('liste les types, actifs ou non', (tester) async {
      final (server, _) = adminCatalog();
      await openAt(tester, server, '/admin/catalog/types');

      expect(text('Portrait'), findsOneWidget);
      expect(text('Campagne signature'), findsOneWidget);
      expect(text('Désactivé'), findsOneWidget);
    });

    testWidgets('« Catalogue » mène aux types et aux tailles', (tester) async {
      final (server, _) = adminCatalog();
      await openAt(tester, server, '/admin/catalog');

      expect(
        text(
          'Les métiers, les catégories, les paliers de budget et les tailles S, M et L sont fixés par l’application : en ajouter demande une mise à jour du code et de la base de données.',
        ),
        findsOneWidget,
      );
      await tapLabel(tester, 'Types de production');
      expect(text('Nouveau type'), findsOneWidget);
    });

    testWidgets('modifie un type : désactivation envoyée au serveur', (
      tester,
    ) async {
      final (server, backend) = adminCatalog();
      await openAt(tester, server, '/admin/catalog/types/t1');

      await tester.ensureVisible(find.byType(SwitchListTile).first);
      await tester.tap(find.byType(SwitchListTile).first);
      await tester.pump();
      await tapLabel(tester, 'Enregistrer');
      await tester.pumpAndSettle();

      expect(backend.typeWrites.single['active'], false);
      expect(backend.typeWrites.single['name'], 'Portrait');
      expect(text('Type enregistré.'), findsOneWidget);
    });

    testWidgets('création : validation locale, nom pris expliqué', (
      tester,
    ) async {
      final (server, backend) = adminCatalog();
      await openAt(tester, server, '/admin/catalog/types/new');

      await tapLabel(tester, 'Enregistrer');
      expect(text('Ce champ est obligatoire.'), findsWidgets);
      expect(text('Ajoutez au moins un métier.'), findsOneWidget);
      expect(backend.typeWrites, isEmpty);

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Nom'),
        'portrait',
      );
      await tapLabel(tester, 'Ajouter un métier');
      await tester.tap(find.byType(DropdownButtonFormField<CreativeRole>).last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Photographe').last);
      await tester.pumpAndSettle();
      await tapLabel(tester, 'Enregistrer');
      await tester.pumpAndSettle();

      expect(backend.typeWrites.single['name'], 'portrait');
      expect(text('Un type de production porte déjà ce nom.'), findsOneWidget);
    });

    testWidgets('une campagne ne propose pas la constitution libre', (
      tester,
    ) async {
      final (server, _) = adminCatalog();
      await openAt(tester, server, '/admin/catalog/types/t2');
      expect(
        text(
          'Une production de campagne se réserve par propositions (jamais en constitution libre).',
        ),
        findsOneWidget,
      );
    });
  });

  group('tailles de campagne', () {
    testWidgets('liste puis modifie une taille', (tester) async {
      final (server, backend) = adminCatalog();
      await openAt(tester, server, '/admin/catalog/sizes');
      expect(text('Taille S'), findsOneWidget);
      expect(text('Photos : 5 à 10'), findsOneWidget);

      await tapLabel(tester, 'Modifier');
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Budget maximal'),
        '2800',
      );
      await tapLabel(tester, 'Enregistrer');
      await tester.pumpAndSettle();
      expect(backend.sizeWrites.single['maxBudget'], 2800);
      expect(backend.sizeWrites.single['roles'], isNotEmpty);
      expect(text('Taille enregistrée.'), findsOneWidget);
    });

    testWidgets('un minimum au-dessus du maximum est refusé avant l’envoi', (
      tester,
    ) async {
      final (server, backend) = adminCatalog();
      await openAt(tester, server, '/admin/catalog/sizes/s1');
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Photos au minimum'),
        '50',
      );
      await tapLabel(tester, 'Enregistrer');
      await tester.pump();
      expect(
        text('Un minimum ne peut pas dépasser son maximum.'),
        findsOneWidget,
      );
      expect(backend.sizeWrites, isEmpty);
    });

    testWidgets('le chevauchement refusé par le serveur est expliqué', (
      tester,
    ) async {
      final (server, _) = adminCatalog();
      await openAt(tester, server, '/admin/catalog/sizes/s1');
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Budget maximal'),
        '5000',
      );
      await tapLabel(tester, 'Enregistrer');
      await tester.pumpAndSettle();
      expect(
        text('Cette plage de budget chevauche une autre taille de campagne.'),
        findsOneWidget,
      );
    });
  });

  group('accessibilité', () {
    for (final path in [
      '/admin/settings',
      '/admin/catalog',
      '/admin/catalog/types',
      '/admin/catalog/types/t1',
      '/admin/catalog/sizes',
      '/admin/catalog/sizes/s1',
    ]) {
      for (final scale in [1.0, 2.0]) {
        testWidgets('$path à ${scale * 100} % : aucun débordement', (
          tester,
        ) async {
          tester.platformDispatcher.textScaleFactorTestValue = scale;
          addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
          final (server, _) = adminCatalog();
          await openAt(tester, server, path);
          expect(tester.takeException(), isNull);
        });
      }
    }

    testWidgets('arabe : titre traduit, pas de débordement à 150 %', (
      tester,
    ) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final prefs = MemoryPreferencesStore()..data['yougc.language'] = 'ar';
      final (server, _) = adminCatalog();
      await openAt(
        tester,
        server,
        '/admin/catalog/types',
        overrides: [preferencesStoreProvider.overrideWithValue(prefs)],
      );
      expect(find.text('أنواع الإنتاج'), findsWidgets);
      expect(tester.takeException(), isNull);
    });
  });
}
