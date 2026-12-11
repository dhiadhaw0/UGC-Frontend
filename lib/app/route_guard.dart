import 'package:yougc/app/routes.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/auth/session_state.dart';

/// Redirection du routeur selon la session et le rôle.
///
/// Fonction pure : renvoie le chemin vers lequel rediriger, ou `null` si
/// [path] est autorisé.
///
/// - session en cours de restauration ou en échec → écran de démarrage ;
/// - non connecté → connexion (sauf pages publiques) ;
/// - e-mail non vérifié → vérification ;
/// - connecté → accueil du rôle depuis les pages publiques, et refus des
///   espaces d'un autre rôle.
String? redirectForSession(SessionState session, String path) {
  return switch (session) {
    SessionRestoring() || SessionRestoreFailed() =>
      path == AppRoutes.splash ? null : AppRoutes.splash,
    SessionSignedOut() =>
      AppRoutes.public.contains(path) ? null : AppRoutes.login,
    SessionSignedIn(:final user) => _forUser(user, path),
  };
}

String? _forUser(AppUser user, String path) {
  if (!user.emailVerified) {
    return path == AppRoutes.verifyEmail ? null : AppRoutes.verifyEmail;
  }
  final home = AppRoutes.homeFor(user.role);

  // Un lien de réinitialisation reste utilisable même connecté.
  if (path == AppRoutes.resetPassword) return null;
  if (path == AppRoutes.splash || AppRoutes.public.contains(path)) return home;

  const owners = {
    AppRoutes.brand: AppRole.brand,
    AppRoutes.creator: AppRole.creator,
    AppRoutes.admin: AppRole.admin,
  };
  for (final entry in owners.entries) {
    final inside = path == entry.key || path.startsWith('${entry.key}/');
    if (inside && user.role != entry.value) return home;
  }
  return null;
}
