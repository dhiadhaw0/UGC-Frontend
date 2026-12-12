# Notifications push (Firebase) — à faire par le propriétaire du projet Firebase

**État** : tout le code existe des deux côtés, mais **aucun push réel n'a été envoyé ni reçu** : il faut un projet
Firebase, que seul le propriétaire peut créer. Tant que ce n'est pas fait, les notifications restent lisibles dans l'app
(cloche) et partent par e-mail ; le push est simplement journalisé côté serveur et ignoré côté app.

## Ce qui est déjà en place
- **Backend** : `FcmPushSender` (API HTTP v1 de FCM). Variables d'environnement :
  `FCM_ENABLED=true`, `FCM_PROJECT_ID=<id du projet Firebase>`, `FCM_SERVICE_ACCOUNT_BASE64=<base64 du JSON du compte de service>`.
  `NotificationService.notify(...)` envoie l'in-app, l'e-mail puis le push **après validation de la transaction**.
- **Front** : `createPushTokenSource()` (`lib/core/notifications/fcm_push_token_source.dart`) choisit FCM si
  `Firebase.initializeApp()` réussit, sinon aucun push (l'app démarre quand même). Le jeton est enregistré par
  `POST /devices`. Un clic sur une notification suit `routeForNotification` (table unique).

## Étapes pour le propriétaire
1. Console Firebase → créer un projet → ajouter une app **Android** (`com.yougc.yougc`, suffixes `.dev` et `.staging` selon la
   variante) et une app **iOS**.
2. Compte de service : *Paramètres du projet → Comptes de service → Générer une clé privée* (fichier JSON).
   `base64 -w0 cle.json` → valeur de `FCM_SERVICE_ACCOUNT_BASE64`. **Ne jamais committer ce fichier ni cette valeur.**
3. Côté Flutter, brancher la configuration. Deux possibilités :
   - `dart pub global activate flutterfire_cli` puis `flutterfire configure` : génère `lib/firebase_options.dart` ;
     passer `options: DefaultFirebaseOptions.currentPlatform` à `Firebase.initializeApp` dans `createPushTokenSource()` ;
   - ou ajouter le plugin Gradle `com.google.gms.google-services` (+ `android/app/google-services.json`) et
     `ios/Runner/GoogleService-Info.plist`.
   Le projet Android n'a **aucun** de ces éléments aujourd'hui (le build Android n'a pas pu être vérifié : licences du SDK
   en attente).
4. iOS : activer *Push Notifications* et *Background Modes → Remote notifications* dans Xcode, et téléverser une clé APNs
   (`.p8`) dans Firebase → *Cloud Messaging*. **Impossible à faire ni à tester depuis Windows.**
5. Démarrer le backend avec les trois variables ci-dessus.
6. Vérifier : se connecter sur un appareil réel, accepter la permission, déclencher une notification (ex. réponse du
   support), constater la réception.

## Limites connues
- **Web** : pas de push (clé VAPID et service worker non fournis) ; `NoPushTokenSource` sur le web.
- `getToken()` de `firebase_messaging` est marqué obsolète : conservé car le backend envoie par jeton FCM.
- Les pushs d'une langue donnée suivent les modèles `NotificationTemplates` (FR/EN/AR) : texte arabe à faire relire.
