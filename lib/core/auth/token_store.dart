import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/storage/secure_store.dart';

/// Jeton d'accès (15 min) et jeton de rafraîchissement (rotation).
///
/// `toString` est volontairement muet : un jeton ne doit jamais finir dans un
/// journal.
class TokenPair {
  const new({required this.accessToken, required this.refreshToken});

  final String accessToken;
  final String refreshToken;

  @override
  String toString() => 'TokenPair(<redacted>)';
}

/// Jetons de la session : stockage sécurisé + cache mémoire (le Keystore est
/// lent, et chaque requête lit le jeton d'accès).
class TokenStore {
  new(this._backend);

  static const _accessKey = 'yougc.access_token';
  static const _refreshKey = 'yougc.refresh_token';

  final SecureKeyValueStore _backend;
  TokenPair? _cache;
  bool _loaded = false;

  Future<TokenPair?> read() async {
    if (!_loaded) {
      final access = await _backend.read(_accessKey);
      final refresh = await _backend.read(_refreshKey);
      // Une écriture ou un effacement survenu pendant la lecture l'emporte.
      if (!_loaded) {
        _cache = access != null && refresh != null
            ? TokenPair(accessToken: access, refreshToken: refresh)
            : null;
        _loaded = true;
      }
    }
    return _cache;
  }

  Future<void> write(TokenPair tokens) async {
    _cache = tokens;
    _loaded = true;
    await _backend.write(_accessKey, tokens.accessToken);
    await _backend.write(_refreshKey, tokens.refreshToken);
  }

  /// Efface les jetons (déconnexion, session expirée).
  Future<void> clear() async {
    _cache = null;
    _loaded = true;
    await _backend.delete(_accessKey);
    await _backend.delete(_refreshKey);
  }
}

final tokenStoreProvider = Provider<TokenStore>(
  (ref) => TokenStore(ref.watch(secureStoreProvider)),
);
