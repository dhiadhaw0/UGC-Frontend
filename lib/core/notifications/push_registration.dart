import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/auth/session_state.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/features/auth/application/session_controller.dart';
import 'package:yougc/features/notifications/data/notification_repository.dart';
import 'package:yougc_api/yougc_api.dart';

/// Source du jeton push de l'appareil (FCM).
///
/// Une interface : le branchement de Firebase (projet, `google-services.json`,
/// `GoogleService-Info.plist`, clés web) dépend de fichiers de configuration
/// que seul le propriétaire du projet Firebase peut fournir. Tant qu'ils
/// manquent, [NoPushTokenSource] est utilisé : l'app fonctionne, sans push, et
/// les notifications restent lisibles dans l'app.
abstract interface class PushTokenSource {
  /// Demande la permission puis renvoie le jeton ; `null` si indisponible ou
  /// refusé.
  Future<String?> requestToken();

  /// Nouveau jeton après rotation.
  Stream<String> get onTokenRefresh;
}

class NoPushTokenSource implements PushTokenSource {
  const new();

  @override
  Future<String?> requestToken() async => null;

  @override
  Stream<String> get onTokenRefresh => const Stream.empty();
}

final pushTokenSourceProvider = Provider<PushTokenSource>(
  (ref) => const NoPushTokenSource(),
);

/// Plateforme transmise à `POST /devices`.
DevicePlatform currentDevicePlatform() {
  if (kIsWeb) return DevicePlatform.WEB;
  return defaultTargetPlatform == TargetPlatform.iOS
      ? DevicePlatform.IOS
      : DevicePlatform.ANDROID;
}

/// Enregistre le jeton push auprès du backend (`POST /devices`) à chaque
/// ouverture de session et à chaque rotation du jeton. Un échec n'a aucune
/// conséquence visible : l'enregistrement sera retenté à la prochaine session.
///
/// Le jeton ne sert qu'à cet appel : jamais journalisé, jamais stocké.
final Provider<void> pushRegistrationProvider = Provider<void>((ref) {
  final source = ref.watch(pushTokenSourceProvider);
  StreamSubscription<String>? refreshes;

  Future<void> register(String token) async {
    try {
      await ref
          .read(notificationRepositoryProvider)
          .registerDevice(token: token, platform: currentDevicePlatform());
    } on ApiFailure {
      // Retenté à la prochaine session.
    }
  }

  Future<void> start() async {
    final token = await source.requestToken();
    if (token != null) await register(token);
    refreshes = source.onTokenRefresh.listen((t) => unawaited(register(t)));
  }

  ref
    ..listen(sessionProvider, (previous, next) {
      final wasIn = previous is SessionSignedIn;
      if (next is SessionSignedIn && next.user.emailVerified && !wasIn) {
        unawaited(start());
      }
      if (next is! SessionSignedIn) {
        unawaited(refreshes?.cancel());
        refreshes = null;
      }
    }, fireImmediately: true)
    ..onDispose(() => unawaited(refreshes?.cancel()));
});
