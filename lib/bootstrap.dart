import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:yougc/app/app.dart';
import 'package:yougc/core/config/app_config.dart';
import 'package:yougc/core/notifications/fcm_push_token_source.dart';
import 'package:yougc/core/notifications/push_registration.dart';
import 'package:yougc/core/observability/sentry_scrubber.dart';
import 'package:yougc/core/preferences/app_preferences.dart';

/// Démarre l'application pour un environnement donné.
///
/// Les erreurs non gérées sont journalisées **sans donnée personnelle**. Si
/// `SENTRY_DSN` est défini, elles sont aussi envoyées à Sentry après
/// nettoyage (`SentryScrubber` : ni utilisateur, ni requête, ni e-mail, ni
/// jeton) ; sans DSN rien ne quitte l'appareil.
Future<void> bootstrap(AppEnvironment environment) async {
  final config = AppConfig.fromEnvironment(environment);

  Future<void> start() async {
    WidgetsFlutterBinding.ensureInitialized();
    // Web : URL sans « # », pour que les liens des e-mails du backend
    // (`/verify-email?token=…`, `/reset-password?token=…`) ouvrent la bonne
    // page. Sans effet sur mobile. En production, le serveur web doit renvoyer
    // `index.html` pour toute route inconnue.
    usePathUrlStrategy();

    FlutterError.onError = (details) {
      FlutterError.presentError(details);
      debugPrint('FlutterError: ${details.exceptionAsString()}');
    };

    final prefs = await SharedPreferences.getInstance();
    final push = await createPushTokenSource();

    runApp(
      ProviderScope(
        // Riverpod 3 relance seul un provider en erreur : on le coupe, une
        // requête ne doit jamais être rejouée sans que l'utilisateur le décide.
        retry: (retryCount, error) => null,
        overrides: [
          appConfigProvider.overrideWithValue(config),
          preferencesStoreProvider.overrideWithValue(
            SharedPreferencesStore(prefs),
          ),
          pushTokenSourceProvider.overrideWithValue(push),
        ],
        child: const YouGcApp(),
      ),
    );
  }

  if (config.sentryDsn.isNotEmpty) {
    await SentryFlutter.init((options) {
      options
        ..dsn = config.sentryDsn
        ..environment = environment.name
        ..sendDefaultPii = false
        ..attachScreenshot = false
        ..attachViewHierarchy = false
        ..tracesSampleRate = 0
        ..beforeSend = SentryScrubber.beforeSend
        ..beforeBreadcrumb = SentryScrubber.beforeBreadcrumb;
    }, appRunner: start);
    return;
  }

  await runZonedGuarded<Future<void>>(start, (error, stack) {
    debugPrint('Unhandled error: ${error.runtimeType}');
  });
}
