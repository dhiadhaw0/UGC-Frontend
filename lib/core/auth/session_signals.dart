import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/auth/auth_result.dart';

/// Pont entre la couche réseau et la session.
///
/// L'intercepteur Dio (core/api) prévient la session sans la connaître : la
/// session s'abonne ici. Évite une dépendance du noyau vers les fonctionnalités.
class SessionSignals {
  /// Un rafraîchissement a réussi (jetons déjà enregistrés).
  void Function(AuthResult result)? onRefreshed;

  /// Le serveur a refusé le rafraîchissement : la session est terminée.
  void Function()? onExpired;
}

final sessionSignalsProvider = Provider<SessionSignals>(
  (ref) => SessionSignals(),
);
