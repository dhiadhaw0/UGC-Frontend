import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/auth/token_store.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc_api/yougc_api.dart';

/// Résultat d'une connexion ou d'un rafraîchissement : jetons + utilisateur.
class AuthResult {
  const new({required this.tokens, required this.user});

  /// Lit la réponse `TokenResponse` du backend.
  ///
  /// - réponse incomplète → `INVALID_RESPONSE` ;
  /// - rôle que l'app ne gère pas → `UNSUPPORTED_ROLE` (aucune session).
  factory fromResponse(TokenResponse? response) {
    final access = response?.accessToken;
    final refresh = response?.refreshToken;
    if (response == null || access == null || refresh == null) {
      throw const ApiFailure(
        kind: FailureKind.unknown,
        code: 'INVALID_RESPONSE',
      );
    }
    final user = AppUser.fromView(response.user);
    if (user == null) {
      throw const ApiFailure(
        kind: FailureKind.server,
        code: 'UNSUPPORTED_ROLE',
      );
    }
    return AuthResult(
      tokens: TokenPair(accessToken: access, refreshToken: refresh),
      user: user,
    );
  }

  final TokenPair tokens;
  final AppUser user;
}
