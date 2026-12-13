# YouGC — application Flutter

Place de marché qui met en relation des **marques** et des **créatifs** : productions photo/vidéo, campagnes UGC de 10 à 120 créateurs,
missions, services au forfait et devis, avec paiement en séquestre, chat, livraison de fichiers et matching par IA.

Une seule base de code (Android, iOS, web) pour les trois rôles : **Marque**, **Créateur**, **Admin** (l'admin est web). Elle ne parle
qu'au backend Spring Boot (`UGC-Backend`) : REST `/api/v1` + WebSocket STOMP `/ws`. Langues : français (défaut), anglais, arabe (RTL).

| Document | Contenu |
|---|---|
| [CLAUDE.md](CLAUDE.md) | Règles du projet et acquis de chaque phase (à lire avant de modifier le code) |
| [docs/YOUGC_FRONT_SPEC.md](docs/YOUGC_FRONT_SPEC.md) | Spec du front |
| [docs/openapi.json](docs/openapi.json) | Contrat d'API (copie de `UGC-Backend/docs/openapi.json`) — il l'emporte sur la spec |
| [docs/BACKEND_API_NOTES.md](docs/BACKEND_API_NOTES.md) · [docs/ECARTS_SPEC_CONTRAT.md](docs/ECARTS_SPEC_CONTRAT.md) | Comportement réel du backend, écarts connus |
| [docs/RESTE_A_FAIRE.md](docs/RESTE_A_FAIRE.md) | Ce qui reste et les décisions à prendre (juridique, comptable, déploiement) |
| [docs/PUSH_FIREBASE.md](docs/PUSH_FIREBASE.md) · [docs/RELECTURE_ARABE.md](docs/RELECTURE_ARABE.md) | Notifications push, relecture des textes arabes |
| [tool/demo/README.md](tool/demo/README.md) | Données de démonstration locales et comptes de test |
| [docs/captures/INDEX.md](docs/captures/INDEX.md) | Captures de tous les écrans (thème clair, téléphone) ; outil dans [tool/captures](tool/captures/README.md) |

## Prérequis

Flutter stable (3.50), Java 17+ (génération du client d'API), Node (scripts `openapi/` et `tool/`), un backend qui tourne
(voir `UGC-Backend/README.md`). Android : SDK et licences à accepter (`flutter doctor --android-licenses`) ; iOS : macOS requis.

## Démarrage

```bash
flutter pub get
flutter gen-l10n          # après toute modification des .arb
```

| Cible | Commande |
|---|---|
| Web (dev) — **port 3000 obligatoire** (CORS du backend) | `flutter run -d chrome --web-port 3000 -t lib/main_dev.dart --dart-define=API_BASE_URL=http://localhost:8080/api/v1` |
| Web sans Chrome piloté (si le débogueur ne se connecte pas) | `flutter run -d web-server --web-port 3000 -t lib/main_dev.dart --dart-define=API_BASE_URL=http://localhost:8080/api/v1` |
| Android (émulateur, dev) | `flutter run --flavor dev -t lib/main_dev.dart --dart-define=API_BASE_URL=http://10.0.2.2:8080/api/v1` |
| Staging / prod | `--flavor staging -t lib/main_staging.dart` · `--flavor prod -t lib/main_prod.dart` avec `--dart-define-from-file=env/<env>.json` (modèles : `env/*.example.json`) |
| Analyse / tests | `flutter analyze` · `flutter test` |

Variables `--dart-define` : `API_BASE_URL`, `STRIPE_PUBLISHABLE_KEY` (clé **publique** seulement ; jamais de secret dans l'app),
`SENTRY_DSN` (facultatif : sans lui, aucun rapport d'erreur n'est envoyé). Le WebSocket est déduit de `API_BASE_URL`
(`http→ws`, `https→wss`, chemin `/ws` à la racine).

**Paiement** : la feuille Stripe n'existe que sur mobile et demande `--dart-define=STRIPE_PUBLISHABLE_KEY=pk_test_…` ; sur le web, les
écrans de paiement expliquent qu'il faut utiliser l'application mobile. **Web en production** : le serveur doit renvoyer `index.html`
pour toute route inconnue (URL sans `#`).

### Essayer l'app avec des données

Le backend local se remplit avec `node tool/demo/seed.mjs` (marques, créateurs, productions à tous les stades, campagne UGC, agence,
portefeuille, factures…). Les comptes de test (`marque@yougc.test`, `createur@yougc.test`, `admin@yougc.test`…) et le faux Stripe sont
décrits dans [tool/demo/README.md](tool/demo/README.md). **À ne jamais utiliser en production.**

## Client d'API (généré)

`packages/yougc_api` est **généré** depuis `docs/openapi.json` : ne jamais l'éditer à la main.

```bash
bash openapi/generate.sh      # ou .\openapi\generate.ps1 sous Windows (Java 17+, Node, Flutter dans le PATH, Git Bash)
```

Le script contourne des défauts du générateur `dart-dio` (détails en tête de `openapi/prepare_spec.mjs` et
`openapi/postprocess_client.mjs`) : enums inline remontés en types partagés, valeur `unknownDefaultOpenApi` y compris dans les listes.
Quand le backend ajoute un enum, lancer **d'abord** `node openapi/extract_enum_names.mjs <backend>/src/main/java/com/yougc/enums`,
sinon `generate.sh` vide le client avant d'échouer. La CI régénère le client et échoue s'il y a une différence ;
`test/core/api_contract_test.dart` vérifie le comportement.

## Structure

```
lib/app            routeur (go_router), garde de session et de rôle, thème
lib/core           config, api, auth, erreurs, stockage de fichiers, paiements, liens profonds, préférences
lib/design_system  tokens (couleurs, espacements, ombres), thème, composants (fond mural, cartes à photo, formulaires…)
lib/l10n           ARB FR / EN / AR (code généré dans lib/l10n/gen)
lib/features/<nom>/{data,domain,application,presentation}
packages/yougc_api client d'API généré
test, integration_test   tests (faux backends dans test/helpers)
tool               données de démo, captures d'écran, maquettes jetables
```

Une page ne parle jamais à Dio : page → provider (Riverpod) → repository → client d'API.

## Besoins fonctionnels (front)

Ce que l'application permet à chaque acteur. Règle générale : **le serveur est la seule source de vérité** des statuts, des montants,
des commissions et des droits ; l'app affiche, envoie les actions, puis relit. Chaque écran gère 4 états (chargement, vide, erreur avec
« Réessayer », données).

### Visiteur (web)
| Réf. | Besoin |
|---|---|
| V-01 | Découvrir la plateforme : accueil (étapes, métiers, FAQ, chiffres de confiance, témoignages publiés) |
| V-02 | Consulter le centre d'aide (FAQ), les ressources (articles), les pages légales et une page par métier |
| V-03 | Choisir de s'inscrire comme **marque** ou comme **créateur** depuis l'accueil |

### Compte (tous les rôles)
| Réf. | Besoin |
|---|---|
| C-01 | Inscription (rôle, langue), vérification de l'e-mail, connexion, mot de passe oublié / réinitialisation, déconnexion |
| C-02 | Session persistante (jetons en stockage sécurisé), redirection selon le rôle (`BRAND`, `CREATOR`, `ADMIN`) |
| C-03 | Réglages : langue (FR / EN / AR, sens de lecture adapté), thème clair / sombre / système, préférences de notification par famille |
| C-04 | Notifications : liste, compteur, ouverture directe de l'écran concerné ; push (FCM) |
| C-05 | Messagerie : conversations de réservation, de campagne et de devis, temps réel, pièces jointes (seulement si le fichier est sain) |
| C-06 | Données personnelles : exporter ses données, supprimer son compte (mot de passe requis, engagements en cours affichés) |
| C-07 | Signaler un contenu ou un utilisateur, suivre ses signalements |
| C-08 | Support : ouvrir un ticket (général, paiement, compte, technique), suivre le fil, répondre, fermer / rouvrir ; demander une **médiation** sur une réservation |
| C-09 | Accompagnement de démarrage : liste d'étapes à faire (profil, portfolio, tarifs, paiement ; premier projet, premier paiement) |
| C-10 | Ouvrir des liens profonds (`yougc://app/…`, liens d'e-mail) vers un écran autorisé |

### Marque
| Réf. | Besoin |
|---|---|
| M-01 | Accueil : tâches du jour, prochaine échéance, chiffres clés, fonds en séquestre par devise, campagne en cours, créateurs recommandés, reprise des productions |
| M-02 | Compléter son profil de marque ; page publique de la marque (note, délai de paiement moyen, missions ouvertes) |
| M-03 | Créer un **brief** par étapes (type de production, dates, budget, lieu…), le soumettre et recevoir des **propositions d'équipe** classées |
| M-04 | Choisir une équipe (production sur mesure) ou composer un **panier** de créateurs (jusqu'à 8), voir le total et le budget restant calculés par le serveur |
| M-05 | Rechercher des créateurs (métier, ville, tarif, disponibilité, compétences, langues, secteurs, délai, note) ; consulter un profil public, son portfolio, ses avis et ses badges |
| M-06 | Réservations : liste, détail, historique, équipe, invitations, annulation |
| M-07 | **Payer** une réservation en séquestre (mobile), voir l'état du paiement tel que le serveur le dit |
| M-08 | Recevoir les livraisons, **approuver** (libère la part du créateur) ou **demander une révision** avec commentaire |
| M-09 | Noter chaque créateur, laisser un pourboire, ouvrir un **litige** (fonds gelés) |
| M-10 | **Campagnes UGC** : assistant de création, brief IA, estimation, présélection des créateurs, offres, paiement en séquestre, suivi de l'expédition des produits, validation des contenus, statistiques, rapport PDF / CSV |
| M-11 | **Missions** : publier, recevoir des candidatures, embaucher (ferme la mission) ; **services au forfait** : commander une formule ; **devis** : demander, accepter, discuter |
| M-12 | **Engagements mensuels** avec un créateur : proposer, suivre les cycles, payer chaque cycle |
| M-13 | **Projet** d'une réservation : tableau de jalons et de tâches (liste ou colonnes), fichiers partagés versionnés avec commentaires horodatés, rendez-vous (lien visio, fichier `.ics`) et agenda |
| M-14 | **Contrats** de cession des droits : brouillon à partir d'un modèle, signature et proposition, retrait, PDF |
| M-15 | Favoris, listes de créateurs, créateurs récemment consultés, recommandations |
| M-16 | Abonnement mensuel (formule, taux de commission appliqué et taux standard), codes promo et parrainage |
| M-17 | Tableau de performance (dépenses par devise, campagnes comparées) |

### Créateur
| Réf. | Besoin |
|---|---|
| K-01 | Accueil : tâches, semaine, gains du mois, missions à pourvoir, réputation, dernier avis, portfolio, conseils, délai de validation estimé |
| K-02 | Profil : métiers, bio, tarifs, localisation, portfolio (photos, vidéos), disponibilités et indisponibilités |
| K-03 | Profil enrichi : compétences, langues, secteurs, vidéo de présentation, délai habituel, certifications, études de cas ; badges et statistiques calculés par le serveur |
| K-04 | Répondre aux **invitations** de réservation (accepter / refuser) ; chat de l'équipe |
| K-05 | **Livrer** des fichiers (brouillon, final, brut) avec file d'envoi, suivre les révisions demandées |
| K-06 | **Offres de campagne UGC** : accepter / refuser, saisir l'adresse de livraison, confirmer la réception du produit, déposer les contenus, déclarer ses statistiques ; profil UGC |
| K-07 | Compte de paiement Stripe (onboarding dans le navigateur) **ou** portefeuille ; solde, historique, compte bancaire, demande de retrait |
| K-08 | Gains par devise (part brute, commission, retenue à la source, net), factures de commission, relevés et certificats de retenue (PDF) |
| K-09 | Missions : chercher, postuler ; services au forfait : créer et gérer ses formules ; devis : répondre, refaire une offre |
| K-10 | Notation de la marque, **réponse publique** à un avis reçu, ouverture d'un litige |
| K-11 | Participer au projet : soumettre un jalon, gérer ses tâches, commenter les fichiers, répondre aux rendez-vous, **signer ou refuser** un contrat |
| K-12 | **Agence** : créer, inviter des membres, répartir les parts (total 100 %), voir ses versements ; l'agence apparaît sur le profil public |
| K-13 | Performance personnelle, accepter / refuser un engagement mensuel |

### Administrateur (web)
| Réf. | Besoin |
|---|---|
| A-01 | Accueil adapté au rôle d'admin (super, finance, modération, support) : alertes, rapprochement interne du grand livre, croissance |
| A-02 | Valider ou refuser des créateurs (à l'unité ou par lot), accorder l'exonération de retenue à la source |
| A-03 | Comptes : recherche, historique, suspension (motif obligatoire) et réactivation ; gestion de l'équipe d'administration |
| A-04 | Paiements : consulter, **rembourser** (total ou partiel, idempotent), retirer un créateur de campagne ; traiter les demandes de retrait |
| A-05 | **Litiges** : décision, motivation et pourcentage (le serveur applique les fonds) |
| A-06 | Catalogue : types de production, fourchettes de tarifs, tailles de campagne ; paramètres de la plateforme (commissions, facturation, retenue, parrainage…) |
| A-07 | Contenu public (FAQ, articles, pages légales, pages métier) et témoignages (publication = accord confirmé) |
| A-08 | Modèles de contrat, formules d'abonnement, codes promo, suivi du parrainage |
| A-09 | Modération : signalements ; fichiers (analyse antivirus) ; équipes sur mesure ; tickets de support ; factures ; journal d'audit |

### Exigences transverses
Accessibilité (texte jusqu'à 200 %, cibles tactiles, libellés sémantiques) · français / anglais / arabe avec lecture de droite à gauche ·
aucun texte, couleur ni espacement en dur · argent jamais calculé par l'app (affichage des montants du serveur, 2 ou 3 décimales selon la
devise) · idempotence des paiements et remboursements · erreurs RFC 7807 traduites (jamais de message technique) · aucune donnée
personnelle dans les logs ni dans Sentry.

## État

Les phases F0 à F9 et les sections suivantes (place de marché, métiers de conseil, mode agence, dinars tunisiens, découverte et
confiance, collaboration de projet, argent, croissance, administration, refonte des accueils et refonte visuelle) sont livrées ;
le détail de chacune est dans [CLAUDE.md](CLAUDE.md).

**Points en attente** (voir [docs/RESTE_A_FAIRE.md](docs/RESTE_A_FAIRE.md)) :
- tout ce qui touche à l'**argent** (paiement, remboursements, portefeuille, retenue à la source, abonnements, codes promo) attend une **relecture humaine** ;
- textes légaux et contrats : à faire relire par un juriste tunisien ; textes arabes : par un locuteur tunisien ;
- encaissement en dinars (TND) : éligibilité Stripe à confirmer, la plateforme reste en EUR ;
- push FCM : projet Firebase du propriétaire requis ; build Android natif non vérifié (licences du SDK) ; liens universels `https://` : en attente du domaine de déploiement.
