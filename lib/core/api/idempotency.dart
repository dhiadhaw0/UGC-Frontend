import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

/// Clés `Idempotency-Key` des opérations sensibles (création de booking,
/// paiements, remboursements).
///
/// Règle du backend : **une clé par intention**, générée une seule fois quand
/// l'utilisateur appuie sur le bouton et **réutilisée à chaque nouvel essai**
/// tant que le résultat n'est pas connu. Rejouer la même clé avec la même
/// requête renvoie la réponse mémorisée sans nouvel effet ; une requête
/// différente exige une autre clé.
///
/// L'intention est un texte stable décrivant la requête (ex.
/// `booking:<briefId>:<teamId>`) : deux requêtes différentes n'ont jamais la
/// même clé, un double appui retombe sur la même.
class IdempotencyKeys {
  new([Uuid? uuid]) : _uuid = uuid ?? const Uuid();

  final Uuid _uuid;
  final Map<String, String> _keys = {};

  /// Clé de l'intention [intent] (créée au premier appel, puis conservée).
  String keyFor(String intent) => _keys.putIfAbsent(intent, _uuid.v4);

  /// À appeler quand le résultat est **confirmé** (succès) : une nouvelle
  /// intention identique recevra alors une nouvelle clé.
  void complete(String intent) => _keys.remove(intent);

  bool hasPending(String intent) => _keys.containsKey(intent);
}

final idempotencyKeysProvider = Provider<IdempotencyKeys>(
  (ref) => IdempotencyKeys(),
);
