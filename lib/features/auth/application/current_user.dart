import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/auth/session_state.dart';
import 'package:yougc/features/auth/application/session_controller.dart';

/// Rôle de l'utilisateur connecté (`null` hors session).
final Provider<AppRole?> currentRoleProvider = Provider<AppRole?>((ref) {
  final session = ref.watch(sessionProvider);
  return session is SessionSignedIn ? session.user.role : null;
});

/// Identifiant de l'utilisateur connecté (`null` hors session).
final Provider<String?> currentUserIdProvider = Provider<String?>((ref) {
  final session = ref.watch(sessionProvider);
  return session is SessionSignedIn ? session.user.id : null;
});
