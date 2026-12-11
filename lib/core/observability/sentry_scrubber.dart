import 'package:sentry_flutter/sentry_flutter.dart';

/// Nettoyage des événements Sentry : **aucune donnée personnelle** ne part.
///
/// On retire l'utilisateur, la requête (URL, en-têtes, corps), les données des
/// fils d'Ariane, et on masque dans les messages d'erreur les adresses e-mail
/// et les jetons (`Bearer …`, JWT).
abstract final class SentryScrubber {
  static final RegExp _email = RegExp(r'[\w.+-]+@[\w-]+(\.[\w-]+)+');
  static final RegExp _bearer = RegExp(
    r'Bearer\s+[\w\-.~+/]+=*',
    caseSensitive: false,
  );
  static final RegExp _jwt = RegExp(r'eyJ[\w-]+\.[\w-]+\.[\w-]+');

  /// Masque e-mails et jetons dans un texte.
  static String redact(String text) => text
      .replaceAll(_bearer, 'Bearer [jeton]')
      .replaceAll(_jwt, '[jeton]')
      .replaceAll(_email, '[e-mail]');

  /// À brancher sur `SentryOptions.beforeSend`.
  static SentryEvent? beforeSend(SentryEvent event, Hint hint) {
    event
      ..user = null
      ..request = null
      ..serverName = null
      ..breadcrumbs = [
        for (final b in event.breadcrumbs ?? const <Breadcrumb>[])
          if (b.type != 'http' && b.type != 'navigation')
            Breadcrumb(
              message: b.message == null ? null : redact(b.message!),
              category: b.category,
              level: b.level,
              timestamp: b.timestamp,
            ),
      ];
    final message = event.message;
    if (message != null) {
      event.message = SentryMessage(redact(message.formatted));
    }
    for (final e in event.exceptions ?? const <SentryException>[]) {
      final value = e.value;
      if (value != null) e.value = redact(value);
    }
    return event;
  }

  /// À brancher sur `SentryOptions.beforeBreadcrumb` : les requêtes réseau et
  /// la navigation portent des URL, donc potentiellement des identifiants.
  static Breadcrumb? beforeBreadcrumb(Breadcrumb? breadcrumb, Hint hint) {
    if (breadcrumb == null) return null;
    if (breadcrumb.type == 'http' || breadcrumb.type == 'navigation') {
      return null;
    }
    return breadcrumb;
  }
}
