import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/preferences/app_preferences.dart';

/// Langue envoyée au serveur (inscription, réglages) : `fr`, `en` ou `ar`.
void main() {
  testWidgets('une langue choisie est envoyée telle quelle', (tester) async {
    expect(serverLocaleCode(AppLanguage.fr), 'fr');
    expect(serverLocaleCode(AppLanguage.en), 'en');
    expect(serverLocaleCode(AppLanguage.ar), 'ar');
  });

  testWidgets('« Système » suit l’appareil, repli français', (tester) async {
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);

    tester.platformDispatcher.localesTestValue = [const Locale('en', 'US')];
    expect(serverLocaleCode(AppLanguage.system), 'en');

    tester.platformDispatcher.localesTestValue = [const Locale('fr', 'TN')];
    expect(serverLocaleCode(AppLanguage.system), 'fr');

    tester.platformDispatcher.localesTestValue = [const Locale('ar', 'TN')];
    expect(serverLocaleCode(AppLanguage.system), 'ar');

    // Langue que le serveur ne gère pas (allemand…) : français.
    tester.platformDispatcher.localesTestValue = [const Locale('de', 'DE')];
    expect(serverLocaleCode(AppLanguage.system), 'fr');

    tester.platformDispatcher.localesTestValue = [];
    expect(serverLocaleCode(AppLanguage.system), 'fr');
  });
}
