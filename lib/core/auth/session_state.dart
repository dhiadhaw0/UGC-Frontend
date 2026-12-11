import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/errors/api_failure.dart';

part 'session_state.freezed.dart';

/// État de la session, lu par le routeur pour ses redirections.
@freezed
sealed class SessionState with _$SessionState {
  /// Lecture des jetons et rafraîchissement au démarrage.
  const factory restoring() = SessionRestoring;

  /// Le rafraîchissement a échoué pour une raison temporaire (réseau, 5xx) :
  /// les jetons sont conservés, on propose « Réessayer ».
  const factory restoreFailed(ApiFailure failure) = SessionRestoreFailed;

  const factory signedOut() = SessionSignedOut;

  const factory signedIn(AppUser user) = SessionSignedIn;
}
