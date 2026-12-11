# Notes d'intégration — ce que le code du backend impose au front

Relevé fait en lisant le backend (`UGC-Backend`) : les 31 contrôleurs, `SecurityConfig`, `WebSocketConfig` + intercepteur STOMP, la gestion
d'erreurs, tous les DTO (`dto/*`), les 48 enums, `StorageService`, `ChatService`, `IdempotencyService`, `PaymentService`, `AccountErasureService`,
`NotificationService`/templates/listeners, le spec, le README, le RUNBOOK, `.env.example`, `application.yml` et les migrations de paramètres.
Le contrat (`openapi.json`) reste la référence pour les formes JSON ; ce fichier note les **règles de comportement** que le contrat ne dit pas.

## 1. Réseau
- Base REST : `{host}/api/v1` (108 chemins). **WebSocket : `{host}/ws`** (à la racine, **pas** sous `/api/v1`), STOMP natif **sans SockJS** →
  `StompConfig` simple de `stomp_dart_client` (pas `.sockJS`). `ws://` en local, `wss://` en prod. Le handshake est public ; l'en-tête STOMP
  `Authorization: Bearer <accessToken>` est exigé au CONNECT (vérifié une seule fois : se reconnecter avec un jeton frais après un refresh).
- Pagination Spring : `?page=&size=&sort=` (0-indexé, `size` max 100, défaut 20) ; enveloppe `{content,page,size,totalElements,totalPages}`.
- **CORS (Flutter web)** : origines autorisées par défaut `http://localhost:3000` et `http://localhost:5000` → lancer le web avec
  `--web-port 3000`. En-têtes autorisés : `Authorization, Content-Type, Idempotency-Key, Accept-Language`. **Seul `Location` est exposé** : le navigateur
  ne peut donc pas lire `Retry-After`, `X-RateLimit-*`, `X-Request-Id` ni `Content-Disposition` (nom de fichier du rapport) — prévoir un repli (délai de
  réessai par défaut, nom de fichier construit côté app). À corriger côté backend si besoin (`exposedHeaders`).
- Limites de débit (Redis) : connexion 10/min/IP, inscription et récupération 5/10 min/IP, refresh par IP, API 300/min/utilisateur. `429` + `code=RATE_LIMITED`.
- Jeton d'accès 15 min ; refresh 30 jours, **rotation** (l'ancien est révoqué ; `REFRESH_TOKEN_REUSED`/`INVALID_REFRESH_TOKEN` ⇒ déconnexion). Un compte
  supprimé voit ses jetons refusés immédiatement.
- Mot de passe : 8–72 caractères, au moins une lettre et un chiffre (`PASSWORD_REGEX`). Téléphone `^[+0-9 ().-]*$`. Username créateur `^[A-Za-z0-9_.]{3,30}$`.
- Langue : le backend n'utilise **pas** `Accept-Language` ; la langue des notifications/e-mails est celle de `PUT /notifications/preferences {locale:"fr"|"en"}`
  → synchroniser ce réglage quand l'utilisateur change de langue.

## 2. Erreurs (RFC 7807)
`application/problem+json` : `type` (`urn:yougc:problem:<code-kebab>`), `title`, `status`, `detail`, **`code`**. Validation : `400 VALIDATION_FAILED` + `errors:[{field,message}]`.
Règles métier multi-champs : `422` + `code` + `errors:[{field,code,message}]` (ex. `BRIEF_INVALID`, `ACCOUNT_HAS_OPEN_OBLIGATIONS` avec `field` ∈ bookings|campaigns|funds).
Transition interdite : `409 ILLEGAL_STATE_TRANSITION` + `entity, from, to`. Verrou optimiste : `409 CONCURRENT_MODIFICATION`. Introuvable ou d'autrui : `404 RESOURCE_NOT_FOUND`.
Erreurs STOMP : `/user/queue/errors` → `{code,message}`.

Codes à mapper vers des messages ARB (extraits des services) :
- **Auth** : `INVALID_CREDENTIALS`(401) `EMAIL_NOT_VERIFIED`(403) `ACCOUNT_INACTIVE`(403) `ACCOUNT_LOCKED`(423) `INVALID_REFRESH_TOKEN` `REFRESH_TOKEN_REUSED` `INVALID_TOKEN` `INVALID_PASSWORD` `EMAIL_ALREADY_REGISTERED` `USERNAME_TAKEN` `ACCOUNT_ERASED` `UNAUTHENTICATED` `ACCESS_DENIED` `RATE_LIMITED`
- **Idempotence** : `IDEMPOTENCY_KEY_REQUIRED` `IDEMPOTENCY_KEY_INVALID` `IDEMPOTENCY_KEY_REUSED`(422) `IDEMPOTENCY_IN_PROGRESS`(409 : réessayer avec la **même** clé)
- **Brief/matching** : `BRIEF_INVALID` `BRIEF_NOT_SUBMITTED` `BRIEF_NOT_MATCHED` `BRIEF_LOCKED` `BRIEF_NOT_EDITABLE` `BRIEF_REQUIRED` `BUDGET_TOO_LOW` `BUDGET_TOO_HIGH` `BUDGET_EXCEEDED` `DATES_INCONSISTENT` `DATE_IN_PAST` `UNKNOWN_PRODUCTION_TYPE` `PRODUCTION_TYPE_INACTIVE` `BOOKING_MODE_NOT_ALLOWED` `BOOKING_MODE_MISMATCH` `CAMPAIGN_SIZE_NOT_APPLICABLE` `TEAM_INVALID` `TEAM_SIZE_INVALID` `DUPLICATE_MEMBER` `ROLE_NOT_OFFERED` `RATE_MISSING` `RATE_OUT_OF_RANGE` `RATE_RANGE_UNDEFINED` `CREATOR_NOT_FOUND` `CREATOR_NOT_VERIFIED` `CREATOR_UNAVAILABLE` `CREATOR_NOT_PAYABLE` `PROPOSAL_ALREADY_SELECTED` `PROPOSAL_NOT_SELECTED` `CAMPAIGN_TEAM_UNAVAILABLE`
- **Booking/paiement** : `BOOKING_NOT_PENDING` `BOOKING_NOT_READY` `BOOKING_NOT_READY_FOR_PAYMENT` `BOOKING_NOT_ACTIVE` `BOOKING_NOT_COMPLETED` `INVITE_EXPIRED` `PAYMENT_ALREADY_PROCESSED` `NO_PAYMENT` `PAYMENT_NOT_RELEASABLE` `PAYMENT_NOT_REFUNDABLE` `PAYMENT_REFUNDED` `PAYMENT_PROVIDER_UNAVAILABLE`(503) `PAYMENT_PROVIDER_ERROR` `PAYMENT_PROVIDER_REJECTED` `PAYMENTS_NOT_CONFIGURED` `PAYOUT_ACCOUNT_NOT_READY` `NOTHING_IN_ESCROW` `REFUND_EXCEEDS_BALANCE` `REFUND_FAILED` `FUNDS_FROZEN` `SPLIT_NOT_IN_ESCROW` `SPLIT_REFUNDED`
- **Livraison/fichiers** : `UPLOAD_NOT_FOUND` `FOREIGN_STORAGE_KEY` `FILE_ALREADY_SUBMITTED` `FILE_TOO_LARGE`(413) `UNSUPPORTED_MEDIA_TYPE`(415) `FILE_NOT_SCANNED` `FILE_INFECTED` `FILE_REJECTED`(notif) `DELIVERY_NOT_OPEN` `NOTHING_TO_REVIEW` `REVISION_LIMIT_REACHED`(422) `PORTFOLIO_FULL` `PORTFOLIO_ITEM_EXISTS`
- **Litiges/avis/modération** : `DISPUTE_ALREADY_OPEN` `DISPUTE_OPEN` `DISPUTE_UNDER_REVIEW` `DISPUTE_RESOLVED` `REVIEW_ALREADY_POSTED` `ALREADY_REPORTED` `NOT_REPORTABLE` `REPORT_ALREADY_RESOLVED` `OWN_CONTENT` `CONTENT_REMOVED`
- **UGC** : `CAMPAIGN_NOT_MATCHING` `CAMPAIGN_NOT_ACTIVE` `CAMPAIGN_NOT_EDITABLE` `CAMPAIGN_NOT_READY_FOR_PAYMENT` `SHORTLIST_INVALID` `SHORTLIST_ALREADY_COMPLETE` `NOT_ENOUGH_CREATORS` `NO_ELIGIBLE_CREATOR` `CREATORS_OUT_OF_RANGE` `OFFER_NOT_OPEN` `OFFER_EXPIRED` `NOT_DELIVERABLE` `DRAFT_AFTER_FINAL` `DRAFT_NOT_APPROVED` `DELIVERABLE_NOT_OPEN` `RAW_NOT_REVIEWED` `PRODUCT_NOT_RECEIVED` `NO_SHIPPING_REQUIRED` `SHIPPING_NOT_AVAILABLE` `SHIPPING_CLOSED` `ADDRESS_MISSING` `CONTENT_NOT_PUBLISHED` `INCONSISTENT_METRICS` `UGC_CREATOR_REFUNDED` `ALREADY_REMOVED` `INVALID_AUDIENCE` `UNKNOWN_TAG` `UNKNOWN_CATEGORY`
- **Divers** : `VALIDATION_FAILED` `INVALID_ARGUMENT` `RESOURCE_NOT_FOUND` `ILLEGAL_STATE_TRANSITION` `CONCURRENT_MODIFICATION` `DATA_INTEGRITY_VIOLATION` `SENDER_ID_MISMATCH` `INTERNAL_ERROR`
Repli obligatoire : tout `code` inconnu → message générique localisé (jamais `detail` brut).

## 3. Idempotence
`Idempotency-Key` (≤ 200 caractères, UUID v4) **obligatoire** sur : `POST /bookings`, `POST /bookings/{id}/pay`, `POST /ugc/campaigns/{id}/pay`, `POST /bookings/{id}/refund` (admin),
`POST /admin/ugc/campaign-creators/{id}/refund` (admin). Même clé + même requête ⇒ même réponse rejouée ; même clé + requête différente ⇒ 422. Une clé par **intention**,
conservée tant que le résultat n'est pas connu. `POST …/pay` sur un paiement encore `PENDING` renvoie le **même** `clientSecret` (reprise sûre) ; s'il est déjà payé ⇒ `409 PAYMENT_ALREADY_PROCESSED`.

## 4. Paiement
- `POST /bookings/{id}/pay` (marque) exige booking `PENDING` **et tous les membres `ACCEPTED`** (sinon `409 BOOKING_NOT_READY_FOR_PAYMENT`) ; `BookingView` n'expose pas `readyToPay` : le calculer
  à l'affichage = `status==PENDING && members.every(ACCEPTED) && unfilledRoles.isEmpty` (le serveur reste juge).
- Le webhook Stripe passe le paiement en `ESCROWED` **et** le booking en `CONFIRMED` (ouvre le chat). Après la PaymentSheet : relire `GET /bookings/{id}/payment` jusqu'à `ESCROWED`
  (ou `FAILED`), puis `GET /bookings/{id}` pour le statut du booking.
- `PaymentStatus` : PENDING, ESCROWED, PARTIALLY_RELEASED, RELEASED, REFUNDED, FAILED. `SplitStatus` : PENDING, RELEASED, REFUNDED. Un créateur ne voit que sa propre part.
  Montants = `BigDecimal` JSON (nombres) → parser en `Decimal`/centimes, jamais `double` pour calculer ; devise dans `currency`.
- Créateur : `POST /creators/me/payout-account` → `{url, expiresAt, account}` (lien d'onboarding à ouvrir) ; `GET` → `PayoutOnboardingStatus` + `payoutsEnabled`. Sans `payoutsEnabled`, il ne peut pas être invité.
- Campagne : `POST /ugc/campaigns/{id}/pay` = dépôt unique ; vue `GET …/payment` avec une part par créateur.

## 5. Fichiers
`POST …/uploads/presign {contentType,sizeBytes}` → `{uploadUrl, method:"PUT", headers, storageKey, expiresAt}` ; `PUT` direct avec **exactement** `headers` (type MIME et taille signés ; sans `Authorization`)
puis enregistrement avec la `storageKey` (portfolio, livraison, contenu UGC, message FILE). Types : images `jpeg/png/webp/gif`, vidéos `mp4/quicktime/webm`, audio `mpeg/wav/mp4`, `application/pdf` ;
tailles : images et PDF 15 Mo, vidéo/audio 500 Mo (valeurs de `yougc.storage`). `scanStatus` PENDING/CLEAN/INFECTED/ERROR : `fileUrl` n'est servi que si `CLEAN` (URL pré-signée courte) ; une pièce
jointe de chat repasse en `UPDATED` (WS) quand l'analyse se termine. Les fichiers RAW sont masqués à la marque avant libération. Les médias de portfolio ont une URL publique du bucket.
Presign par contexte : `/creators/me/portfolio/presign`, `/bookings/{id}/uploads/presign`, `/ugc/campaign-creators/{id}/uploads/presign`, `/conversations/{id}/uploads/presign`.

## 6. Chat
- REST `GET /conversations` (dernier message + `unreadCount`) ; `bookingId` **ou** `ugcCampaignId` (une conversation par booking confirmé et par campagne active). Pour ouvrir le chat d'un booking :
  trouver la conversation dont `bookingId` correspond (pas d'id de conversation dans `BookingView`).
- `GET …/messages` : du plus récent au plus ancien (`createdAt desc`). `POST …/messages {messageType: TEXT|FILE, content ≤ 4000, storageKey}` **diffuse aussi sur le WS** : on peut envoyer en REST et
  recevoir en WS (l'expéditeur reçoit son propre `MESSAGE` : dédupliquer par `id`).
- WS : s'abonner à `/topic/conversations/{id}` ; événements `ChatEventView {type: MESSAGE|READ|UPDATED, conversationId, message, userId, at}` ; `UPDATED` ⇒ **remplacer** le message local (analyse terminée,
  masquage). `hidden=true` ⇒ « Message retiré par la modération ». `SYSTEM` = messages automatiques. `POST …/read` = accusé de lecture (diffusé comme `READ`).
- Signalement : `POST /reports {targetType: MESSAGE|PORTFOLIO_ITEM, targetId, reason: SPAM|HARASSMENT|INAPPROPRIATE|ILLEGAL|OTHER, details}`.

## 7. Notifications et liens profonds
`GET /notifications` (`NotificationView {id,type,title,body,data,readAt,createdAt}`), `unread-count`, `{id}/read`, `read-all`, préférences `GET/PUT` (canal × type, `locale`). `POST /devices {token, platform}` à chaque lancement
et rotation du jeton FCM. Clés `data` (camelCase, valeurs en chaîne dans FCM) : `bookingId`, `deliveryId`, `disputeId`, `conversationId`, `campaignId`, `campaignCreatorId`, `hoursBefore`.
Types (`NotificationType`, 31) : BOOKING_INVITATION, ALL_MEMBERS_ACCEPTED, MEMBER_DECLINED, BOOKING_CONFIRMED, BOOKING_CANCELLED, NEW_MESSAGE, DELIVERABLE_TO_REVIEW, DELIVERABLE_APPROVED, REVISION_REQUESTED,
PAYMENT_RELEASED, PAYMENT_REFUNDED, DEADLINE_REMINDER, DISPUTE_OPENED, DISPUTE_RESOLVED, CREATOR_VERIFIED, CREATOR_REJECTED, REVIEW_RECEIVED, UGC_OFFER, UGC_OFFER_ACCEPTED, UGC_OFFER_DECLINED,
UGC_CAMPAIGN_ACTIVE, UGC_CAMPAIGN_CANCELLED, UGC_PRODUCT_SHIPPED, UGC_DELIVERABLE_SUBMITTED, UGC_DELIVERABLE_APPROVED, UGC_REVISION_REQUESTED, FILE_REJECTED, CONTENT_REMOVED, REPORT_RESOLVED,
UGC_CREATOR_REMOVED, SOCIAL_CONNECTION_EXPIRED. `type` est une `String` dans le contrat (pas un enum) ⇒ repli pour un type inconnu. `NEW_MESSAGE` : e-mail coupé par défaut.
Le push FCM est désactivé tant que `FCM_ENABLED=false` côté backend (journalisé seulement).

## 8. Smart Brief (résout une question ouverte de `ECARTS_SPEC_CONTRAT.md`)
`BriefRequest` = `productionTypeId` + **5 réponses** (`objective`, `style`, `location`, `timelineStart/End`, `budgetTier` + `budgetAmount`) + `campaignSize` (si type « campagne ») + `bookingMode`.
`POST /briefs` accepte des champs partiels ; `PUT /briefs/{id}` : les champs fournis remplacent, les absents sont conservés ⇒ **sauvegarde à chaque écran**. Le type de production vient du catalogue
(choisi avant), le `bookingMode` à l'étape des propositions. `POST …/submit` valide (422 `BRIEF_INVALID` + `errors[]` par champ). `GET …/suggested-teams` (SUGGEST : 3 équipes, une par palier ; CURATED :
équipe(s) créée(s) par l'admin ; BUILD : `POST …/team` = panier ≤ 8 membres → `BasketView {team, briefBudget, remaining, withinBudget}`). `POST …/suggested-teams/{teamId}/select` puis
`POST /bookings {briefId, teamId | campaignProposalId}` + `Idempotency-Key`. Taille de campagne S/M/L : `GET /campaign-sizes` (min/max budget) ; propositions `GET …/campaign-proposals`.

## 9. UGC
Assistant : `POST /ugc/campaigns/estimate {targetReach|budgetTotal|expectedCreators}` (une seule des trois suffit) → `PlanView` ; `POST /ugc/campaigns` (SETUP) ; `PUT` (SETUP seulement) ;
`POST …/brief/generate` (IA ou repli, `generatedBy`) ; `GET …/shortlist?limit=` → `ShortlistView {entries[brandFitScore 0..1, estimatedViews], scoredBy: "ai"|"rules", modelVersion}` — **les 6 composantes du
Brand Fit ne sont pas dans le contrat** (seulement `brandFitScore`) ; `POST …/shortlist/confirm {creatorIds?}` (campagne → MATCHING) ; `POST …/offers {campaignCreatorIds?}` (file à 50/min, `OffersView`) ;
`GET …/creators` (statuts) ; `POST …/pay` ; `GET …/dashboard` ; `GET …/insights` ; `GET …/report?format=pdf|csv` (octets, `Cache-Control: no-store`).
Créateur : `PUT /creators/me/ugc-profile` (tier déduit des vues), `GET /ugc/offers` (paginé, `status`), `…/accept|decline`. Livraison : DRAFT → (approbation) → FINAL ; l'approbation du FINAL libère la part ;
`REVISION_LIMIT_REACHED` au-delà du plafond ; `FUNDS_FROZEN` si litige. Expédition : **le créateur** saisit l'adresse (`PUT …/shipping {address}`), **la marque** saisit transporteur + suivi
(`{carrier,trackingNumber}`) ou signale `DELIVERED`/`LOST` ; le créateur confirme `…/shipping/received` ; l'adresse n'est visible que de ces deux parties. Statistiques : `POST …/insights` (marque ou créateur, FINAL approuvé requis).
Réseaux : `PUT /creators/me/social-connections/{INSTAGRAM|TIKTOK|YOUTUBE}` avec le jeton du SDK, jamais stocké sur l'appareil.

## 10. Admin
`/admin/dashboard`, `/admin/creators?status=PENDING` + `POST …/verify {decision: VERIFIED|REJECTED, reason}`, `/admin/payments`, `/admin/disputes?status=` (+ `…/review`, `…/resolve {decision: BRAND|CREATOR|SPLIT,
resolution, brandSharePercent 0.01–99.99}`), `/admin/briefs?status=&bookingMode=` + `POST …/curated-teams`, `/admin/reports` (+ `…/resolve {action: DISMISS|REMOVE_CONTENT, note}`), `/admin/files` (+ `…/rescan`),
`PUT /admin/rate-ranges`, `PUT /admin/settings/{key}` (clés : invite_expiry_hours, max_revisions_per_deliverable, auto_approve_days, platform_fee_percent, cancellation_processing_fee_percent,
deadline_reminder_hours, login_max_failed_attempts, login_lock_minutes, bulk_offers_per_minute, ai_enabled, retention_*), `/admin/audit-logs`, `POST /bookings/{id}/refund`, `POST /admin/ugc/campaign-creators/{id}/refund`.
Il n'existe **pas** de `GET` des paramètres (`platform_settings`) dans le contrat. Le premier admin est créé par `ADMIN_EMAIL`/`ADMIN_PASSWORD` au démarrage du backend.

## 11. Enums du contrat (valeurs exactes)
UserType BRAND|CREATOR|ADMIN · AccountStatus ACTIVE|SUSPENDED|DELETED · VerificationStatus PENDING|VERIFIED|REJECTED · CreativeRole PHOTOGRAPHER|VIDEOGRAPHER|MODEL|MUA|STYLIST|DA|AUDIO|EDITOR|PRODUCER|UGC_CREATOR|STUDIO ·
ProductionCategory PHOTO_PRODUCTION|VIDEO_PRODUCTION|PODCAST_INTERVIEW|UGC_CONTENT|EVENT_COVERAGE|CAMPAIGN_PRODUCTION · ProductionComplexity SIMPLE|STANDARD|ADVANCED · BookingMode BUILD|SUGGEST|CURATED ·
BudgetTier BUDGET_FRIENDLY|STANDARD|PREMIUM · CampaignSize S|M|L · BriefStatus DRAFT|SUBMITTED|MATCHED|BOOKED|CANCELLED · ProposalStatus PENDING|ACCEPTED|REJECTED · ProposalSource RULES|AI|ADMIN ·
BookingStatus PENDING|CONFIRMED|IN_PROGRESS|DELIVERED|COMPLETED|CANCELLED|DISPUTED · MemberInviteStatus INVITED|ACCEPTED|DECLINED|EXPIRED · MessageType TEXT|FILE|SYSTEM · PaymentStatus (voir §4) ·
PayoutOnboardingStatus NOT_STARTED|PENDING|COMPLETE|RESTRICTED · DeliveryStatus PENDING|UPLOADED|UNDER_REVIEW|APPROVED|REVISION_REQUESTED · MediaType IMAGE|VIDEO|AUDIO|DOCUMENT ·
CreatorTier NANO|MICRO|MID|MACRO|CELEB · CampaignObjective AWARENESS|UGC_CREATION|CONVERSIONS|EVENT|PRODUCT_SEEDING · CampaignStatus SETUP|MATCHING|ACTIVE|REVIEWING|COMPLETED|CANCELLED ·
CreatorCampaignStatus PENDING|ACCEPTED|DECLINED|REPLACED|DELIVERED|PAID|**REMOVED** · DeliverableType DRAFT|FINAL|RAW · DeliverableStatus PENDING|REVISION|APPROVED · ShippingStatus TO_SHIP|SHIPPED|DELIVERED|RECEIVED|LOST ·
DisputeStatus OPEN|UNDER_REVIEW|RESOLVED_BRAND|RESOLVED_CREATOR|SPLIT · DisputeDecision BRAND|CREATOR|SPLIT · FileScanStatus PENDING|CLEAN|INFECTED|ERROR · FilePurpose PORTFOLIO|DELIVERY|UGC_DELIVERABLE|CHAT ·
SocialPlatform INSTAGRAM|TIKTOK|YOUTUBE · ConnectionStatus ACTIVE|EXPIRED · InsightSource API|MANUAL · ReportReason SPAM|HARASSMENT|INAPPROPRIATE|ILLEGAL|OTHER · ReportStatus OPEN|ACTIONED|DISMISSED ·
ReportTargetType MESSAGE|PORTFOLIO_ITEM · ModerationAction DISMISS|REMOVE_CONTENT · NotificationChannel PUSH|EMAIL|IN_APP · DevicePlatform IOS|ANDROID|WEB · AvailabilityKind AVAILABLE|BLOCKED · TagType STYLE|TONE|FORMAT|PERSONALITY ·
RefundStatus PENDING|SUCCEEDED|FAILED · UgcBriefSource AI|MANUAL.
Remarque : `RegisterRequest.userType` contient `ADMIN` dans le schéma, mais `AuthService.register` le refuse (`400`) : l'inscription n'expose que BRAND et CREATOR (`companyName` requis pour une marque ; `displayName` + `primaryRole` pour un créateur).

## 12. Autres faits utiles
- Compte créateur non vérifié (`verificationStatus != VERIFIED`) : invisible dans la recherche ; il peut se connecter mais ne reçoit pas d'offres ⇒ écran « profil en cours de validation » (le PDF le prévoit).
- Un `404` sur la ressource d'un autre utilisateur est normal ⇒ « introuvable ».
- Chaque réponse porte `X-Request-Id` (à joindre aux rapports d'erreur Sentry, sans donnée personnelle).
- `GET /me/export` renvoie un JSON en pièce jointe ; `POST /me/erasure {password}` : `204`, ou `422 ACCOUNT_HAS_OPEN_OBLIGATIONS` avec la liste des engagements.
- Le service IA est optionnel (`ai_enabled`) : `scoredBy`/`generatedBy` indiquent la source ; aucune différence de contrat.
- Non couvert par le backend (donc par le front non plus) : modération automatique du texte, rafraîchissement des jetons TikTok/Instagram, contestation d'un score IA, factures/TVA, remboursement partiel hors litige.
