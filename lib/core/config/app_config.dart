import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Environnement d'exécution : un point d'entrée `main_<env>.dart` par valeur.
enum AppEnvironment {
  dev,
  staging,
  prod;

  bool get isProd => this == AppEnvironment.prod;
}

/// Configuration injectée au démarrage.
///
/// Les valeurs viennent de `--dart-define` (aucun secret serveur dans l'app :
/// seule la clé *publique* Stripe est autorisée).
class AppConfig {
  const new({
    required this.environment,
    required this.apiBaseUrl,
    this.stripePublishableKey = '',
    this.sentryDsn = '',
  });

  /// Lit la configuration depuis `--dart-define`.
  ///
  /// `String.fromEnvironment` doit être appelé avec des littéraux : on le fait
  /// ici, au même endroit, pour tous les points d'entrée.
  factory fromEnvironment(AppEnvironment environment) {
    const apiBaseUrl = String.fromEnvironment(
      'API_BASE_URL',
      defaultValue: 'http://10.0.2.2:8080/api/v1',
    );
    const stripeKey = String.fromEnvironment('STRIPE_PUBLISHABLE_KEY');
    const sentryDsn = String.fromEnvironment('SENTRY_DSN');
    return AppConfig(
      environment: environment,
      apiBaseUrl: apiBaseUrl,
      // Sans --dart-define l'analyseur évalue la constante à '' et la juge
      // « redondante » : l'argument est pourtant indispensable à l'exécution.
      // ignore: avoid_redundant_argument_values
      stripePublishableKey: stripeKey,
      // Même raison que ci-dessus : valeur vide sans --dart-define.
      // ignore: avoid_redundant_argument_values
      sentryDsn: sentryDsn,
    );
  }

  final AppEnvironment environment;

  /// Racine REST, par exemple `https://api.yougc.com/api/v1`.
  final String apiBaseUrl;

  /// Clé publique Stripe (`pk_...`). Jamais de clé secrète ici.
  final String stripePublishableKey;

  /// DSN Sentry (public). Vide : aucun rapport d'erreur n'est envoyé.
  final String sentryDsn;

  /// Origine du serveur (`https://hôte:port`), sans chemin.
  ///
  /// Le client généré porte déjà le préfixe `/api/v1` dans chacun de ses
  /// chemins : le Dio doit donc pointer sur l'origine, sinon l'URL serait
  /// doublée (`/api/v1/api/v1/...`). [apiBaseUrl] peut contenir ou non
  /// `/api/v1`.
  String get serverOrigin => Uri.parse(apiBaseUrl).origin;

  /// Adresse du WebSocket STOMP.
  ///
  /// Le backend expose `/ws` à la **racine** de l'hôte (pas sous `/api/v1`) et
  /// en STOMP natif, sans SockJS : `http` → `ws`, `https` → `wss`.
  Uri get webSocketUri {
    final api = Uri.parse(apiBaseUrl);
    return Uri(
      scheme: api.scheme == 'https' ? 'wss' : 'ws',
      host: api.host,
      port: api.hasPort ? api.port : null,
      path: '/ws',
    );
  }
}

/// Fournisseur de la configuration. Surchargé dans `bootstrap`.
final appConfigProvider = Provider<AppConfig>(
  (ref) => throw StateError(
    'appConfigProvider doit être surchargé au démarrage (voir bootstrap).',
  ),
);
