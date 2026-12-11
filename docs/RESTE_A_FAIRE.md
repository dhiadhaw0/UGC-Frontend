# Reste à faire (hors IA) — état au 9 décembre 2026 (mis à jour après la tranche backend + gains)

> **Fait depuis** : §3 points 1 (gains), 3 (lecture des avis et des litiges), 4 (offre seule) ; langue `ar`, e-mails d'authentification localisés, téléphone `+216` (backend) ; écran « Mes gains », historique des litiges, avis relus, offre lue seule (front). **Fait depuis** : argent à 3 décimales (voir « Paiement en Tunisie » ci-dessous). **Pas fait par décision** : liste des missions (`GET /bookings` suffit), invitations en attente (le front refiltre toujours).

Inventaire établi à partir du contrat (`openapi.json`), des listes « pas fait » de `ECARTS_SPEC_CONTRAT.md`, de
`UGC-Backend/docs/DECISIONS_A_VALIDER.md` et d'une comparaison méthodique entre les méthodes du client généré et le code de `lib/`.
Les cases **[Front]** se font dans ce dépôt sans attendre le backend ; **[Back]** exige un changement dans `UGC-Backend` ;
**[Vous]** dépend d'un compte, d'un domaine ou d'une décision du propriétaire.

## 1. Écrans manquants alors que le contrat a l'endpoint — [Front]

Les lignes 1 à 3 sont faites (réglages › Notifications, litige sur la part d'un créateur depuis la page des contenus de la marque et l'offre du créateur, réglages › Mes signalements). Limite connue de la ligne 1 : `GET /notifications/preferences` ne renvoie que les choix enregistrés ; l'écran recopie la règle par défaut du serveur (tout actif sauf l'e-mail des messages). **Côté backend, renvoyer la matrice effective supprimerait cette copie.**
| # | Manque | Endpoints | Remarque |
|---|---|---|---|
| 1 | ✅ *Fait le 9 déc. 2026* — **Préférences de notification** (canaux IN_APP / EMAIL / PUSH par type) et **synchronisation de la langue** | `GET/PUT /notifications/preferences` | Jamais appelés. Réglage attendu par tout utilisateur ; c'est aussi la langue des e-mails et des push. |
| 2 | ✅ *Fait* — **Litige sur la part d'un créateur de campagne** | `POST /ugc/campaign-creators/{id}/disputes` | Seul le litige de réservation existe. Côté marque et côté créateur. |
| 3 | ✅ *Fait* — **Mes signalements** et leur état | `GET /reports/mine` | On peut signaler (`POST /reports`) mais jamais voir la suite. |
| 4 | **Connexions aux réseaux sociaux** : état et déconnexion | `GET /creators/me/social-connections`, `DELETE …/{platform}` | L'état et la déconnexion se font sans SDK. Le **branchement** (`PUT …/{platform}`) exige un jeton OAuth du SDK TikTok/Meta/YouTube, donc des identifiants d'application ([Vous]). |
| 5 | Détail d'un type de production | `GET /production-types/{id}` | Mineur : le catalogue en liste suffit aujourd'hui. |
| 6 | Notification **au premier plan** | — | `flutter_local_notifications` est dans `pubspec.yaml` mais n'est pas utilisé ; le compteur se relit par minuteur. |

## 1 bis. Place de marché (missions, services, devis) — ajoutée le 10 décembre 2026
Backend (`V19__marketplace.sql`) et front livrés ; **à relire avant mise en ligne : ce parcours crée des réservations à payer.**
Ce qui manque encore :
- **Pas d'historique d'états** pour les missions, candidatures, services et devis (le backend n'écrit pas de ligne d'historique, contrairement à ses autres machines à états).
- **Pas d'image de couverture** pour un service ; pas de galerie d'exemples.
- **Pas de rappel d'échéance** pour une réservation directe : seul `deliveryDays` est stocké.
- **Euro uniquement** pour ces trois parcours (`DirectBookingService.CURRENCY`), comme le reste de l'argent tant que la décision `TND` n'est pas prise.
- **Expiration d'un devis calculée à la lecture** (aucun planificateur) : une offre périmée reste `OFFERED` en base mais est servie `EXPIRED`.
- `CREATOR_NOT_PAYABLE` n'est signalé qu'à l'embauche, à la commande ou à l'acceptation : prévenir le créateur sans compte de paiement quand il publie un service ou postule.
- Liens profonds (`routeForDeepLink`) : les nouvelles routes ne sont pas encore dans la liste blanche ; seules les notifications in-app et push y mènent.
- Export des données et effacement du compte : couverture des nouvelles tables à vérifier.
- Textes arabes de ce module : à faire relire par un locuteur tunisien, comme le reste.

## 1 ter. Métiers de conseil et mode agence — section B, 10 décembre 2026
- **Fait** : 8 nouveaux métiers (stratégie, community management, rédaction, graphisme, motion, SEO, publicité payante, relations presse), livrables-documents (PDF, docx, xlsx, pptx, txt, csv) côté backend et front.
- **Vérifié le 11 décembre 2026** : la migration `V20__consulting_roles.sql` et la suite d'intégration complète passent.
- **Fait** : mode agence (backend + front, à relire car il touche l'argent). Un créateur crée une agence (il en est le propriétaire et l'agence se présente sous son profil), invite des créateurs, fixe les parts en points de base (total toujours 100 %), désigne un responsable de compte. Chaque membre est payé **séparément** sur **son propre compte Stripe**, avec la commission calculée sur **sa** part ; **pas de portefeuille** (décision explicite). Les parts sont **figées à la création du membre de réservation** (modifier l'agence ensuite ne change pas les réservations en cours).
- **Vérifié le 11 décembre 2026** : `V20`/`V21`/`V22`, `AgencyIT`, `IndexAuditIT`, `AccessControlAuditIT`, `OpenApiIT` (496 tests d'intégration verts) ; le contrat exporté est identique à `docs/openapi.json`.
- **Pas couvert (v1 agence)** : les parts de **campagne UGC** (pas de partage, le propriétaire est payé seul) ; le responsable de compte n'est qu'une désignation (aucun droit supplémentaire sur réservations ou chat) ; le propriétaire ne peut pas quitter ni dissoudre l'agence ; l'export de données ne contient pas les données d'agence. Suppression de compte bloquée tant que le créateur est dans une agence ou a un versement figé en attente.
- Textes arabes du mode agence : à faire relire par un locuteur tunisien.
- **Pas fait** : regroupement des métiers par famille (production / stratégie et contenu) dans les listes déroulantes, à faire si la liste de 19 devient longue.

## 1 quater. Paiement en Tunisie — 11 décembre 2026
- **Fait** : le modèle d'argent gère le dinar (TND, 3 décimales) de bout en bout, vérifié par `TndMoneyIT` : encaissement et contrôle du webhook en millimes, commission arrondie au millime, libération, remboursement partiel, grand livre équilibré, répartition d'agence. Montants trop précis = refus (422), jamais d'arrondi. Liste blanche de devises (TND, EUR). Front : affichage et saisie à 3 décimales. Migration V22 (colonnes `NUMERIC(12,3)`).
- **BLOQUANT — encaisser en TND avec Stripe** : la page d'aide Stripe liste les devises à 3 décimales encaissables comme BHD, JOD, KWD, OMR, **sans le TND** (source : page d'aide des Émirats, non vérifiée sur un compte réel). Tant que ce n'est pas confirmé, `Currencies.PLATFORM` reste `"EUR"` : le passer à `"TND"` ferait échouer tous les paiements. À faire par vous : demander à Stripe (a) dans quel pays votre société doit être immatriculée pour ouvrir le compte, (b) si le TND est encaissable, (c) si vos créateurs tunisiens peuvent recevoir des versements en TND (Stripe liste la Tunisie comme pays de versement, virement local SIBTEL).
- **Si Stripe ne peut pas encaisser en TND** : deux voies. (1) Encaisser en EUR (ou USD) et verser en TND : le séquestre reste identique, il faut décider qui porte le change. (2) Passerelle tunisienne (Konnect, Flouci) : je n'ai trouvé aucune documentation de séquestre ni de versement automatique aux créateurs ; la plateforme garderait elle-même les fonds, ce qui relève d'un avis juridique tunisien. Ni l'une ni l'autre n'est construite.
- **Pour basculer en TND une fois l'encaissement résolu** : changer `Currencies.PLATFORM`, ajouter une migration qui change le défaut `DEFAULT 'EUR'` des colonnes `currency`, convertir les fourchettes de tarifs (`rate_ranges`, seedées en EUR) et les réglages de prix par défaut UGC, puis rejouer `TndMoneyIT` sur un parcours complet.
- **Pas fait** : plusieurs devises dans une même plateforme (une réservation mêlant un tarif EUR et un tarif TND n'est pas contrôlée) ; conversion de change.
- **Textes arabes** : `docs/RELECTURE_ARABE.md` liste les 225 textes sensibles (argent, séquestre, litiges, agences) en français et arabe, à faire relire par un locuteur tunisien.

## 2. Qualité et mise en production — [Front] / [Vous]
- **Aucun test de bout en bout contre le vrai backend** : `integration_test/` est vide. Les 560+ tests tournent contre un faux serveur ;
  l'app n'a été lancée contre le vrai backend qu'aujourd'hui (et le premier essai a révélé le lien d'e-mail sans `#`). Chaque « À vérifier contre le vrai backend »
  des phases F3 à F9 reste ouvert.
- **Android jamais compilé** (licences SDK, [Vous]) ; iOS impossible sur Windows. Les réglages natifs de `flutter_stripe` (F5) et le schéma `yougc://` (F9) ne sont pas validés.
- **Firebase absent** (`google-services.json`, `GoogleService-Info.plist`) : aucun push réel.
- **Liens d'e-mail sur mobile** : le backend ne génère que des liens `https://APP_BASE_URL/…` ; sans liens universels / App Links ([Vous] : domaine + `assetlinks.json` + `apple-app-site-association`), un lien cliqué sur téléphone s'ouvre dans le navigateur, pas dans l'app.
- **Déploiement web** : la stratégie d'URL sans `#` est maintenant active ; le serveur web de production doit renvoyer `index.html` pour toute route inconnue.
- **Retour de l'onboarding Stripe** vers l'app : pas branché ; l'état se relit au retour au premier plan.
- **Accessibilité** : seulement des tests automatiques ; aucun passage avec un lecteur d'écran réel.
- Icônes, écran de démarrage, noms et captures pour les stores : non vérifiés.
- Pas de mode hors ligne ni de cache durable (volontaire, à confirmer).

## 3. Ce que le **backend** devrait ajouter pour que le front soit complet — [Back]
| # | Manque | Effet aujourd'hui |
|---|---|---|
| 1 | `GET /creators/me/earnings` (gains agrégés) | Le créateur ne voit que sa part, réservation par réservation ; aucun total ni historique. |
| 2 | `GET /creators/me/missions` | L'onglet Missions recompose depuis `GET /bookings`. |
| 3 | **Lecture des avis et des litiges** pour marque et créateur | Un avis déjà posté ne se découvre que par `409 REVIEW_ALREADY_POSTED` ; l'état d'un litige se déduit du statut `DISPUTED`. |
| 4 | Lecture d'**une offre** et liste des **invitations** en attente | L'écran refiltre la liste des réservations côté appareil. |
| 5 | Les **6 composantes du Brand Fit** dans `ShortlistEntry` | On n'affiche que le score global et sa source. |
| 6 | **Remplacer / retirer un créateur** côté marque | Seul l'admin peut retirer un créateur de campagne (depuis un litige). |
| 7 | Admin : **lecture** des paramètres métier (`platform_settings`), **écriture** du catalogue (types de production, rôles, catégories), vérification par lot, recherche texte, aperçu complet d'un contenu signalé | L'écran des paramètres est en écriture seule ; « Catalogue » = fourchettes de tarifs uniquement. |
| 8 | Liens d'e-mail adaptés au mobile (ou schéma `yougc://`) | Voir §2. |

Déjà listés par le backend lui-même (`DECISIONS_A_VALIDER.md` §3) : première publication à retrouver automatiquement, rafraîchissement des jetons TikTok/Instagram,
modération automatique du texte et des images, contestation d'un score, remboursement partiel hors litige, **facturation et TVA**, scrape Prometheus
(`/actuator/prometheus` exige un JWT admin), révocation générale des jetons d'accès (15 min de validité).

## 4. À faire par vous (comptes, juridique, décisions) — [Vous]
- **Stripe** : un tour complet en mode test (onboarding créateur, paiement, webhook, libération, remboursement) — jamais fait, ni côté back ni côté front.
- **Firebase** (`FCM_PROJECT_ID`, `FCM_SERVICE_ACCOUNT_BASE64`, `FCM_ENABLED=true`), **applications TikTok/Meta** (revue d'application), `YOUTUBE_DATA_KEY`.
- **Textes légaux** : politique de confidentialité, conditions d'utilisation, mentions, registre des traitements, durées de conservation (à valider par un juriste). L'app n'a aucun écran pour les afficher.
- **Domaine** de production, certificats, `APP_BASE_URL`, `TRUSTED_PROXIES`, CORS.
- Décisions : formule du ROI (`ugc_benchmark_cpm`), commission, règle de remboursement d'un retrait de créateur.
- Création du premier **admin** : variables `ADMIN_EMAIL` / `ADMIN_PASSWORD` au démarrage du backend.

## 5. Point d'environnement local à vérifier
Au démarrage du backend en local : `Storage bucket 'yougc-files' could not be verified/created … Read timed out`. MinIO répond (`/minio/health/live` = 200), mais si le bucket n'existe pas, **tout envoi de fichier** (portfolio, livrables, pièces jointes) échouera. À vérifier dans la console MinIO (`http://localhost:9001`).

## Ordre conseillé
1. Parcours réel de bout en bout (inscription → profil → brief → réservation ; paiement sur Android avec Stripe test) et correction des écarts trouvés.
2. §1 points 1 à 3 (préférences, litige de campagne, mes signalements), puis §3 points 1 à 4 côté backend.
3. Mobile : Android, Firebase, liens universels.
4. Juridique, facturation, mise en production.
