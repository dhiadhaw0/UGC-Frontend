# Écarts entre la spec front (PDF « YouGC — Front Flutter », 19 nov. 2026) et le contrat réel

Constat fait en comparant le PDF avec `docs/openapi.json` (108 chemins) et les documents du backend. Règle : **le contrat
l'emporte** ; chaque ligne « À valider » attend une décision du propriétaire avant la phase concernée.

## A. Endpoints que le PDF dit « à ajouter au backend » (section 5)

| PDF | État dans le contrat | Décision proposée |
|---|---|---|
| `GET /ugc/offers` | **Existe** | Utiliser tel quel (F7). |
| `GET /creators/me/missions` | Absent | Composer côté app : `GET /bookings` + `GET /ugc/offers`/`campaigns` selon rôle. **À valider**, ou l'ajouter au backend. |
| `GET /creators/me/earnings` | Absent | Dériver de `GET /bookings/{id}/payment` (`splits`) + `GET /ugc/campaigns/{id}/payment`. **À valider**. |
| `POST /briefs/{id}/curated-proposals`, `GET /admin/curated-proposals` | Remplacés par `POST /admin/briefs/{briefId}/curated-teams` et `GET /admin/briefs` | Utiliser les endpoints du contrat (F8). |
| `DELETE /me` | Remplacé par `POST /me/erasure` (mot de passe requis ; `422` liste les engagements ouverts) + `GET /me/export` | Utiliser `POST /me/erasure` (F1/F9). |

## B. Chemins ou noms différents du PDF

- Sélection d'une équipe : `POST /briefs/{briefId}/suggested-teams/{teamId}/select` (et `.../campaign-proposals/{proposalId}/select`).
- Champs en camelCase (`userType`, `clientSecret`, `accessToken`…), pas en snake_case (`user_type`, `client_secret`).
- Campagnes UGC : `POST /ugc/campaigns/estimate`, `.../offers`, `.../pay`, `.../cancel`, `.../history`, `.../creators`, `/ugc/taxonomy`.
- Expédition produit : uniquement `PUT /ugc/campaign-creators/{id}/shipping` et `POST .../shipping/received` (**pas d'expédition pour les bookings classiques**).
- Portfolio : `POST /creators/me/portfolio/presign` + `POST /creators/me/portfolio` + `DELETE .../{itemId}` (pas de `GET` dédié : lu via `GET /creators/me`).
- Inscription : `RegisterRequest` unique avec `userType`, `companyName`/`displayName`/`primaryRole` ; `POST /auth/resend-verification` existe.

## C. Fonctionnalités du contrat absentes du PDF (à planifier)

`/reports` (signaler un message / un contenu), `/admin/reports`, `/admin/files` + rescan, `/admin/audit-logs`, `/admin/settings/{key}`,
`/creators/me/social-connections` (TikTok/Instagram/YouTube — jetons jamais stockés sur l'appareil), insights manuels
`/ugc/campaign-creators/{id}/insights`, litige de part de campagne `/ugc/campaign-creators/{id}/disputes`, `scanStatus` des fichiers,
statut `REMOVED` d'un créateur de campagne, `GET /conversations`, `unread-count`, `read-all`. À répartir sur F4/F6/F7/F8.

## D. Contradictions de fond

| Sujet | PDF | Backend | Décision retenue |
|---|---|---|---|
| Structure | **Une app, trois shells** (un seul `lib/`) | `BACKEND_FLUTTER_PROMPT.md` : monorepo melos, 2 apps mobiles + admin web | **Une app** (PDF + prompt maître). |
| Taille de campagne UGC | 10 à 120 créateurs | 3 à 120 (`CLAUDE.md` backend, `/campaign-sizes`) | Lire `GET /campaign-sizes` ; ne rien coder en dur. **À valider.** |
| Smart Brief | 5 questions (une par écran) | `BriefRequest` : type + 5 réponses (objectif, style, lieu, dates, budget) + taille + mode | **Résolu** : 5 écrans = objectif · style · lieu · dates · budget ; le type vient du catalogue, le mode de l'étape des propositions (voir `BACKEND_API_NOTES.md` §8). |
| Taille de campagne UGC | 10 à 120 (PDF) | le spec backend dit « 10 à 120 » (§1) et « 3 à 120 » ailleurs ; code/README : 3 à 120 | Ne rien coder en dur ; `expectedCreators` ≥ 1 côté API ; borne affichée via l'assistant (`/ugc/campaigns/estimate`). |
| Détails du Brand Fit | « détail des 6 composantes » (shortlist) | `ShortlistEntry` ne contient que `brandFitScore` + `scoredBy` | **Absent du contrat** : afficher le score global et la source ; les 6 composantes demandent un ajout backend. |
| Paramètres plateforme | écran « Catalogue et tarifs » | `PUT /admin/settings/{key}` existe, pas de `GET` des paramètres | Afficher seulement les fourchettes (`GET /rate-ranges`) ; liste des clés connue (voir notes). |
| Chat d'un booking | route `/chat/:conversationId` | `BookingView` n'a pas d'id de conversation | Résoudre via `GET /conversations` (`bookingId`/`ugcCampaignId`). |
| Rapport PDF/CSV (web) | export | CORS n'expose que `Location` | Nom de fichier construit côté app ; sinon demander `exposedHeaders` au backend. |
| Statuts de paiement | ESCROWED, RELEASED | + `PENDING`, `PARTIALLY_RELEASED`, `REFUNDED`, `FAILED` | Tous les statuts du contrat + `unknown`. |
| Idempotence | seulement `pay` | obligatoire aussi sur création de booking, `campaigns/{id}/pay`, remboursements | Suivre le contrat. |
| Fichiers | upload + confirmation | + `scanStatus` (PENDING/CLEAN/INFECTED/ERROR), URL pré-signées courtes | Suivre le contrat. |
| Rôles | un seul rôle par shell | l'app refuse la connexion d'un rôle non géré | N/A (une seule app gère les 3). |
| Cache | « lectures récentes » | lecture seule hors ligne, jamais d'écriture financière | Idem. |

## E. Décisions prises en F1

| Sujet | Spec / contrat | Décision |
|---|---|---|
| Connexion avant vérification d'e-mail | PDF : « e-mail non vérifié → /verify-email » (session ouverte) | Le backend **refuse** la connexion (`403 EMAIL_NOT_VERIFIED`) : après inscription, pas de session ; la page de vérification est publique. La garde « connecté mais non vérifié » reste en défense. |
| Créateur non validé | PDF : « voit un écran *profil en cours de validation* » | Affiché **à la place de l'accueil** (`/creator`) d'après `GET /creators/me` (`verificationStatus`), sans bloquer les autres routes créateur : il doit pouvoir compléter profil et portfolio (F2) pour être validé. **À confirmer.** |
| `/creator/:id` (profil public) vs `/creator` (espace créateur) | PDF : les deux routes | Conflit de préfixe avec la garde de rôle : en F2, utiliser **`/creators/:id`** pour le profil public. |
| Lien d'e-mail | `APP_BASE_URL/verify-email?token=` et `/reset-password?token=` | Routes identiques ; les liens profonds natifs (`app_links`) arrivent avec les notifications (F4). Sur le web, les routes en `#/` (stratégie d'URL par défaut) : un lien `…/verify-email?token=` sans `#` demandera `usePathUrlStrategy()` + redirection serveur au déploiement. **À traiter en F9.** |
| Langue | `PUT /notifications/preferences {locale}` | Pas encore synchronisée (écran de réglages en F9). |

## F. Décisions prises en F2

| Sujet | Spec / contrat | Décision |
|---|---|---|
| Cible d'audience de la marque (pays, âge, genre) | PDF : à saisir dans le profil marque | Le contrat expose trois tableaux **libres** (`targetGeo`, `targetAge`, `targetGender`) dont la structure n'est définie nulle part (le backend ne les exploite pas). Je les **conserve tels quels** à l'enregistrement sans les éditer, plutôt que d'inventer un format. **À définir avec toi** (ex. `{"FR": 0.6, "BE": 0.4}` comme l'audience UGC ?). |
| Logo de la marque | PDF : « logo » | Le contrat n'a qu'un champ `logoUrl` (texte) : pas d'envoi de fichier pour le logo. Saisie d'une URL. |
| Fourchette de prix du catalogue | PDF : « fourchette de prix » par type | `ProductionTypeView` n'a **pas** de prix. Je montre les fourchettes **par métier et palier** (`/rate-ranges`) et les budgets des tailles de campagne. |
| Recherche de créateurs | PDF : dans « Construire mon équipe » (F3) | Écran autonome `/brand/creators` en F2 ; le panier BUILD l'utilisera en F3. |
| Disponibilités | PDF : « calendrier » | Liste de périodes + sélecteur de dates (le backend **remplace** tout le calendrier à chaque enregistrement). Pas de vue mensuelle colorée. |
| Navigation de la marque | PDF : barre d'onglets | Accueil · Créateurs · Catalogue · Réglages ; le profil marque est dans Réglages → « Mon profil ». |
| Signalement d'un élément de portfolio | absent du PDF, présent dans le contrat | Ajouté sur le profil public (`POST /reports`). |
| Profil créateur : devise | `currency` modifiable | Non modifiable dans l'écran (conservée telle que renvoyée par le serveur). |

## F3. Décisions prises en F3 (Smart Brief, propositions, panier)

| Sujet | Spec / contrat | Décision |
|---|---|---|
| **`BriefView` — défaut du contrat** | `openapi.json` contient **deux** schémas `BriefView` (brief de production et brief UGC) : le second écrase le premier, le client n'aurait ni objectif, ni style, ni budget | `openapi/prepare_spec.mjs` renomme le brief UGC en `UgcBriefView` et réinjecte le brief de production (champs lus dans le code du backend). **Correction côté backend proposée** : renommer le record `UgcDtos.BriefView` en `UgcBriefView`, puis retirer `fixBriefViewCollision()` (il se désactive seul). |
| Type de production d'un brief | PDF : changeable | `PUT /briefs` **fusionne** les champs (impossible d'en vider un) : le type est figé après la création du brouillon. Pour en changer : nouveau brief. |
| Soumission | PDF : « envoyer » | `POST /briefs/{id}/submit` valide tout (422 `BRIEF_INVALID` + `errors[{field,code,message}]`) et lance le matching **de façon synchrone** (brief → `MATCHED`). Les violations d'un autre écran s'affichent au récapitulatif avec « Corriger ». |
| Choix d'une équipe | PDF : sélection puis réservation | Choisir une équipe crée déjà le booking côté serveur ; `POST /bookings` est idempotent par équipe/proposition. Les propositions de **campagne** exigent un `POST /bookings` explicite. Le front enchaîne select (409 `PROPOSAL_ALREADY_SELECTED` toléré) puis booking. |
| `Idempotency-Key` du booking | contrat | UUID v4 par intention (`IdempotencyKeys`), **conservé** après un échec (nouvelle tentative = même clé), libéré au succès. |
| Panier BUILD | PDF : « construire mon équipe » | `POST /briefs/{id}/team` renvoie total, budget restant et `withinBudget` : le front n'additionne rien. Envois sérialisés/coalescés, retour au dernier état confirmé sur 422, 8 créateurs max. **Un panier vide n'est pas envoyé** : le contrat ne permet pas de vider une équipe BUILD déjà enregistrée. |
| Détail d'un booking | PDF : écran complet | Version minimale après création (F3) ; l'écran complet (invitations, chat, livraison) est en F4+. |
| Accueil marque | PDF : liste des productions | 20 premiers briefs + « Voir plus ». Un brief `BOOKED` ouvre les propositions (pas de recherche de booking par brief dans le contrat). |

À vérifier contre le vrai backend (non testé, Docker éteint) : validations de dates/budget par champ, matching synchrone, idempotence de `POST /bookings`, forme de `errors[]` du 422 `BRIEF_INVALID`.

## F4. Décisions prises en F4 (réservations, invitations, chat, notifications)

| Sujet | Spec / contrat | Décision |
|---|---|---|
| **Invitations du créateur** | PDF : `/creator/invitations` | Le contrat n'a **aucun** endpoint « invitations ». On lit `GET /bookings?status=PENDING` (réservations où le créateur est membre) puis `GET /bookings/{id}` de chacune pour retrouver sa ligne `INVITED` (le résumé ne porte pas les membres). Limite : 5 pages de 20 ; N lectures de détail. **À proposer au backend** : `GET /bookings?memberInviteStatus=INVITED` ou un champ `myInviteStatus` dans `BookingSummaryView`. |
| `/creator/missions` | PDF : écran « missions » | Pas d'endpoint dédié non plus : l'onglet **Missions** est la liste `GET /bookings` du créateur (même écran que la marque, filtre par statut, sans total ni frais : le serveur les masque). Livraison et gains : F5/F6, endpoints toujours absents. |
| Navigation | PDF : onglets Accueil · Créateurs · Catalogue · Réglages | Marque : **Accueil · Réservations · Messages · Créateurs · Réglages** (5 onglets max sur mobile). Le **catalogue** n'est plus un onglet : bouton « Parcourir le catalogue » sur l'accueil (route inchangée). Créateur : Accueil · Missions · Messages · Profil · Réglages. |
| Cloche de notifications | PDF : écran `/notifications` | Dans l'en-tête des accueils marque et créateur (pas de barre d'application commune aux onglets). Pas de cloche pour l'admin (aucune notification admin dans le backend lu). |
| Ouverture du chat d'un booking | contrat | `BookingView` n'a pas d'id de conversation : on cherche dans `GET /conversations` la conversation dont `bookingId` correspond (relu à chaque ouverture). Tant que le booking n'est pas confirmé : « discussion pas encore ouverte ». |
| Titre d'une conversation | contrat | `ConversationView` n'a pas de titre : le lieu de la prestation est lu via `GET /bookings/{id}` (une lecture par ligne, mise en cache le temps de l'écran). |
| Envoi d'un message | PDF : envoi sur `/app/chat.send` | **REST** (`POST /conversations/{id}/messages`) : réponse d'erreur lisible, et le serveur diffuse quand même sur le WebSocket (l'écho est dédupliqué par `id`). Le WebSocket sert à **recevoir**. Un nouvel essai après coupure peut dupliquer un message : le contrat n'a pas d'`Idempotency-Key` sur les messages. |
| Compteurs (messages, notifications) | PDF : temps réel | Pas de canal temps réel pour les compteurs : relecture toutes les 45–60 s tant que l'écran est affiché, plus à l'ouverture et après chaque action. Le **fil ouvert**, lui, est en temps réel. |
| **Push (FCM)** | PDF : `firebase_messaging` + `POST /devices` | **Non branché** : il faut un projet Firebase (`google-services.json`, `GoogleService-Info.plist`, clés web) que seul le propriétaire peut fournir, et le backend a `FCM_ENABLED=false` par défaut. En place : `PushTokenSource` (interface), enregistrement `POST /devices` à l'ouverture de session et à chaque rotation du jeton, `routeForNotification` (même lien pour in-app et push). Il reste à écrire l'implémentation FCM de `PushTokenSource` + la notification locale au premier plan. |
| Texte des notifications | règle « jamais `detail` brut » | Le `title`/`body` d'une **notification** est affiché tel que le serveur le renvoie (déjà dans la langue des préférences) : ce n'est pas un `detail` d'erreur. Un type inconnu (champ libre dans le contrat) ouvre simplement rien. |
| Paiement | F5 | « Tous les créateurs ont accepté. Le paiement en séquestre sera disponible prochainement. » : aucun bouton de paiement en F4. |
| Messages SYSTEM, fichiers | contrat | SYSTEM centré ; `FILE` : lien seulement si `scanStatus == CLEAN` (le serveur ne renvoie `fileUrl` que dans ce cas), sinon « Analyse en cours » / « Fichier bloqué ». |

## F5. Décisions prises en F5 (paiement en séquestre)
- **Pas de feuille de paiement sur le web** : `flutter_stripe` n'offre le PaymentSheet que sur mobile. Le web affiche « Payez depuis l'application mobile ». Si le produit veut payer sur le web, il faut Stripe Checkout / Payment Element côté backend : **à décider** (hors contrat actuel).
- **Pas d'endpoint « gains » / « missions » du créateur** dans `openapi.json` : les gains d'un créateur = sa part (`SplitView`) dans `GET /bookings/{id}/payment`, affichée dans le détail de la réservation. Aucun total agrégé n'est calculé côté app.
- **Retour d'onboarding Stripe** : pas de lien profond (`app_links`) en F5 ; l'état est relu quand l'app revient au premier plan et par « Actualiser ». Le backend ne précise pas l'URL de retour.
- **Échec de paiement** : `FAILED` n'est pas un paiement « actif » côté backend, donc le nouvel essai repart avec une nouvelle clé d'idempotence.
- **`BookingView` sans `readyToPay`** : « tous ont accepté » est recalculé pour l'affichage (`BookingPermissions.allAccepted`) ; le serveur reste juge (409 `BOOKING_NOT_READY_FOR_PAYMENT`).
- **Android natif** : `FlutterFragmentActivity` + thème `MaterialComponents` modifiés mais **jamais compilés** (licences SDK à accepter).
- **À vérifier contre le vrai backend en mode test Stripe** (non testable sans lui) : latence du webhook entre la feuille fermée et `ESCROWED` (attente de 60 s configurée dans `PayPolling`) ; rejeu du même `clientSecret` sur `POST /pay` ; retour de l'onboarding Connect ; code d'erreur réel quand un créateur n'a pas de compte actif à l'invitation/paiement ; CORS du `GET /payment` sur le web.

## F6. Décisions prises en F6 (livraison, avis, litiges)
- **Aucune lecture des avis ni des litiges** pour la marque/le créateur dans `openapi.json` (seulement `POST …/reviews` et `POST …/disputes`, plus les `GET /admin/disputes`). Conséquences : après rechargement on ne sait pas quels avis sont déjà posts (le `409 REVIEW_ALREADY_POSTED` sert de signal) ; la page « voir le litige » du spec n'existe pas, seul le statut `DISPUTED` du booking et son historique sont visibles. **À demander au backend** : `GET /bookings/{id}/reviews` et `GET /bookings/{id}/dispute`.
- **Pas d'écran « mes gains » créateur** (déjà noté en F5) : la part libérée apparaît dans le panneau de paiement du booking.
- **Auto-approbation après 7 jours** : tâche du backend, l'app n'affiche pas de compte à rebours (aucune date limite n'est fournie par `DeliveryView`).
- **Type de fichier choisi par le créateur** (DRAFT/FINAL/RAW, défaut FINAL) : le contrat l'exige à l'enregistrement, pas à l'envoi.
- **Analyse antivirus** : une livraison fraîchement soumise a ses fichiers `PENDING` ; le serveur refuse l'approbation tant qu'un fichier n'est pas `CLEAN` (`FILE_NOT_SCANNED`). L'écran n'a pas de rafraîchissement automatique : relire en revenant sur la page (à envisager avec les notifications `DELIVERABLE_TO_REVIEW`).
- **À vérifier contre le vrai backend** : code d'erreur réel quand un fichier d'une livraison n'est pas encore analysé à l'approbation ; format de `fileUrl` (pré-signée courte durée) ; visibilité des fichiers RAW après libération ; passage `DELIVERED → COMPLETED` observé après la dernière approbation.

## F7. Décisions prises en F7 (campagnes UGC)
- **Brouillon de l'assistant sur l'appareil** : le serveur n'enregistre une campagne que s'il reçoit `name`, `objective`, `productType` **et** une des trois grandeurs du plan ; il n'y a donc pas de brouillon côté serveur (contrairement au Smart Brief). Les 7 écrans gardent leurs réponses dans `CampaignWizardController` jusqu'au « Créer la campagne » ; fermer l'assistant les perd. Une campagne en `SETUP` se reprend et se modifie par `PUT` (`/brand/ugc/:id/edit`).
- **Une seule grandeur de taille** (créateurs, budget **ou** portée) envoyée à `estimate` **et** à la création ; le plan affiché est celui du serveur, changer la grandeur l'invalide. Le « budget » est un nombre saisi par la marque, jamais un total calculé par l'app.
- **Étapes fusionnées** : le spec parle de 7 écrans sans les nommer précisément ; retenu : objectif (+ nom), produit, réseaux + formats, ton + pays, dates, taille, récapitulatif. Formats et tons proposés viennent de `GET /ugc/taxonomy` (saisie libre aussi).
- **Paiement d'une campagne** : même chemin que le booking (`PayController`, clé `pay:campaign:<id>`, `ESCROWED` seul signe de succès). Le montant du bouton est `committedAmount` du tableau de bord (fourni par le serveur) ; si le serveur n'a aucun créateur accepté, le bouton est remplacé par une explication.
- **Rapport PDF/CSV** : le client généré décode toute réponse en `String` (octets corrompus) ; `UgcRepository.report` lit donc les octets bruts avec Dio (exception assumée, une seule méthode). Enregistrement via `FileSaveService` (`FilePicker.saveFile`, téléchargement sur le web).
- **Pas de lecture d'une offre seule** pour le créateur : le détail d'une offre est retrouvé dans la liste `GET /ugc/offers` (première page chargée).
- **Composantes du Brand Fit** : le contrat ne renvoie que `brandFitScore` (0–1) ; l'écran affiche ce pourcentage, jamais le détail des 6 composantes du spec.
- **Taux d'engagement saisi en %** par le créateur (ex. 4,5) et envoyé en fraction (0,045) comme l'exige le contrat (0–1) : conversion de présentation, pas un calcul d'argent.
- **Pas fait en F7** : (1) connexion des réseaux sociaux (`PUT /creators/me/social-connections/{plateforme}` exige un jeton du SDK Instagram/TikTok/YouTube : configuration OAuth du propriétaire) ; (2) expédition du produit (adresse, suivi, réception) : faite en F8 ; (3) litige sur la part d'un créateur de campagne (`POST /ugc/campaign-creators/{id}/disputes`) ; (4) remplacement/retrait d'un créateur par la marque (pas d'endpoint dans le contrat) ; (5) aucun endpoint « gains » agrégé pour le créateur (déjà noté en F5).
- **À vérifier contre le vrai backend** : `PUT …/brief` crée-t-il un brief quand aucun n'existe (l'écran « Écrire moi-même » l'attend) ; code d'erreur d'une présélection confirmée deux fois ; moment exact où la campagne passe `MATCHING → ACTIVE` (après `ESCROWED`, d'après le notifications `UGC_CAMPAIGN_ACTIVE`) ; sens du champ `roi` (rapport ou pourcentage : l'écran l'affiche tel quel) ; forme de `HEAD`/`Content-Type` du rapport sur le web (CORS, `Cache-Control: no-store`).

## F8. Décisions prises en F8 (logistique, back-office admin)
- **Expédition sans écran dédié** : le spec place l'envoi « sous les missions ». Retenu : un bloc `ShippingSection` dans le détail de l'offre (créateur) et dans la page des contenus d'un créateur de campagne (marque), affiché seulement si la campagne expédie un produit (`shipsProduct`). Mêmes statuts que le contrat (`TO_SHIP`, `SHIPPED`, `DELIVERED`, `RECEIVED`, `LOST`) ; le serveur reste juge (`SHIPPING_CLOSED`, `ADDRESS_MISSING`, `NO_SHIPPING_REQUIRED`, `SHIPPING_NOT_AVAILABLE`, `PRODUCT_NOT_RECEIVED`).
- **Routes admin du spec** : `/admin` (tableau de bord), `/admin/creators`, `/admin/payments`, `/admin/disputes`, `/admin/catalog`, `/admin/curated` sont toutes présentes ; ajoutées pour couvrir le contrat : `/admin/more` (hub), `/admin/curated/:briefId` (équipe), `/admin/settings`, `/admin/reports`, `/admin/files`, `/admin/audit`. La barre est limitée à 5 entrées (règle F4) : Accueil, Créateurs, Paiements, Litiges, Plus.
- **« Catalogue » admin = fourchettes de tarifs** : le contrat n'a aucune écriture de types de production, de rôles ou de catégories, seulement `PUT /admin/rate-ranges`. `/admin/catalog` édite donc les fourchettes (une saisie par rôle, trois paliers) ; la lecture passe par le `GET /rate-ranges` public.
- **Paramètres métier en écriture seule** : pas de `GET` des `platform_settings` dans le contrat ; l'écran liste les 10 clés connues (libellés localisés) plus « autre clé » libre, et affiche ce que le serveur a enregistré. Les clés `retention_*` ne sont pas listées individuellement (saisie libre).
- **Retrait d'un créateur de campagne** (`POST /admin/ugc/campaign-creators/{id}/refund`) : aucun endpoint admin ne liste les créateurs d'une campagne ; l'action n'est proposée que sur un litige portant un `campaignCreatorId`.
- **Remboursement d'une réservation** : lancé depuis la ligne d'un paiement `ESCROWED` / `PARTIALLY_RELEASED` dont le solde est positif (aide d'affichage, le serveur revérifie : `NOTHING_IN_ESCROW`, `REFUND_EXCEEDS_BALANCE`, `PAYMENT_NOT_REFUNDABLE`). Montant vide = total ; montant saisi envoyé tel quel (jamais calculé).
- **Motif du refus d'un créateur** : le contrat le laisse facultatif ; l'écran le rend obligatoire (le créateur le lira).
- **Équipe sur mesure** : les membres se choisissent parmi les créateurs `VERIFIED` (`GET /admin/creators?status=VERIFIED`), rôle par défaut = rôle principal, modifiable ; pas de saisie d'identifiants.
- **Journal d'audit** : lecture seule, filtre par type et identifiant d'entité ; `before` / `after` affichés en JSON tel que reçu (réservé à l'admin).
- **Pas fait en F8** : (1) réglages du compte admin au-delà de `/settings` (F9) ; (2) vérification d'un créateur par lot ; (3) recherche plein texte dans les listes admin (le contrat n'offre que des filtres de statut) ; (4) aperçu du fichier signalé ou du message complet (le contrat ne renvoie que `contentPreview`).
- **À vérifier contre le vrai backend** : format du paramètre `status` répété de `GET /admin/disputes` (le client généré envoie plusieurs valeurs : à confirmer côté Spring) ; code d'erreur d'une confirmation de réception avant expédition ; que `GET …/shipping` renvoie bien `address` à la marque et au créateur seulement ; première création de l'admin (`ADMIN_EMAIL` / `ADMIN_PASSWORD`).

## F9. Décisions prises en F9 (finition)
- **Réglages** : `/settings` regroupe compte (`/settings/account` : `GET/PUT /me`), affichage (langue FR/EN/système, thème clair/sombre/système), export de mes données (`GET /me/export`, octets enregistrés tels quels par `FileSaveService`), suppression du compte (`POST /me/erasure`, mot de passe requis ; un `422` liste les engagements en cours, affichés tels que le serveur les donne) et déconnexion. Langue et thème sont **locaux** (SharedPreferences, clés `yougc.language` / `yougc.theme`) : ce ne sont pas des secrets.
- **Langue non synchronisée avec le serveur** : le contrat a `PUT /notifications/preferences {locale}` ; l'app ne l'appelle pas (choix : la langue de l'appareil prime, un seul réglage). À brancher si le backend s'en sert pour les e-mails/push.
- **`PUT /me`** : les champs vidés sont envoyés en chaîne vide ; la sémantique « vider » du backend n'est pas lisible dans le contrat (à vérifier).
- **Après suppression du compte** : `signOutLocal()` (jetons effacés **sans** appeler `/auth/logout`, le compte n'existe plus ; les providers `autoDispose` disparaissent avec la session) puis retour à la connexion.
- **Sentry** : actif **seulement** si `SENTRY_DSN` est fourni. `beforeSend` / `beforeBreadcrumb` (`core/observability/sentry_scrubber.dart`) masquent e-mails et jetons (`Bearer`, JWT) dans les messages d'erreur, et suppriment l'utilisateur, la requête (URL, en-têtes, corps), le nom du serveur et les fils d'Ariane réseau/navigation (qui portent des URL). Limite connue : un autre type de donnée personnelle (téléphone, adresse) collé dans un message d'exception ne serait pas reconnu ; le code n'en met pas.
- **Push** : `FcmPushTokenSource` (Firebase Messaging) est branchée ; elle ne fonctionne qu'avec les fichiers Firebase du propriétaire (`google-services.json`, `GoogleService-Info.plist`) — sans eux l'enregistrement est ignoré en silence. `POST /devices` existait depuis F4. **Pas de notification locale au premier plan** (le compteur se relit par minuteur).
- **Liens profonds** : `routeForDeepLink` applique une **liste blanche** de routes (vérification d'e-mail, réinitialisation, notifications, chat, réservations, campagnes UGC, offres, compte de paiement) ; seul le paramètre `token` est conservé, et il doit avoir la forme d'un jeton opaque. Schéma personnalisé `yougc://app/…` déclaré sur Android et iOS. Le routeur applique ensuite session et rôle.
- **Pas fait en F9** : (1) **liens universels / App Links** `https://…` : exigent le domaine du propriétaire et les fichiers `assetlinks.json` / `apple-app-site-association` ; (2) **stratégie d'URL sans `#` sur le web** (`usePathUrlStrategy`) : les liens d'e-mail du backend (`APP_BASE_URL/verify-email?token=`) n'ouvrent la bonne page qu'avec cette stratégie **et** une règle de réécriture du serveur web vers `index.html` — décision de déploiement, laissée au propriétaire ; (3) URL de retour de l'onboarding Stripe vers l'app ; (4) revue d'accessibilité avec un lecteur d'écran réel (TalkBack/VoiceOver/NVDA) : seuls des tests automatiques (texte à 200 %, cibles de 48 dp, libellés) existent.
- **À vérifier contre le vrai backend** : `GET /me` renvoie-t-il bien nom, prénom et téléphone ; format du jeton FCM attendu par `POST /devices` (le jeton d'enregistrement FCM est utilisé, API `getToken` dépréciée côté SDK mais seule à fournir ce format) ; code d'erreur du `422` de suppression (liste des engagements).

## G. Points à vérifier contre le vrai backend (non testables sans lui)

- **Dates du corps JSON** : le client envoie `2027-03-05T00:00:00.000` pour un `LocalDate` ; Jackson l'accepte d'après son code, jamais vérifié ici.
- **CORS du stockage (web)** : l'envoi `PUT` vers l'URL signée depuis un navigateur exige que le bucket S3/MinIO autorise `PUT` et les en-têtes signés depuis l'origine de l'app ; l'affichage des images du portfolio exige aussi un en-tête CORS en lecture.
- **Lecture publique du préfixe `creators/*/portfolio/`** du bucket (décision 13 du backend) : sans elle, les aperçus du portfolio ne s'affichent pas.
- **STOMP réel** (F4, jamais lancé contre le backend) : CONNECT avec `Authorization: Bearer`, abonnement à `/topic/conversations/{id}`, forme de `ChatEventView`, reconnexion avec jeton frais, comportement sans battement de cœur (Spring simple broker sans scheduler). Le `StompChatSocket` est testé par ses parties pures et par un faux ; la liaison réseau est à valider à la main.
- **`MessageView.senderId`** = identifiant de l'**utilisateur** (comparé à l'id de session pour « mes messages ») : à confirmer ; sinon toutes les bulles s'affichent à gauche.
- **WebSocket web** : origine autorisée côté STOMP (`allowedOrigins` = `yougc.cors.allowed-origins`) — lancer le web sur le port 3000.
- **Vidéo sur le web** : `video_player` lit l'URL publique ; selon le format (MOV/H.265) un navigateur peut refuser la lecture.

## H. Environnement

Flutter/Dart ne sont **pas installés** sur cette machine (`flutter` introuvable dans le PATH) : à installer avant la phase F0.
