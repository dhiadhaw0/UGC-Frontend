import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/auth/auth_result.dart';
import 'package:yougc/core/auth/session_signals.dart';
import 'package:yougc/core/auth/session_state.dart';
import 'package:yougc/core/auth/token_store.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/features/auth/data/auth_repository.dart';

/// Session de l'utilisateur : lue par le routeur pour ses redirections.
///
/// Les données propres à un utilisateur doivent être des providers
/// `autoDispose` (ou surveiller ce provider) : elles disparaissent ainsi à la
/// déconnexion et ne fuient pas vers le compte suivant.
class SessionNotifier extends Notifier<SessionState> {
  @override
  SessionState build() {
    final signals = ref.read(sessionSignalsProvider)
      ..onRefreshed = _onRefreshed
      ..onExpired = _onExpired;
    ref.onDispose(() {
      signals
        ..onRefreshed = null
        ..onExpired = null;
    });
    unawaited(Future.microtask(restore));
    return const SessionState.restoring();
  }

  TokenStore get _tokens => ref.read(tokenStoreProvider);
  AuthRepository get _repository => ref.read(authRepositoryProvider);

  /// Au démarrage : rafraîchit la session enregistrée (`POST /auth/refresh`).
  ///
  /// - aucun jeton → déconnecté ;
  /// - refus du serveur → jetons effacés, déconnecté ;
  /// - réseau ou serveur indisponible → jetons conservés, « Réessayer ».
  Future<void> restore() async {
    final stored = await _tokens.read();
    if (stored == null) {
      state = const SessionState.signedOut();
      return;
    }
    state = const SessionState.restoring();
    try {
      final result = await _repository.refresh(stored.refreshToken);
      await _tokens.write(result.tokens);
      state = SessionState.signedIn(result.user);
    } on ApiFailure catch (failure) {
      final temporary =
          failure.isNetwork ||
          failure.isRateLimited ||
          (failure.status ?? 0) >= 500;
      if (temporary) {
        state = SessionState.restoreFailed(failure);
      } else {
        await _tokens.clear();
        state = const SessionState.signedOut();
      }
    }
  }

  /// Connexion. Lève [ApiFailure] (identifiants, e-mail non vérifié, compte
  /// verrouillé, rôle non géré…) ; la session n'est ouverte qu'en cas de succès.
  Future<void> signIn({required String email, required String password}) async {
    final result = await _repository.login(email: email, password: password);
    await _tokens.write(result.tokens);
    state = SessionState.signedIn(result.user);
  }

  /// Déconnexion : immédiate côté app, puis révocation du jeton côté serveur
  /// (au mieux : un échec réseau n'empêche pas de se déconnecter).
  Future<void> signOut() async {
    final stored = await _tokens.read();
    await _tokens.clear();
    state = const SessionState.signedOut();
    if (stored == null) return;
    try {
      await _repository.logout(stored.refreshToken);
    } on ApiFailure {
      // Le jeton expirera de lui-même : rien d'autre à faire.
    }
  }

  /// Ferme la session sans appel réseau (compte effacé : plus de jeton à
  /// révoquer, l'appel échouerait).
  Future<void> signOutLocal() async {
    await _tokens.clear();
    state = const SessionState.signedOut();
  }

  void _onRefreshed(AuthResult result) {
    if (state is SessionSignedIn) state = SessionState.signedIn(result.user);
  }

  void _onExpired() {
    state = const SessionState.signedOut();
  }
}

final sessionProvider = NotifierProvider<SessionNotifier, SessionState>(
  SessionNotifier.new,
);
