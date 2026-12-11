import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/router.dart';
import 'package:yougc/core/links/deep_link.dart';
import 'package:yougc/core/notifications/push_registration.dart';
import 'package:yougc/core/preferences/app_preferences.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';

/// Racine de l'application : thème, langues (FR par défaut, EN) et routeur.
class YouGcApp extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    // Enregistre l'appareil pour le push dès qu'une session s'ouvre.
    ref
      ..watch(pushRegistrationProvider)
      // Ouvre l'écran voulu quand un lien (e-mail, retour Stripe…) arrive.
      ..watch(deepLinkHandlerProvider);

    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appName,
      routerConfig: router,
      // Langue et thème choisis dans les réglages (système par défaut).
      locale: ref.watch(languageProvider).locale,
      themeMode: ref.watch(themeChoiceProvider).mode,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      // Le français est la langue par défaut si celle du système n'est pas gérée.
      localeResolutionCallback: (locale, supported) {
        for (final s in supported) {
          if (s.languageCode == locale?.languageCode) return s;
        }
        return const Locale('fr');
      },
    );
  }
}
