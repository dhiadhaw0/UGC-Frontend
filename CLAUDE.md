# CLAUDE.md — YouGC front (Flutter)

Marketplace qui met en relation des marques et des créatifs (productions photo/vidéo et campagnes UGC de 10 à 120 créateurs),
avec paiement en séquestre, chat de groupe, livraison de fichiers et matching par IA. Ce dépôt est le **front** ; le backend
(Spring Boot) est dans `C:\Users\dhiae\OneDrive\Desktop\UGC\UGC-Backend`.

## Sources de vérité (à lire avant chaque phase)
1. `docs/openapi.json` — **contrat d'API** (jamais inventer un endpoint ou un champ ; copie de `UGC-Backend/docs/openapi.json`).
2. `docs/YOUGC_FRONT_SPEC.md` — spec du front (écrans, architecture, phases F0–F9).
3. `docs/YOUGC_BACKEND_SPEC.md` — règles métier et énumérations. `docs/BACKEND_FLUTTER_PROMPT.md` — pièges du contrat
   (idempotence, fichiers, STOMP, RFC 7807). `docs/BACKEND_DECISIONS.md` — écarts et choix du backend.
4. `docs/BACKEND_API_NOTES.md` — **règles de comportement du backend lues dans son code** (WebSocket `/ws`, CORS web, codes d'erreur,
   idempotence, paiement, fichiers, chat, notifications, enums). À relire avant chaque phase.
5. `docs/ECARTS_SPEC_CONTRAT.md` — écarts connus entre la spec front et le contrat réel, avec la décision retenue.

En cas de conflit : le contrat (`openapi.json`) l'emporte sur la spec front. Si le spec et le contrat se contredisent, ou si un
endpoint manque : **arrête-toi et dis-le ; n'invente pas.**

## Règles du projet
- Flutter stable, Dart null-safety, **une seule base de code** pour Android, iOS et web (l'admin est web).
- Architecture par fonctionnalités : `lib/features/<nom>/{data,domain,application,presentation}`, plus `lib/core` et
  `lib/design_system`, comme dans la section 4 du spec. Une page ne parle jamais à Dio : page → provider → repository → client d'API.
- État : **Riverpod**. Navigation : **go_router** avec redirections selon la session et le rôle (`userType` : BRAND, CREATOR, ADMIN).
- Réseau : **Dio + client généré depuis `docs/openapi.json`** (dart-dio). Jamais de client écrit à la main pour un endpoint déjà
  dans le contrat.
- Modèles : `freezed` + `json_serializable`. Les enums viennent du contrat et ont une valeur `unknown` par défaut.
- **Aucun texte en dur** dans les pages : tout passe par les ARB (FR par défaut, EN). **Aucune couleur, taille ou espacement en
  dur** : uniquement les tokens du design system.
- Jetons uniquement dans `flutter_secure_storage`. Aucun secret serveur dans l'app. Rien de personnel dans les logs
  (ni jeton, ni e-mail, ni adresse).
- Chaque page gère ses 4 états : chargement, vide, erreur avec « Réessayer », données.
- Le backend est la seule source de vérité des statuts : après une action, on **invalide les providers et on relit**.
- Argent : jamais de `double` pour calculer ; l'app ne calcule ni commission ni remboursement ni score, elle affiche le serveur.
  `Idempotency-Key` (UUID v4 généré une fois par intention, réutilisé aux nouvelles tentatives) sur création de booking,
  `pay` (booking et campagne) et remboursements. Un paiement n'est « réussi » que quand le serveur le dit (`ESCROWED`).
- Erreurs : RFC 7807 → `AppException`/`ApiFailure` avec le champ `code` mappé vers un message localisé ; ne jamais afficher `detail` brut.
- Fichiers : presign → PUT direct (en-têtes exacts) → enregistrement avec `storageKey` ; `scanStatus` ≠ `CLEAN` = pas de lien ;
  URL pré-signées jamais mises en cache durablement.
- Trois points d'entrée `main_dev/main_staging/main_prod` + `--dart-define` (`API_BASE_URL`, `STRIPE_PUBLISHABLE_KEY`, …).

## Méthode de travail
- Une phase à la fois, dans l'ordre (F0 → F9). Au début : plan de 10 lignes max.
- Fin de phase : `flutter analyze` sans avertissement, tests écrits et verts, puis un court compte rendu (fait / manque /
  endpoints absents / décisions). Une phase touchant l'argent s'arrête pour relecture humaine.
- Ne jamais pousser (`git push`) ; commits clairs seulement quand demandé.

## Environnement de cette machine
- Flutter 3.50.1 est installé dans `C:\src\flutter` et **n'est pas dans le PATH global** : préfixer avec
  `$env:Path = "C:\src\flutter\bin;" + $env:Path` (PowerShell) ou `export PATH="/c/src/flutter/bin:$PATH"` (bash).
- Android : SDK 36 présent mais `cmdline-tools` manquants et licences non acceptées (`flutter doctor --android-licenses`, à faire par
  le propriétaire). iOS : impossible sur Windows. Web (Chrome) : OK.
- **Encodage** : les fichiers sont en UTF-8 sans BOM. Ne jamais réécrire un fichier avec `Get-Content -Raw` + `WriteAllText` sous
  PowerShell 5.1 (relit en ANSI → accents corrompus). Utiliser les outils Edit/Write, ou `[IO.File]::ReadAllText` + `UTF8Encoding($false)`.

## Particularités de Flutter 3.50 (vérifiées en F0)
- `package:flutter/material.dart` est **déprécié** : importer `package:material_ui/material_ui.dart` (il ré-exporte `widgets.dart`).
  Pour les délégués de langue : `GlobalMaterialLocalizations` vient de `material_ui`, `GlobalCupertinoLocalizations` de `cupertino_ui` ;
  n'importer de `flutter_localizations` que `GlobalWidgetsLocalizations` (`show`), sinon import ambigu.
- Syntaxe de constructeur raccourcie (`const new(...)`, `factory fromEnvironment(...)`) appliquée par `dart fix` : c'est volontaire.
- `dart fix --apply` peut supprimer un argument « redondant » (ex. `String.fromEnvironment` évalué à `''`) : toujours relire son diff.
- Sous `flutter test` la langue système par défaut est **l'anglais** : fixer `localesTestValue` pour les tests en français.

## Acquis de la phase F1 (à respecter ensuite)
- **Client généré** : ses chemins contiennent déjà `/api/v1` → le Dio vise `AppConfig.serverOrigin` (origine sans chemin), jamais `apiBaseUrl`.
  Les méthodes ont parfois des noms peu parlants (`CreatorProfileApi.me1()`) : toujours les envelopper dans un repository.
- **Erreurs** : toute erreur Dio devient `ApiFailure` (`core/errors`) ; un repository enveloppe ses appels dans `guardApi`. Les messages
  viennent de `failureMessage` / `fieldViolationMessage` (`failure_messages.dart`) : **chaque phase y ajoute les `code` de ses écrans**
  (liste dans `docs/BACKEND_API_NOTES.md` §2). Un `code` inconnu a un repli par statut HTTP.
- **Session** : `sessionProvider` (`features/auth/application`). Les données propres à un utilisateur doivent être des providers
  `autoDispose` pour disparaître à la déconnexion. Redirections : `redirectForSession` (`lib/app/route_guard.dart`, fonction pure testée).
- **Formulaires** : un contrôleur `ActionNotifier` par écran (`autoDispose`) ; bouton désactivé pendant l'appel ; erreurs serveur sous le champ.
- **Riverpod 3** relance seul un provider en erreur : désactivé dans `bootstrap` (`retry: (_, _) => null`) ; à reproduire dans tout `ProviderContainer` de test.
- **Tests** : `test/helpers/fakes.dart` (faux serveur HTTP, stockage mémoire) et `pump_yougc.dart` (app complète contre un faux backend).
  Dans les tests, importer **`package:material_ui/material_ui.dart`** (pas `flutter/material.dart` : types différents, `find.byType` ne trouve rien).
- Ne jamais lancer `dart fix --apply` à la racine sans vérifier qu'il n'a pas modifié `packages/yougc_api` (code généré).

## Acquis de la phase F2 (à respecter ensuite)
- **Messages ARB à plusieurs paramètres** : sans métadonnées, `gen-l10n` classe les paramètres par ordre **alphabétique**
  (`availabilityRange(end, start)`), une inversion silencieuse. Toujours déclarer `@clé: {placeholders: {…}}` **dans l'ordre voulu**
  et typé (`String`, `int`) dans `app_fr.arb` (le gabarit), puis vérifier la signature générée.
- **Envoi de fichiers** : `UploadService` (`core/storage`) = presign → PUT direct (en-têtes signés exacts, **jamais** de Bearer, client Dio
  sans intercepteur) → confirmation. Une reprise repart de zéro (nouvelle URL). Les files d'envoi sont des contrôleurs `autoDispose` qui
  annulent leurs envois à la fermeture de l'écran. Le choix de fichiers passe par `FilePickService` (remplaçable en test).
- **Dates** : le client généré envoie les `LocalDate` du corps en `yyyy-MM-ddT00:00:00.000` (Jackson l'accepte tant que le `DateTime` est
  **local**, jamais UTC) ; les paramètres de requête passent par `DateQueryInterceptor` (`yyyy-MM-dd`).
- **Montants** : `formatMoney` (`core/format`), toujours 2 décimales et le symbole de devise. Saisie : `FormValidators.parseMoney`.
- **Listes paginées** : `Paged<T>` + un `AsyncNotifier` avec `fetchMore()` (pas de doublon, échec = liste conservée + « Réessayer »,
  critères changés pendant l'appel = résultat ignoré). L'écran vérifie après chaque rendu si la liste est assez remplie.
- **`ApiFailure`** : `DioExceptionType.unknown` sans réponse = erreur locale (`LOCAL_ERROR`), **pas** « réseau coupé ».
- **Écrans de détail** : `context.push` (bouton retour) ; `context.go` seulement pour changer d'onglet.
- Dans les tests, un chemin absolu (`https://storage.test/...`) apparaît tel quel dans `RequestOptions.path` ; les routes du `FakeServer`
  se terminant par `*` se comparent en préfixe sur « MÉTHODE URL ».

## Acquis de la phase F3 (à respecter ensuite)
- **Contrat corrigé** : `openapi/prepare_spec.mjs` répare la collision `BriefView` (brief UGC → `UgcBriefView`, brief de production réinjecté). Toujours régénérer via `bash openapi/generate.sh`, jamais à la main. À supprimer quand le backend aura renommé son record.
- **Idempotence** : `IdempotencyKeys` (`core/api/idempotency.dart`) — `keyFor(intention)` renvoie la même clé tant que `complete(intention)` n'a pas été appelé (succès confirmé). À réutiliser pour `pay` et les remboursements (F5).
- **Brief** : `PUT /briefs` fusionne (on ne peut pas vider un champ) ; le type de production est figé après création. La soumission lance le matching en synchrone. Les 422 `BRIEF_INVALID` portent `errors[{field,code,message}]` ; `stepOfField` associe un champ à son écran.
- **Choix d'équipe** : select (409 `PROPOSAL_ALREADY_SELECTED` toléré) puis `POST /bookings` avec clé d'idempotence ; la clé survit à un échec.
- **Panier BUILD** : `TeamBasketController` sérialise/coalesce les envois, revient au dernier état confirmé sur 422, max 8 ; totaux et budget restant viennent du serveur. `CreatorSearchPane(onOpen, actionBuilder)` est réutilisable pour toute recherche de créateurs.
- **Tests** : `test/helpers/f3_fixtures.dart` (`FakeBriefBackend`) simule brief, propositions, panier et booking ; les montants se comparent après normalisation des espaces insécables.
- `dart fix --apply test` est sûr ; sur `lib`, relire le diff (constructeurs `const new`, `unawaited` supprimés, familles de providers mal typées).

## Acquis de la phase F4 (à respecter ensuite)
- **Réservations** : `BookingPermissions.of(role, booking, myCreatorId)` (`features/booking/domain`) décide des boutons (annuler, chat, répondre à l'invitation) ; l'écran ne décide jamais seul. `BookingActionsController` relit **après chaque action, réussie ou refusée** (`bookingByIdProvider`, historique, listes, invitations). Un créateur ne voit ni total ni frais ni le tarif des autres (le serveur renvoie `null`) : n'afficher que ce qui est fourni.
- **Invitations** : pas d'endpoint dédié (voir ECARTS §F4) → `pendingInvitationsProvider`. Un nouvel écran créateur qui a besoin de « mes lignes » passe par `BookingView.members` filtré sur l'id de `ownCreatorProfileProvider`.
- **Chat** : REST pour l'historique et l'envoi, **STOMP seulement pour recevoir** (`ChatSocket`, interface ; `StompChatSocket` en prod, `FakeChatSocket` dans `test/helpers/f4_fixtures.dart`). Toujours fusionner par `id` (`mergeMessages`) : l'expéditeur reçoit son propre message en REST et en WebSocket ; `UPDATED` remplace. Après une reconnexion, relire la page 0. Le jeton n'est vérifié qu'au CONNECT : `freshAccessToken` rafraîchit avant chaque tentative.
- **Pièces jointes** : `FilePickService.pickAttachment()` ; `fileUrl` seulement si `scanStatus == CLEAN`. Même file d'envoi (un à la fois, annulée à la fermeture de l'écran) que le portfolio.
- **Notifications** : `routeForNotification(role, type, data)` est **la** table de liens (in-app aujourd'hui, push demain) ; un type inconnu n'ouvre rien. Compteurs relus par minuteur (pas de canal temps réel). Push : implémenter `PushTokenSource` avec FCM (config Firebase du propriétaire) et surcharger `pushTokenSourceProvider` ; `POST /devices` est déjà fait.
- **Navigation** : 5 onglets max. Une phase qui ajoute un onglet doit en retirer un ou le placer dans l'accueil.
- **Tests** : `pumpYouGc(..., chatSocket:, pushSource:)` ; `FakeF4Backend` (réservations, conversations, notifications). Une liste de puces à défilement horizontal : `ensureVisible` avant `tap`. Les paramètres de requête se lisent dans `request.uri.queryParameters` (pas `queryParameters`).

## Acquis de la phase F5 (à respecter ensuite)
- **Paiement** : `PayController(bookingId)` (`features/payment/application`) est **la** seule voie de paiement. Il enchaîne `POST /pay` (clé `pay:<bookingId>`) → feuille Stripe (`PaymentSheetService`, `core/payments`) → relecture de `GET /payment` jusqu'à `ESCROWED`. **Fermer la feuille ne prouve rien** : seul le serveur dit « payé ». La clé d'idempotence est gardée jusqu'à `ESCROWED`/`FAILED` (annulation, coupure, délai dépassé = même clé, même PaymentIntent) ; un paiement `FAILED` exige une nouvelle clé. Délai dépassé = « Vérifier le paiement » (relit, **ne repaie jamais**).
- **Montants** : le récapitulatif de paiement, `PaymentPanel` et le bouton n'affichent que `totalCost`, `platformFee`, `escrowBalance` et les parts fournis par le serveur. Un créateur reçoit `null` partout sauf sa propre part : n'afficher que ce qui est fourni.
- **Bouton** : `BookingPermissions.canPay` (marque, tous les membres actifs `ACCEPTED`, rien à pourvoir) ; le serveur revérifie (`BOOKING_NOT_READY_FOR_PAYMENT`). Sans `PaymentSheetService.isSupported` (web, clé Stripe absente) le bouton est remplacé par une explication : **pas de paiement sur le web**.
- **Compte de paiement créateur** : `/creator/me/payout` (`PayoutPage`) ; l'onboarding Stripe s'ouvre dans le navigateur (`ExternalLauncher`), l'état est relu au retour au premier plan et par « Actualiser ». Bannière sur l'accueil créateur tant que `payoutsEnabled` est faux.
- **Android natif (non vérifié, licences SDK en attente)** : `MainActivity` étend `FlutterFragmentActivity` et les thèmes `LaunchTheme`/`NormalTheme` héritent de `Theme.MaterialComponents` (exigés par `flutter_stripe`). À valider au premier build Android.
- **Tests** : `FakePaymentBackend` + `FakePaymentSheet` (`test/helpers/f5_fixtures.dart`), `pumpYouGc(overrides: f5Overrides(sheet, launcher))` ; `payPollingProvider` surchargé (`fastPolling`) pour que l'attente soit courte. Les libellés d'argent contiennent des espaces insécables : comparer après normalisation (`tapLabel`).
- **Un nouvel écran qui paie ou rembourse** passe par `IdempotencyKeys` comme `PayController` ; le remboursement (admin) arrive en F8.

## Acquis de la phase F6 (à respecter ensuite)
- **Livraison** : une livraison par créateur accepté (`GET /bookings/{id}/deliveries`, un créateur ne voit que la sienne). `DeliverController(bookingId)` envoie les fichiers **un à la fois** vers le stockage (presign `/bookings/{id}/uploads/presign`), garde les `storageKey`, puis « Soumettre » les enregistre d'un coup avec leur type (DRAFT/FINAL/RAW). Au moins un DRAFT ou FINAL (sinon 422 `NOTHING_TO_REVIEW`) ; max 20 fichiers ; la file est annulée à la fermeture de l'écran. Après une soumission, réussie **ou refusée**, on relit livraisons/réservation/historique (`refreshDeliveryData`) : le serveur tranche (ex. `DELIVERY_NOT_OPEN`).
- **Revue (marque)** : `DeliveryReviewController` — approuver (confirmation : la part du créateur est libérée **par le serveur**, définitif) ou demander une révision (commentaire obligatoire). Approbation désactivée tant qu'un fichier visible n'est pas `CLEAN` ; `revisionCount >= maxRevisions` désactive la révision. Les fichiers RAW cachés par le serveur ne sont pas affichés. Après action : relecture livraisons, réservation et paiement.
- **Permissions** : `BookingPermissions` porte aussi `showDeliveries`, `canDeliver` (créateur de l'équipe, booking actif), `canReview` (COMPLETED) et `canDispute` (IN_PROGRESS/DELIVERED, marque ou créateur de l'équipe). Aucun écran ne décide seul.
- **Avis** : `/…/bookings/:id/review` ; la marque note chaque créateur (`creatorId`), le créateur note la marque. Les avis se relisent (`GET /bookings/{id}/reviews` : ceux que j'ai écrits ou reçus, `bookingReviewsProvider`) ; côté marque ils ne portent pas le profil noté, donc `409 REVIEW_ALREADY_POSTED` reste traité comme « déjà fait ».
- **Litige** : `DisputeSection` (motif obligatoire, explication « les fonds sont gelés »). Les litiges se relisent (`bookingDisputesProvider`, `campaignCreatorDisputesProvider`) : `DisputeSection` affiche leur état et la décision, et masque le bouton tant qu'un litige est en cours ; la décision (admin) se prend en F8 côté back-office.
- **Tests** : `FakeDeliveryBackend` (`test/helpers/f6_fixtures.dart`) simule livraisons, presign + PUT, approbation, révision, avis et litige ; `FakeFilePicker.next` sert aussi à `pickDeliveryFiles`. Les boutons d'une carte dupliquée (un avis par créateur) : viser `.first` explicitement.

## Acquis de la phase F7 (à respecter ensuite)
- **Campagne UGC** : `UgcRepository` (`features/ugc/data`) est le seul accès aux endpoints `/ugc/*`, `/creators/me/ugc-profile` et aux statistiques ; exception assumée : `report` lit les octets bruts du PDF/CSV (le client généré les décode en texte). Providers dans `ugc_providers.dart`, tous `autoDispose`.
- **Assistant** : `CampaignWizardController(campaignId?)` garde les réponses **sur l'appareil** (le serveur exige une grandeur de taille pour créer). Une seule grandeur (`creators` | `budget` | `reach`) part vers `estimate` et la création ; le plan affiché est celui du serveur et s'invalide quand la grandeur change. `CampaignDraft` est pur et testé.
- **Actions de la marque** : `CampaignActionsController(campaignId)` (brief, présélection, offres, annulation, revue des contenus) relit tout après **chaque** action, réussie ou refusée (`refreshCampaignData`). Un créateur passe par `OfferActionsController`, `UgcUploadController(campaignCreatorId)` (presign → PUT sans Bearer → `POST deliverables` avec la `storageKey`, annulé à la fermeture de l'écran) et `InsightRecorder`.
- **Paiement d'une campagne** : `PayController` est générique (`PayTarget = (kind: PayKind.booking|campaign, id)`) ; la clé d'idempotence est `pay:<kind>:<id>`. `PayCard(target:, total:, fee:, currency:)` sert aux deux.
- **Sections d'écran** : `AsyncValueView`/`LoadingView`/`EmptyView` occupent tout l'écran (squelettes, centrage) et **cassent** dans une `Column` qui défile ; pour une section, utiliser `InlineAsyncView` (`design_system/components`).
- **Rapport** : `FileSaveService` (`core/storage`, remplaçable en test par `FakeFileSave`) ; jamais d'écriture directe sur le disque.
- **Libellés** : `ugc_labels.dart` (objectifs, statuts de campagne, de créateur, de contenu) ; `errorMessageOf(l10n, error)` transforme n'importe quelle erreur de chargement en message localisé.
- **Navigation** : entrées « Mes campagnes UGC » (accueil marque), « Mes offres de campagne » (accueil créateur) et « Profil UGC » (profil créateur) ; aucun onglet de plus. Les écrans de détail s'ouvrent en `push`.
- **Tests** : `FakeUgcBackend` (`test/helpers/f7_fixtures.dart`) simule campagne `k1`, créateurs `cc1`/`cc2`, brief, présélection, offres, paiement (`paymentSeq`), contenus, statistiques, rapport et, côté créateur, offres et profil UGC ; `brandUgc()`/`creatorUgc()` donnent le serveur prêt. Attention au `norm` (espaces insécables U+00A0 et U+202F) et au piège « *En séquestre* » = statut de paiement **et** libellé de chiffre : les libellés doivent rester distincts.

## Acquis de la phase F8 (à respecter ensuite)
- **Expédition produit** : `ShippingSection(campaignCreatorId, asCreator)` (`features/ugc/presentation/shipping_section.dart`) sert les deux rôles ; elle est **intégrée** à l'offre du créateur (`/creator/offers/:id`, si `shipsProduct` et offre acceptée) et à la page « contenus » de la marque (`/brand/ugc/:id/creators/:ccId`, si la campagne a `shipsProduct`) : pas de route dédiée. `ShippingActionsController(ccId)` relit envoi, offres et créateurs après chaque action, réussie ou refusée. Le créateur saisit l'adresse tant que le statut est `TO_SHIP`, puis confirme la réception (`SHIPPED`/`DELIVERED`) ; la marque saisit transporteur + suivi (`TO_SHIP` **avec adresse**), puis `DELIVERED` / `LOST` (confirmation). Le dépôt de contenu du créateur est grisé tant que `shippingStatus` n'est pas `RECEIVED` (aide seulement : le serveur dit `PRODUCT_NOT_RECEIVED`).
- **Admin (web)** : `AdminRepository` (`features/admin/data`) est le seul accès à `/admin/*` et aux remboursements. Barre à 5 entrées (Accueil = tableau de bord, Créateurs, Paiements, Litiges, **Plus**) ; « Plus » (`/admin/more`) mène à briefs sur mesure, fourchettes de tarifs, paramètres, signalements, fichiers, audit et `/settings`. Un nouvel écran admin va dans « Plus », pas dans la barre. Routes sous `/admin/…` : le garde (`route_guard.dart`) refuse déjà tout non-admin.
- **Un seul contrôleur d'actions admin** : `AdminActions` (`adminActionsProvider`, `autoDispose`) ; chaque page affiche son `FailureBanner` et relit les listes après l'action, réussie ou refusée. Les écrans à formulaire appellent `reset()` à l'ouverture (état partagé). Les listes sont des `PagedNotifier` `autoDispose` familles (`adminCreatorsProvider(status)`…) ; `AdminPagedList` / `AdminFilterChips` / `AdminCard` (`admin_widgets.dart`) portent les 4 états.
- **Argent côté admin** : `refundBooking` et `removeUgcCreator` passent par `IdempotencyKeys` (intention = requête complète : `refund:<booking>:<montant|full>:<motif>`) ; la clé est gardée tant qu'aucune réponse n'est reçue (échec réseau, 503 = même clé) et rendue dès que le serveur répond. Sans montant = remboursement total de ce qui reste en séquestre ; l'app n'y calcule rien. Litiges : l'app envoie décision, motivation et pourcentage saisis (0,01–99,99, validé à la saisie) ; le serveur applique les fonds.
- **Pas de lecture** (contrat) : paramètres métier (`PUT /admin/settings/{key}` seul : l'écran n'affiche pas la valeur actuelle), ni catalogue hors fourchettes de tarifs (`GET /rate-ranges` public + `PUT /admin/rate-ranges`). Retirer un créateur de campagne (`/admin/ugc/campaign-creators/{id}/refund`) n'est proposé que depuis un litige qui porte un `campaignCreatorId` (seul endroit où l'admin le connaît).
- **Dialogues admin** : `admin_dialogs.dart` (`showAdminConfirm`, `showReasonDialog`, `showRefundDialog`, `showResolveDisputeDialog`) valident la saisie avant de rendre la main ; l'écran ne fait que transmettre.
- **Tests** : `FakeAdminBackend` / `adminBackend()` et `FakeShippingBackend` / `creatorShipping()` / `brandShipping()` (`test/helpers/f8_fixtures.dart`) ; `test/helpers/ui_helpers.dart` (`openAt`, `tapLabel`, `text`, `isEnabled`). `tapLabel` touche le **dernier** texte exact : `first: true` pour une puce de filtre dont le libellé existe aussi en pastille de statut.

## Acquis de la phase F9 (à respecter ensuite)
- **Préférences locales** : `core/preferences/app_preferences.dart` (`languageProvider`, `themeChoiceProvider`, `preferencesStoreProvider` surchargé dans `bootstrap` par SharedPreferences ; `MemoryPreferencesStore` en test). Jamais de jeton ni de donnée personnelle dans ce stockage. Une valeur inconnue retombe sur « système ».
- **Compte** : `AccountRepository` (`features/account/data`) = seul accès à `/me`, `/me/export`, `/me/erasure`. Suppression : mot de passe obligatoire, `422` = engagements en cours affichés tels que reçus, succès → `signOutLocal()`. Export : octets enregistrés tels quels via `FileSaveService` ; **annuler l'enregistrement n'affiche ni succès ni échec** (`DataExportController.export`).
- **Sentry** : actif seulement avec `--dart-define=SENTRY_DSN=…`. Toute nouvelle option Sentry passe par `SentryScrubber` ; ne jamais ajouter d'utilisateur, d'URL ni de corps de requête aux événements.
- **Liens profonds** : `routeForDeepLink` (`core/links/deep_link.dart`) est **la** liste blanche ; un nouvel écran atteignable par lien s'y ajoute avec son test. Le garde de session/rôle s'applique ensuite. Schéma natif `yougc://app/…` ; `flutter_deeplinking_enabled=false` (c'est `app_links` qui gère, pas go_router).
- **Push** : `createPushTokenSource()` choisit FCM (si Firebase est configuré) ou rien ; `pushTokenSourceProvider` reste surchargeable en test.
- **Accessibilité** : `test/f9_accessibility_test.dart` (texte à 200 %, `androidTapTargetGuideline`, `labeledTapTargetGuideline`) ; à étendre quand un écran important est ajouté. Boutons d'icône : toujours un `tooltip`/libellé sémantique.
- **Tests** : `FakeAccountBackend` (`test/helpers/f9_fixtures.dart`) simule `/me`, export et effacement ; `openAt(..., overrides:)` pour injecter préférences et enregistreur de fichiers.

## Acquis après F9 (à respecter ensuite)
- **Préférences de notification** : `NotificationGroup` (`features/notifications/domain`) regroupe les types du backend ; un test vérifie que chaque type serveur est dans une seule famille : **un nouveau `NotificationType` du backend doit y être ajouté**. La langue choisie dans les réglages est envoyée au serveur (`syncLocale`, `fr`/`en` seulement tant que le backend n'accepte pas d'autre valeur).
- **Litiges** : `DisputeSection(provider:, campaign:)` sert la réservation (`openDisputeProvider(id)`) et la part d'un créateur de campagne (`openCampaignDisputeProvider(ccId)`) ; les deux contrôleurs étendent `DisputeOpener`. Bouton visible seulement pour un créateur `ACCEPTED` (aide : le serveur tranche).
- **Mes signalements** : `/settings/reports` (`GET /reports/mine`).
- **Web** : `usePathUrlStrategy()` est actif (liens d'e-mail sans `#`) ; en production le serveur web doit renvoyer `index.html` pour toute route inconnue. En local, utiliser `flutter run -d web-server --web-port 3000` si Chrome ne se connecte pas au débogueur.
- **Liste du reste à faire** : `docs/RESTE_A_FAIRE.md`.

## Commandes
| Action | Commande |
|---|---|
| Dépendances / traductions | `flutter pub get` · `flutter gen-l10n` |
| Analyse / tests | `flutter analyze` · `flutter test` |
| Lancer (web dev, port 3000 = CORS) | `flutter run -d chrome --web-port 3000 -t lib/main_dev.dart --dart-define=API_BASE_URL=http://localhost:8080/api/v1` |
| Lancer (Android dev) | `flutter run --flavor dev -t lib/main_dev.dart --dart-define=API_BASE_URL=http://10.0.2.2:8080/api/v1` |
| Régénérer le client d'API | `bash openapi/generate.sh` (puis `flutter pub get`, `flutter test`) |
| Backend local | voir `UGC-Backend/CLAUDE.md` (`docker compose up -d` puis `./mvnw spring-boot:run`) ; Swagger : `http://localhost:8080/swagger-ui.html` |

## Acquis après F10 (à respecter ensuite)
- **Contrat enrichi par le backend** : `GET /creators/me/earnings`, `GET /ugc/offers/{id}`, `GET /bookings/{id}/reviews`, `GET …/disputes` (réservation et part de campagne), langue `ar`, champ `locale` à l'inscription. Les noms des méthodes Java du backend déterminent ceux du client généré : **un nouveau `list`/`disputes` côté backend renumérote tout le client** (`list3`, `list4`…), donc donner des noms uniques aux méthodes de contrôleur.
- **Gains** : `features/earnings` (`EarningsPage`, `/creator/me/earnings`, entrée dans le profil créateur). Totaux par devise et parts viennent du serveur ; l'app n'additionne rien. Net et commission n'existent que pour une part libérée.
- **Offre seule** : `myOfferProvider(ccId)` (`null` si 404). Toute action sur une offre invalide aussi `myOfferProvider`.
- **Langue envoyée au serveur** : `serverLocaleCode(AppLanguage)` (`core/preferences`), utilisée à l'inscription (e-mail de vérification dans la bonne langue) et dans les réglages. Le serveur accepte `fr`, `en` et `ar`, et l'app aussi (voir « Arabe » ci-dessous).
- **TND non pris en charge** : tout l'argent est en 2 décimales (`Cents.of`, `NUMERIC(12,2)`) alors que le dinar en a 3 ; ne pas proposer `TND` avant une décision sur l'argent.


## Identité visuelle (jaune / beige / noir)
- **Une seule palette** : `AppPalette` (`design_system/tokens/app_colors.dart`) — jaunes `lemon`→`bronze`, beiges `cream/linen/sand`, noirs `ink/charcoal` et `night*` (sombre). Les pages n'écrivent jamais une couleur : `context.colors`, `context.semantic` (dont `accent`, le jaune **lisible en texte**) ou ces jetons. Le jaune vif (`sun`) ne se lit pas sur du beige : texte et focus utilisent `semantic.accent` / `tertiary` (bronze/moutarde en clair). `test/design_system/brand_widgets_test.dart` vérifie les contrastes AA.
- **Composants de marque** (`design_system/components/`) : `HeroBanner` + `HeroHeader` (bandeau jaune ; boutons dedans = `AppButtonVariant.dark`), `ActionTile` (raccourci), `InitialsAvatar`, `BrandWordmark`, et `motion.dart` : `Reveal(index:)` (apparition en cascade, **animation finie** : jamais de boucle, sinon `pumpAndSettle` ne rend pas la main), `PressScale`, `CountUpText`. Tous respectent « réduire les animations ».
- Écrans de détail : `ProfileHeader` (carte noire d'un profil), `StepProgress` (segments d'étapes, sans texte visible pour ne pas doubler la pastille de statut). Listes : `Reveal(index:)` autour de chaque carte ; carte cliquable : `PressScale`. Bulles de chat : jaune = les miennes (`primary`), coin « queue » directionnel.
- Un nouvel écran d'accueil ou de liste réutilise ces composants plutôt que d'empiler des `AppButton` pleine largeur.

## Arabe et droite-à-gauche (acquis)
- **`lib/l10n/app_ar.arb`** : mêmes clés que le gabarit FR (test de parité `test/core/l10n_parity_test.dart`, paramètres `{x}` compris). Pluriels avec les formes arabes (`=1`, `=2`, `few`, `many`, `other`). Textes écrits en arabe standard, **à faire relire par un locuteur tunisien** (vocabulaire, ton). Un nouveau texte = FR + EN + AR, sinon le test échoue.
- **Langue** : `AppLanguage.ar` ; sélecteur de puces (4 choix, retour à la ligne) dans les réglages. Le sens de lecture suit la langue seul (`MaterialApp` + `Directionality`) : **jamais** `Alignment.centerRight`, `EdgeInsets.only(left/right)`, `fromLTRB` ni `Positioned(left/right)` dans une page ; utiliser `AlignmentDirectional`, `EdgeInsetsDirectional` (`start`/`end`), `fromSTEB`, `PositionedDirectional`.
- Chiffres et dates : `intl` rend les chiffres latins en arabe (usage tunisien) ; `formatMoney`/`shortDate` prennent le code de langue.
- Tests : `test/f12_arabic_test.dart` (bascule, mémorisation, RTL, pas de débordement à 150 % de texte).

## Acquis place de marché (missions, services au forfait, devis)
- **Trois chemins, une réservation directe** : embaucher un candidat (`POST /job-applications/{id}/accept`), commander une formule (`POST /gigs/{id}/orders`) et accepter une offre (`POST /quotes/{id}/accept`) créent côté serveur une réservation (`BookingView.sourceType` = `JOB`/`GIG`/`QUOTE`, `title`, `briefId` et `bookingMode` **absents**) qui se paie ensuite par le parcours habituel (`PayController`, séquestre). Aucun écran ne suppose plus qu'une réservation vient d'un brief : le titre affiché passe par `bookingDisplayTitle`.
- **Accès** : `MarketplaceRepository` (`features/marketplace/data`) est le seul accès à `/jobs`, `/gigs`, `/quotes`. Providers paginés `autoDispose` dans `marketplace_providers.dart` (`JobSearch`/`GigSearch` sont des critères immuables servant de clé de famille) ; **un seul** contrôleur d'actions, `MarketplaceActions`, qui relit tout après chaque action, réussie ou refusée. Les écrans à formulaire utilisent le mixin `ResetMarketplaceActions` (état partagé).
- **Idempotence** : `hire:<candidature>`, `order:<service>:<formule>:<consignes>` et `quote:<devis>` via `IdempotencyKeys` ; la clé survit à un échec et n'est rendue qu'au succès. Le serveur exige l'en-tête (400 `IDEMPOTENCY_KEY_REQUIRED`).
- **Statuts effectifs** : un devis dont la validité est passée arrive déjà `EXPIRED` (accepter = 409 `QUOTE_EXPIRED`, le créateur peut refaire une offre). Embaucher ferme la mission (`FILLED`) et refuse les autres candidats : le message de confirmation le dit.
- **Devis = conversation** : `QuoteView.conversationId` ouvre le chat existant (`/chat/:id`), `ConversationView.quoteId` donne son libellé dans la liste. Pas de nouvel écran de messagerie.
- **Navigation** : entrées sur l'accueil marque (missions, services, devis) et créateur (missions à pourvoir, mes services, devis) ; « Mes candidatures » depuis le tableau des missions ; « Demander un devis » et les services d'un créateur depuis son profil public (rôle marque). Aucun onglet de plus.
- **Composants génériques ajoutés** : `PagedListView` (liste paginée à 4 états, avec en-tête de filtres), `FilterChipBar`, `showConfirmDialog` (`design_system/components`) ; `MarketCard`, `MarketCreatorRow`, `OptionalDateField` (`features/marketplace/presentation`). `AdminPagedList`/`AdminFilterChips`/`showAdminConfirm` font la même chose côté admin (doublon à fusionner plus tard).
- **Notifications** : huit types ajoutés (`JOB_APPLICATION_*`, `GIG_ORDER_RECEIVED`, `QUOTE_*`) dans `routeForNotification` et dans `NotificationGroup.marketplace`. Le test de f10 liste les types du serveur : l'y ajouter à chaque nouveau type.
- **Tests** : `FakeMarketBackend` (`test/helpers/market_fixtures.dart`, `brandMarket()`/`creatorMarket()`) garde l'état en mémoire (jobs `j1`, candidatures `a1`/`a2`, service `g1`, devis `q1`) ; `test/marketplace_flow_test.dart` et `test/marketplace_accessibility_test.dart` (200 % de texte, arabe à 150 %, cibles tactiles). Un libellé de métier comme « Photographe » existe aussi dans les cartes : viser la puce (`ChoiceChip`) plutôt que `tapLabel`.


## Acquis métiers de conseil et documents (section B)
- **19 métiers** : `CreativeRole` compte 8 rôles non « production » (`MARKETING_STRATEGIST`, `COMMUNITY_MANAGER`, `COPYWRITER`, `GRAPHIC_DESIGNER`, `MOTION_DESIGNER`, `SEO_SPECIALIST`, `PAID_ADS`, `PR_INFLUENCE`). Ils ne sont dans **aucun** rôle par défaut de type de production : ils passent par la place de marché (missions, services au forfait, devis) et par la recherche de créateurs, pas par le matching de briefs. Un nouveau rôle = enum backend + migration (les CHECK de 9 colonnes) + fourchettes de tarifs + `creativeRoleLabel` + ARB FR/EN/AR (le test `creative_role_label_test.dart` échoue sinon).
- **Livrables de conseil** : un audit, un plan marketing ou un calendrier éditorial se livrent comme n'importe quelle mission, en fichiers `DOCUMENT` (PDF, docx, xlsx, pptx, txt, csv, 15 Mo). `UploadRules` est le miroir de `StorageService` : modifier les deux ensemble. Aucun lien de téléchargement tant que `scanStatus` n'est pas `CLEAN`.
- **Contrat** : `docs/openapi.json` (énumérations `CreativeRole`, agences) avait été complété à la main ; l'export réel (`OpenApiIT -Dyougc.export-docs=true`, 11 décembre 2026) est **identique** : chemins et schémas concordent.

## Acquis mode agence (section B, argent : relecture humaine requise)
- **Principe** : l'agence a pour visage le profil de son propriétaire (c'est lui le `BookingMember`). Pas de portefeuille interne : chaque membre est payé directement sur son compte Stripe, commission calculée sur **sa** part. Les parts (points de base, total toujours 10 000) sont **figées** à la création du membre de réservation (`booking_member_payout_shares`) ; le serveur les répartit à la libération (`EscrowService.transferSplit`, `ShareAllocator` : les non-propriétaires sont arrondis au centime inférieur, le propriétaire reçoit le reste). L'app n'additionne ni ne répartit rien : elle affiche les parts et versements du serveur.
- **Front** : `AgencyRepository` (`features/agency/data`) = seul accès à `/agencies*`, `/agency-invitations/*`, `/creators/{id}/agency`, `/creators/me/agency-payouts` ; `AgencyActions` (un seul contrôleur, relit tout après chaque action, réussie ou refusée ; écrans à formulaire = mixin `ResetAgencyActions`). `formatShare` / `parseShareBps` / `shareInput` (`agency_format.dart`) : calcul entier, jamais de `double` pour une saisie de part. L'écran des parts n'enregistre que si le total vaut 100 %.
- **Routes** (créateur, sans onglet de plus) : `/creator/agency` (+ `invite`, `shares`, `edit`, `payouts`), entrée « Mon agence » sur l'accueil créateur ; l'agence apparaît sur le profil public (`AgencyPublicSection`, sans pourcentages). `AGENCY_INVITATION` est dans `routeForNotification` et `NotificationGroup.account`.
- **Limites v1** : pas de partage sur les campagnes UGC, responsable de compte = désignation seule, le propriétaire ne peut ni quitter ni dissoudre. Détail dans `docs/RESTE_A_FAIRE.md` §1 ter.
- **Vérifié le 11 décembre 2026** : migrations V20/V21/V22, `AgencyIT` (12) et toute la suite d'intégration backend (496 tests) sont verts ; le contrat exporté correspond à `docs/openapi.json`.
- **Tests** : `FakeAgencyBackend` (`test/helpers/agency_fixtures.dart`, `creatorAgency()`/`brandAgency()`), `test/agency_flow_test.dart`, `test/agency_accessibility_test.dart`, `test/features/agency/agency_format_test.dart`. `MarketCard` : le badge est `Flexible` (débordement à 200 % corrigé).

## Acquis marché tunisien : argent en dinars (TND, 3 décimales)
- **Précision par devise** : backend `util/Currencies` (TND = 3, EUR = 2, liste blanche `SUPPORTED`), `Cents.of(montant, devise)` (millimes pour le TND, centimes pour l'EUR). Un montant plus précis que sa devise est **refusé**, jamais arrondi (`422 AMOUNT_PRECISION_INVALID` ; devise inconnue = `422 CURRENCY_NOT_SUPPORTED`). Colonnes d'argent en `NUMERIC(12,3)` (V22) : un montant en euro se lit `12.340`. Front : `currencyDecimals`, `formatMoney` (3 décimales pour le TND), `moneyInputText` (préremplissage sans arrondi à 2 décimales) ; la saisie accepte 3 décimales, le serveur tranche selon la devise.
- **Un seul point de bascule** : `Currencies.PLATFORM` (aujourd'hui `"EUR"`) fournit la devise de tous les nouveaux enregistrements (entités). Avant ce travail, `Booking`, `Brief`, missions, services et devis n'avaient **jamais** de devise assignée : tout était en EUR par défaut.
- **Ne pas passer `PLATFORM` à `"TND"` avant d'avoir résolu l'encaissement** : la page d'aide Stripe liste les devises à 3 décimales encaissables (BHD, JOD, KWD, OMR) **sans le TND** ; il faut le confirmer dans le Dashboard Stripe ou avec leur support. Stripe sait *verser* en TND (Tunisie pays de versement, virement local SIBTEL) mais l'éligibilité de la plateforme est décidée par Stripe. Voir `docs/RESTE_A_FAIRE.md` § « Paiement en Tunisie ».
- **Build backend** : compiler **hors OneDrive**. OneDrive touche `target/` pendant l'écriture et produit des `.class` tronqués (tests qui ne compilent pas, `NoClassDefFoundError`), de façon non déterministe. Copie de travail : `C:\build\UGC-Backend` (copier `src` et `pom.xml`, jamais `target`). `maven-compiler-plugin` est aussi fixé à 3.14.1 (la 3.14.0 écrivait des classes vides avec le JDK 21.0.12).
- **Tests d'intégration backend** : Docker Desktop doit tourner ; ils partagent une base entre tests d'une même classe, donc toute assertion SQL doit être limitée au paiement ou à la réservation testés (pas de `count(*)` global).
