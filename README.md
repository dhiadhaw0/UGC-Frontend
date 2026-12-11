# YouGC — application Flutter

Une base de code (Android, iOS, web) pour les trois rôles : **Marque**, **Créateur**, **Admin**. Elle ne parle qu'au backend
Spring Boot (`UGC-Backend`) : REST `/api/v1` + WebSocket STOMP `/ws`.

Documentation : [CLAUDE.md](CLAUDE.md) (règles) · [docs/YOUGC_FRONT_SPEC.md](docs/YOUGC_FRONT_SPEC.md) (spec) ·
[docs/BACKEND_API_NOTES.md](docs/BACKEND_API_NOTES.md) (comportement du backend) · [docs/ECARTS_SPEC_CONTRAT.md](docs/ECARTS_SPEC_CONTRAT.md).

## Démarrage

```bash
flutter pub get
flutter gen-l10n          # après toute modification des .arb
```

| Cible | Commande |
|---|---|
| Web (dev) — **port 3000 obligatoire** (CORS du backend) | `flutter run -d chrome --web-port 3000 -t lib/main_dev.dart --dart-define=API_BASE_URL=http://localhost:8080/api/v1` |
| Android (émulateur, dev) | `flutter run --flavor dev -t lib/main_dev.dart --dart-define=API_BASE_URL=http://10.0.2.2:8080/api/v1` |
| Staging / prod | `--flavor staging -t lib/main_staging.dart` · `--flavor prod -t lib/main_prod.dart` avec `--dart-define-from-file=env/<env>.json` (modèles : `env/*.example.json`) |
| Analyse / tests | `flutter analyze` · `flutter test` |

Variables `--dart-define` : `API_BASE_URL`, `STRIPE_PUBLISHABLE_KEY` (clé **publique** seulement ; jamais de secret dans l'app), `SENTRY_DSN` (facultatif : sans lui, aucun rapport d'erreur n'est envoyé).
Le WebSocket est déduit de `API_BASE_URL` (`http→ws`, `https→wss`, chemin `/ws` à la racine).

Backend local : voir `UGC-Backend/README.md` (`docker compose up -d` puis `./mvnw spring-boot:run`, Swagger sur `:8080/swagger-ui.html`).

## Client d'API (généré)

`packages/yougc_api` est **généré** depuis `docs/openapi.json` (copie de `UGC-Backend/docs/openapi.json`) : ne jamais l'éditer à la main.

```bash
./openapi/generate.sh      # ou .\openapi\generate.ps1 sous Windows (Java 17+, Node, Flutter, Git Bash)
```

Le script contourne des défauts du générateur `dart-dio` (détails en tête de `openapi/prepare_spec.mjs` et `openapi/postprocess_client.mjs`) :
enums inline remontés en types partagés nommés comme côté Java, valeur `unknownDefaultOpenApi` y compris dans les **listes**.
Quand le backend ajoute un enum, relancer `node openapi/extract_enum_names.mjs <backend>/src/main/java/com/yougc/enums`.
La CI régénère le client et échoue s'il y a une différence ; `test/core/api_contract_test.dart` vérifie le comportement.

## Structure

`lib/app` (routeur, thème) · `lib/core` (config, api, auth, erreurs, temps réel…) · `lib/design_system` (tokens, thème, composants) ·
`lib/l10n` (ARB FR + EN, code généré dans `lib/l10n/gen`) · `lib/features/<nom>/{data,domain,application,presentation}`.

## État

Phases **F0** (socle), **F1** (authentification et rôles), **F2** (profils, catalogue, portfolio, recherche de créateurs) **F3** (Smart Brief, propositions, panier BUILD, création de booking) **F4** (réservations, invitations, chat temps réel, notifications) et **F5** (paiement en séquestre, compte de paiement créateur) **F6** (livraison, revue, avis, litiges) **F7** (campagnes UGC : assistant en 7 étapes, brief IA, présélection Brand Fit, offres, dépôt en séquestre, contenus, statistiques, rapport) et **F8** (expédition des produits, back-office admin web : créateurs, paiements et remboursements, litiges, équipes sur mesure, tarifs, paramètres, signalements, fichiers, audit) et **F9** (réglages : langue, thème, compte, export et suppression des données ; accessibilité ; Sentry sans donnée personnelle ; liens profonds ; push FCM) terminées — **F5 à F8 sont en attente de relecture humaine**, elles manipulent de l'argent ; le push FCM attend un projet Firebase ; les liens universels `https://` et l'URL web sans `#` attendent le domaine de déploiement (voir `docs/ECARTS_SPEC_CONTRAT.md` §F9). Pour payer : `--dart-define=STRIPE_PUBLISHABLE_KEY=pk_test_…` (mobile seulement, pas de feuille de paiement sur le web).
