import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/app/router.dart';

/// Chemin de l'app pour un lien entrant (`yougc://app/chat/123`,
/// `https://…/verify-email?token=…`), ou `null` si le lien n'est pas autorisé.
///
/// **Liste blanche** : un lien externe ne peut jamais ouvrir autre chose que
/// ces écrans (rien d'admin, aucun paramètre inattendu). Le routeur applique
/// ensuite la session et le rôle (un lien qui n'est pas pour son rôle renvoie à
/// l'accueil). Seul `token` est conservé en paramètre.
String? routeForDeepLink(Uri uri) {
  if (uri.scheme != 'yougc' && uri.scheme != 'https') return null;
  final path = uri.path.length > 1 && uri.path.endsWith('/')
      ? uri.path.substring(0, uri.path.length - 1)
      : uri.path;
  if (path.isEmpty || !_allowed.any((re) => re.hasMatch(path))) return null;
  final token = uri.queryParameters['token'];
  if (_withToken.contains(path)) {
    if (token == null || token.isEmpty || !_tokenShape.hasMatch(token)) {
      return null;
    }
    return Uri(path: path, queryParameters: {'token': token}).toString();
  }
  return path;
}

const Set<String> _withToken = {'/verify-email', '/reset-password'};

// Les jetons du backend sont opaques : lettres, chiffres, `-`, `_`, `.`, `~`.
final RegExp _tokenShape = RegExp(r'^[A-Za-z0-9\-_.~]{8,512}$');

final List<RegExp> _allowed = [
  RegExp(r'^/verify-email$'),
  RegExp(r'^/reset-password$'),
  RegExp(r'^/notifications$'),
  RegExp(r'^/chat/[A-Za-z0-9-]+$'),
  RegExp(r'^/brand/bookings/[A-Za-z0-9-]+$'),
  RegExp(r'^/creator/bookings/[A-Za-z0-9-]+$'),
  RegExp(r'^/creator/invitations$'),
  RegExp(r'^/brand/ugc/[A-Za-z0-9-]+$'),
  RegExp(r'^/creator/offers/[A-Za-z0-9-]+$'),
  RegExp(r'^/creator/me/payout$'),
  // Projet d'une réservation : tableau, jalon, fichiers, contrats (jamais « new » ni « edit »), rendez-vous, calendrier.
  RegExp(
    r'^/(?:brand|creator)/bookings/[A-Za-z0-9-]+/project(?:/(?:files|contracts|meetings|calendar))?$',
  ),
  RegExp(
    r'^/(?:brand|creator)/bookings/[A-Za-z0-9-]+/project/(?:files|contracts)/(?!new$)[A-Za-z0-9-]+$',
  ),
  RegExp(
    r'^/(?:brand|creator)/bookings/[A-Za-z0-9-]+/project/(?!new$)[A-Za-z0-9-]+$',
  ),
  RegExp(r'^/(?:brand|creator)/agenda$'),
  // Pages publiques d'une marque et d'un créateur.
  RegExp(r'^/(?:brands|creators)/[A-Za-z0-9-]+$'),
];

/// Source des liens entrants (système d'exploitation). Remplaçable en test.
abstract interface class DeepLinkSource {
  /// Lien qui a lancé l'app, s'il y en a un.
  Future<Uri?> initialLink();

  /// Liens reçus pendant que l'app tourne.
  Stream<Uri> get links;
}

class AppLinksSource implements DeepLinkSource {
  const new();

  @override
  Future<Uri?> initialLink() => AppLinks().getInitialLink();

  @override
  Stream<Uri> get links => AppLinks().uriLinkStream;
}

/// Aucune source (web : le navigateur ouvre déjà l'URL du routeur).
class NoDeepLinkSource implements DeepLinkSource {
  const new();

  @override
  Future<Uri?> initialLink() async => null;

  @override
  Stream<Uri> get links => const Stream.empty();
}

final deepLinkSourceProvider = Provider<DeepLinkSource>(
  (ref) => kIsWeb ? const NoDeepLinkSource() : const AppLinksSource(),
);

/// Ouvre l'écran voulu quand un lien autorisé arrive.
final Provider<void> deepLinkHandlerProvider = Provider<void>((ref) {
  final source = ref.watch(deepLinkSourceProvider);

  void open(Uri uri) {
    final route = routeForDeepLink(uri);
    if (route != null) ref.read(routerProvider).go(route);
  }

  unawaited(
    source
        .initialLink()
        .then((uri) {
          if (uri != null) open(uri);
        })
        .onError<Object>((_, _) {}),
  );
  final subscription = source.links.listen(open, onError: (Object _) {});
  ref.onDispose(() => unawaited(subscription.cancel()));
});
