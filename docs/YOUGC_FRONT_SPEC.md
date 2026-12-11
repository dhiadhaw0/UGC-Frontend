# YouGC — Front Flutter (transcription condensée du PDF du 19 nov. 2026)

> Transcription fidèle des décisions du PDF « YouGC — Front Flutter » (24 pages), sans les prompts de phase (déjà donnés par
> le propriétaire). En cas de conflit avec `openapi.json`, voir `ECARTS_SPEC_CONTRAT.md` : le contrat l'emporte.

## 1. Périmètre
Une seule base Flutter (iOS, Android, web), trois expériences selon `userType` : **Marque** (mobile + web), **Créateur** (mobile d'abord),
**Admin** (web). Après connexion, l'app charge le « shell » du rôle (onglets marque, onglets créateur, menu latéral admin) ; séparables en
flavors plus tard. Le front ne parle qu'à l'API (REST `/api/v1` + STOMP `/ws`), jamais à la base, à l'IA ni à Stripe sauf PaymentSheet.
- MVP = F0–F6 : connexion/profils, catalogue, Smart Brief 5 questions, 3 équipes + BUILD, booking, chat, paiement escrow, livraison/validation,
  notifications, back-office minimal. Ensuite F7–F9 : campagnes UGC (assistant 7 étapes, shortlist, dashboard, analytics), logistique, finitions.
- Hors périmètre : édition vidéo, hors-ligne complet (lectures récentes en cache seulement), tablette optimisée.

## 2. Stack
Flutter + Dart 3 ; `flutter_riverpod` + `riverpod_annotation` ; `go_router` ; `dio` ; client généré `openapi_generator` (dart-dio) ;
`freezed` + `json_serializable` ; `flutter_secure_storage` ; `shared_preferences` ; `stomp_dart_client` ; `flutter_stripe` (PaymentSheet) +
`url_launcher` (onboarding Stripe créateur) ; `firebase_core/messaging` + `flutter_local_notifications` ; `file_picker`, `image_picker`,
`video_player`, `cached_network_image` ; `fl_chart` ; `app_links` ; `flutter_localizations` + `intl` (ARB FR/EN) ;
`very_good_analysis`, `mocktail`, `alchemist`, `integration_test` ; `sentry_flutter`. Versions non figées : prendre la dernière stable.
Flutter pur (pas FlutterFlow). Cibles : Android/iOS prioritaires ; web pour admin et marque sur desktop (mise en page adaptative).

## 3. Architecture
Présentation (pages, widgets, routes) → Application (Riverpod) → Domaine/repositories (freezed, enums, erreurs → `AppException`) → Données
(client Dio généré, STOMP, upload). Services du noyau partagés : session/jetons, paiement Stripe, notifications/liens, fichiers (URL présignée).

## 4. Structure
```
lib/ main_dev.dart main_staging.dart main_prod.dart
  app/            App, routeur, thème, shells par rôle
  core/ api/ auth/ config/ errors/ realtime/ storage/ notifications/
  design_system/  tokens, thème clair/sombre, composants
  l10n/           app_fr.arb, app_en.arb
  features/ auth profile catalog brief matching booking chat payment delivery ugc analytics notifications reviews admin
            (chacune : data/ domain/ application/ presentation/)
openapi/ (schéma + script de génération) · test/ · integration_test/
```
Conventions : page → provider → repository → client ; 3 états AsyncValue (+ « vide » pour listes) ; aucun texte/couleur/taille en dur ;
statuts = enums Dart, affichage centralisé dans un fichier par enum ; 3 points d'entrée.

## 5. Écrans (routes go_router)
**Commun** : `/` splash, `/login`, `/register`, `/verify-email`, `/forgot-password`, `/notifications`, `/settings` (langue, thème, déconnexion, suppression du compte).
**Marque** : `/brand` accueil · `/brand/profile` · `/brand/catalog` · `/brand/brief/new` (5 questions, barre de progression, brouillon) ·
`/brand/brief/:id/teams` (3 cartes comparables) · `/brand/brief/:id/build` (recherche, panier, total) · `/creator/:id` · `/brand/bookings` ·
`/brand/bookings/:id` · `.../pay` · `/chat/:conversationId` · `.../deliveries` · `.../review` · `/brand/ugc/new` (7 étapes) · `/brand/ugc/:id/brief` ·
`.../shortlist` · `/brand/ugc/:id` (dashboard) · `.../review` · `.../report`.
**Créateur** : `/creator` · `/creator/me` · `/creator/me/portfolio` · `.../availability` · `.../payout` · `.../ugc` · `/creator/invitations` ·
`/creator/missions` · `/creator/missions/:id/deliver` · `.../shipping` · `/creator/earnings` · `/chat/:conversationId`.
**Admin (web)** : `/admin` · `/admin/creators` · `/admin/payments` · `/admin/disputes` · `/admin/catalog` · `/admin/curated`.

## 6. Parcours
Production classique : catalogue → Smart Brief → 3 propositions/BUILD → booking + invitations → paiement séquestre (après acceptation de tous)
→ chat → livraison/revue → fonds libérés + avis/litige. Campagne UGC : assistant 7 étapes → brief IA éditable → shortlist Brand Fit →
offres → dashboard → livraisons/revue → insights → rapport (PDF/CSV) + paiement.

## 7. État et énumérations
Enums = miroir du backend (générés), valeur `unknown` par défaut. Une extension par enum centralise : libellé traduit, couleur sémantique, icône,
**actions disponibles selon le rôle** (l'écran ne décide jamais seul d'un bouton). Exemples : BookingStatus PENDING (marque : annuler ; créateur :
accepter/refuser) · CONFIRMED (chat) · IN_PROGRESS (créateur : livrer) · DELIVERED (marque : approuver/réviser) · COMPLETED (avis) · DISPUTED (voir le
litige) · CANCELLED (aucune) ; PaymentStatus ESCROWED/RELEASED ; DeliveryStatus REVISION_REQUESTED ; CreatorCampaignStatus PENDING.
Riverpod : `sessionProvider` (Notifier global) ; AsyncNotifier/FutureProvider.family pour les données ; listes paginées `fetchMore()` ; formulaires
multi-étapes = Notifier local (brouillon envoyé au serveur à chaque étape) ; StreamProvider pour le temps réel. Après action : **invalider et relire**.

## 8. Intégrations
- **Session** : jetons en secure storage ; intercepteur Bearer ; sur 401, un seul `POST /auth/refresh` partagé (verrou), rejeu, déconnexion si échec ;
  redirections : non connecté → `/login`, e-mail non vérifié → `/verify-email`, sinon accueil du rôle ; créateur non validé → écran « profil en cours de
  validation » ; erreurs RFC 7807 → `AppException` traduite, erreurs de champ sous le champ.
- **Chat STOMP** : `/ws` avec jeton ; abonnement `/topic/conversations/{id}` ; envoi `/app/chat.send` ; reconnexion avec attente croissante + relecture REST ;
  messages SYSTEM distincts ; accusés de lecture quand l'écran est visible ; pagination vers le haut.
- **Stripe** : `POST /bookings/{id}/pay` + `Idempotency-Key` → `clientSecret` → PaymentSheet → relire `GET .../payment` jusqu'à `ESCROWED` (délai max,
  message clair) ; ne jamais inventer le résultat. Créateur : `POST /creators/me/payout-account` → lien d'onboarding → retour par lien profond → relire l'état.
- **Upload** : presign → PUT direct S3 avec Dio (progression, annulation, reprise manuelle) → confirmation ; taille/type validés avant envoi ; aperçus locaux.
- **Push/liens** : permission après connexion, jeton FCM → `POST /devices` ; notification = type + ids → `app_links` + go_router ; premier plan = notif locale.
- **Langues** : FR/EN, ARB à paramètres, `intl` pour dates/nombres/devises (devise renvoyée par le backend).

## 9. Design system et UX
Tokens (pas d'identité visuelle fixée : palette à choisir plus tard) : couleurs (primaire, secondaire, fond, surface, texte, texte secondaire, bordure ; sémantiques
succès/attention/critique/info), typographie (titre, sous-titre, corps, légende, chiffre), espacements 4/8/12/16/24/32, rayons, ombres rares, mise en page
adaptative (liste seule sur mobile, liste+détail sur desktop). Thème clair/sombre dès le départ.
Composants d'abord : boutons (principal, secondaire, destructif, chargement), champs avec erreur, sélecteurs, cartes (créateur, proposition, booking, membre),
badge de statut, barre de progression d'assistant, récapitulatif de prix, lecteur média, sélecteur de fichiers avec progression, vues chargement/vide/erreur/hors
connexion, graphiques de campagne.
Règles : Smart Brief = une question/écran, suggestion par défaut, retour, brouillon conservé, < 2 min ; 3 propositions = mêmes lignes dans le même ordre, une seule
action principale par carte ; actions irréversibles = récapitulatif + confirmation, pas de double clic ; montants avec devise, 2 décimales, « en séquestre »/« libéré »
visible ; accessibilité : cibles ≥ 48 px, contraste, Semantics, texte suivant la taille système, rien porté par la couleur seule.

## 10. Qualité et publication
Tests : unitaires (repositories, enums, prix, formulaires), providers (ProviderContainer), widgets (4 états), visuels (alchemist, clair/sombre FR/EN), intégration
(connexion, brief → équipe, invitation, upload), contrat (régénérer le client, vérifier qu'il compile). Environnements dev/staging/prod via `--dart-define` (API,
clé publique Stripe, Firebase), identifiants d'app distincts, aucun secret serveur. CI GitHub Actions : analyze, tests, génération + diff vide, build Android et web.
Distribution : Firebase App Distribution, TestFlight, admin web sur hébergeur statique. Stores : suppression de compte dans `/settings`, règles Apple/Google sur
les paiements à vérifier. Perf : images en cache, `ListView.builder` paginé, vidéos chargées à la demande, uploads avec reprise, Sentry sans données personnelles.

## 11. Phases
F0 socle (projet, structure, thème, routeur, flavors, CI, client généré) · F1 auth et rôles · F2 profils, catalogue, portfolio, recherche · F3 Smart Brief, 3 propositions,
BUILD, booking · F4 bookings, invitations, chat, push · F5 paiement (PaymentSheet, ESCROWED, onboarding Stripe, gains) · F6 livraison, revue, avis, litiges ·
F7 campagnes UGC · F8 logistique + admin web · F9 finition. Chaque phase : app lancée, `flutter analyze` propre, tests verts, parcours vérifié sur émulateur.
