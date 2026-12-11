import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Stockage clé/valeur des préférences d'affichage (langue, thème).
///
/// **Pas** pour les jetons ni les données personnelles : ceux-là restent dans
/// `flutter_secure_storage`.
abstract interface class PreferencesStore {
  String? read(String key);
  Future<void> write(String key, String value);
  Future<void> remove(String key);
}

class MemoryPreferencesStore implements PreferencesStore {
  new([Map<String, String>? initial]) : data = {...?initial};

  final Map<String, String> data;

  @override
  String? read(String key) => data[key];

  @override
  Future<void> write(String key, String value) async => data[key] = value;

  @override
  Future<void> remove(String key) async => data.remove(key);
}

class SharedPreferencesStore implements PreferencesStore {
  const new(this._prefs);

  final SharedPreferences _prefs;

  @override
  String? read(String key) => _prefs.getString(key);

  @override
  Future<void> write(String key, String value) async {
    await _prefs.setString(key, value);
  }

  @override
  Future<void> remove(String key) async {
    await _prefs.remove(key);
  }
}

/// Surchargé au démarrage par le stockage réel ; mémoire par défaut (tests).
final preferencesStoreProvider = Provider<PreferencesStore>(
  (ref) => MemoryPreferencesStore(),
);

/// Langue choisie : celle du système (repli français) ou une langue précise.
enum AppLanguage {
  system(null),
  fr(Locale('fr')),
  en(Locale('en')),
  ar(Locale('ar'));

  new(this.locale);

  /// `null` : suit le système.
  final Locale? locale;
}

/// Code de langue à envoyer au serveur (`fr`, `en` ou `ar`, les trois que le
/// backend accepte) : celle choisie, sinon celle de l'appareil, à défaut le
/// français. Sert aux e-mails et aux notifications.
String serverLocaleCode(AppLanguage language) => switch (language) {
  AppLanguage.fr => 'fr',
  AppLanguage.en => 'en',
  AppLanguage.ar => 'ar',
  AppLanguage.system => switch (WidgetsBinding
      .instance
      .platformDispatcher
      .locales
      .firstOrNull
      ?.languageCode) {
    'en' => 'en',
    'ar' => 'ar',
    _ => 'fr',
  },
};

/// Thème choisi.
enum AppThemeChoice {
  system(ThemeMode.system),
  light(ThemeMode.light),
  dark(ThemeMode.dark);

  new(this.mode);

  final ThemeMode mode;
}

const String _languageKey = 'yougc.language';
const String _themeKey = 'yougc.theme';

T _parse<T extends Enum>(List<T> values, String? raw, T fallback) {
  for (final v in values) {
    if (v.name == raw) return v;
  }
  return fallback;
}

/// Langue de l'application, mémorisée sur l'appareil.
class LanguageController extends Notifier<AppLanguage> {
  @override
  AppLanguage build() => _parse(
    AppLanguage.values,
    ref.read(preferencesStoreProvider).read(_languageKey),
    AppLanguage.system,
  );

  Future<void> select(AppLanguage language) async {
    state = language;
    await ref.read(preferencesStoreProvider).write(_languageKey, language.name);
  }
}

final NotifierProvider<LanguageController, AppLanguage> languageProvider =
    NotifierProvider<LanguageController, AppLanguage>(LanguageController.new);

/// Thème de l'application, mémorisé sur l'appareil.
class ThemeController extends Notifier<AppThemeChoice> {
  @override
  AppThemeChoice build() => _parse(
    AppThemeChoice.values,
    ref.read(preferencesStoreProvider).read(_themeKey),
    AppThemeChoice.system,
  );

  Future<void> select(AppThemeChoice choice) async {
    state = choice;
    await ref.read(preferencesStoreProvider).write(_themeKey, choice.name);
  }
}

final NotifierProvider<ThemeController, AppThemeChoice> themeChoiceProvider =
    NotifierProvider<ThemeController, AppThemeChoice>(ThemeController.new);
