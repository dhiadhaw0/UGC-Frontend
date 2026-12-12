import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/preferences/app_preferences.dart';

import 'helpers/f2_fixtures.dart';
import 'helpers/f9_fixtures.dart';
import 'helpers/pump_yougc.dart';
import 'helpers/ui_helpers.dart';

/// Arabe : langue choisissable, texte traduit, mise en page de droite à gauche.
void main() {
  late MemoryPreferencesStore prefs;
  late FakeServer server;

  setUp(() {
    prefs = MemoryPreferencesStore();
    server = brandServer();
    FakeAccountBackend(server);
  });

  Future<YouGcHarness> open(WidgetTester tester, String path) => openAt(
    tester,
    server,
    path,
    overrides: [preferencesStoreProvider.overrideWithValue(prefs)],
  );

  TextDirection directionOf(WidgetTester tester) =>
      Directionality.of(tester.element(find.byType(Scaffold).first));

  testWidgets('choisir « العربية » traduit l’app, passe en RTL, se mémorise', (
    tester,
  ) async {
    await open(tester, '/settings');
    expect(directionOf(tester), TextDirection.ltr);

    await tapLabel(tester, 'العربية');

    expect(text('الإعدادات'), findsWidgets);
    expect(text('Réglages'), findsNothing);
    expect(directionOf(tester), TextDirection.rtl);
    expect(prefs.data['yougc.language'], 'ar');
  });

  testWidgets('l’arabe mémorisé est repris au démarrage', (tester) async {
    prefs.data['yougc.language'] = 'ar';
    await open(tester, '/settings');

    expect(text('الإعدادات'), findsWidgets);
    expect(directionOf(tester), TextDirection.rtl);
  });

  testWidgets('revenir au français rétablit la gauche-droite', (tester) async {
    prefs.data['yougc.language'] = 'ar';
    await open(tester, '/settings');

    await tapLabel(tester, 'Français');

    expect(text('Réglages'), findsWidgets);
    expect(directionOf(tester), TextDirection.ltr);
  });

  for (final path in [
    '/brand',
    '/settings',
    '/settings/account',
    '/brand/creators',
  ]) {
    testWidgets('$path en arabe, texte à 150 % : aucun débordement', (
      tester,
    ) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      prefs.data['yougc.language'] = 'ar';

      await open(tester, path);

      expect(tester.takeException(), isNull);
      expect(directionOf(tester), TextDirection.rtl);
    });
  }

  testWidgets('accueil marque en arabe : bandeau et tuiles traduits', (
    tester,
  ) async {
    prefs.data['yougc.language'] = 'ar';
    await open(tester, '/brand');

    expect(text('أطلق إنتاجك القادم'), findsWidgets);
    expect(text('حملاتي UGC'), findsOneWidget);
    expect(text('تصفّح الكتالوج'), findsOneWidget);
  });
}
