import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/auth/token_store.dart';
import 'package:yougc_api/yougc_api.dart';

/// Date d'expiration d'un JWT (`exp`), `null` si illisible.
///
/// Sert uniquement à savoir s'il faut rafraîchir avant d'ouvrir le WebSocket ;
/// la signature n'est jamais vérifiée ici (c'est le rôle du serveur).
DateTime? jwtExpiry(String token) {
  final parts = token.split('.');
  if (parts.length != 3) return null;
  try {
    final payload = utf8.decode(
      base64Url.decode(base64Url.normalize(parts[1])),
    );
    final exp = (jsonDecode(payload) as Map<String, dynamic>)['exp'];
    return exp is num
        ? DateTime.fromMillisecondsSinceEpoch(exp.toInt() * 1000, isUtc: true)
        : null;
  } on FormatException {
    return null;
  }
}

/// Jeton d'accès à présenter au CONNECT STOMP.
///
/// Le serveur ne contrôle le jeton qu'à la connexion : un jeton expiré
/// donnerait un échec sans erreur lisible. S'il expire dans moins d'une minute
/// (ou est illisible), un appel REST léger passe par l'intercepteur, qui
/// rafraîchit (un seul rafraîchissement partagé) ; on relit ensuite le jeton.
Future<String?> freshAccessToken(
  Ref ref, {
  Duration margin = const Duration(minutes: 1),
  DateTime Function() now = DateTime.now,
}) async {
  final store = ref.read(tokenStoreProvider);
  var tokens = await store.read();
  if (tokens == null) return null;
  final expiry = jwtExpiry(tokens.accessToken);
  final stale = expiry == null || expiry.difference(now().toUtc()) < margin;
  if (stale) {
    try {
      await NotificationApi(ref.read(dioProvider)).unreadCount();
    } on Object {
      // Réseau coupé ou session expirée : la tentative de connexion échouera
      // et la reconnexion réessaiera avec attente.
    }
    tokens = await store.read();
  }
  return tokens?.accessToken;
}
