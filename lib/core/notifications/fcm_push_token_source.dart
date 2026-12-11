import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:yougc/core/notifications/push_registration.dart';

/// Jeton push FCM (Firebase Cloud Messaging).
///
/// Ne s'utilise que si Firebase est configuré (`google-services.json`,
/// `GoogleService-Info.plist`) : voir [createPushTokenSource].
class FcmPushTokenSource implements PushTokenSource {
  const new();

  @override
  Future<String?> requestToken() async {
    final messaging = FirebaseMessaging.instance;
    final settings = await messaging.requestPermission();
    final granted =
        settings.authorizationStatus == AuthorizationStatus.authorized ||
        settings.authorizationStatus == AuthorizationStatus.provisional;
    if (!granted) return null;
    // `getToken` est marqué obsolète au profit de `register()` / `onRegistered`,
    // qui livrent un identifiant d'installation (FID), pas un jeton FCM. Le
    // backend envoie via le SDK Admin avec un jeton FCM (`POST /devices`) :
    // on garde `getToken` tant que le backend n'accepte pas le FID.
    // ignore: deprecated_member_use
    return await messaging.getToken();
  }

  @override
  Stream<String> get onTokenRefresh =>
      // Même raison que pour `getToken` ci-dessus.
      // ignore: deprecated_member_use
      FirebaseMessaging.instance.onTokenRefresh;
}

/// Choisit la source du jeton au démarrage : FCM si Firebase est configuré
/// (mobile), sinon aucune. Le web n'a pas de push (clé VAPID et service worker
/// à fournir par le propriétaire du projet Firebase).
///
/// Sans fichier de configuration `Firebase.initializeApp` échoue : l'app
/// démarre quand même, sans push, et les notifications restent lisibles dans
/// l'app.
Future<PushTokenSource> createPushTokenSource() async {
  if (kIsWeb) return const NoPushTokenSource();
  try {
    await Firebase.initializeApp();
    return const FcmPushTokenSource();
  } on Object {
    return const NoPushTokenSource();
  }
}
