# Captures de toute l'application

Outil jetable (hors app) : pilote l'application web réelle avec Chrome (puppeteer-core) et enregistre chaque écran.

Prérequis : `npm i puppeteer-core` dans ce dossier, Chrome installé, backend sur :8080 avec les données de démo (`tool/demo`),
app web servie sur :3000 (`flutter run -d web-server --web-port 3000 --release -t lib/main_dev.dart --dart-define=API_BASE_URL=http://localhost:8080/api/v1`).

```
node capture.mjs --accounts=marque,createur,admin --theme=light --size=phone --out=../../docs/captures/clair-mobile
node index.mjs ../../docs/captures      # écrit docs/captures/INDEX.md
```
Comptes : `public, marque, marque-ugc, marque-atlas, createur, createur-video, createur-ugc, createur-portefeuille, createur-agence, createur-attente, admin`.
Options : `--theme=light|dark`, `--size=phone|desktop`, `--maxparts=6`.
Connue : la page publique d'une marque vue par un créateur n'est pas captée (identifiant mal lu) ; celle de la marque l'est.
