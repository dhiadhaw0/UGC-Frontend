# Captures de toutes les interfaces

Outil jetable (hors app) : pilote l'application web réelle avec Chrome (puppeteer-core) et garde **une capture par interface**.

Prérequis : `npm i puppeteer-core` dans ce dossier, Chrome installé, backend avec les données de démo (`tool/demo`),
app web servie sur :3000 (`flutter run -d web-server --web-port 3000 --release -t lib/main_dev.dart --dart-define=API_BASE_URL=http://localhost:8080/api/v1`).
Si le backend n'est pas sur :8080 : `API=http://localhost:8081/api/v1 node capture.mjs …` (et le même `API_BASE_URL` pour l'app).

```
# 1. une capture par écran, brutes (un dossier par compte)
node capture.mjs --accounts=public,marque,marque-ugc,marque-atlas,createur,createur-video,createur-ugc,createur-portefeuille,createur-agence,createur-attente,admin --single=1 --maxparts=1 --theme=light --size=phone --out=raw
# 2. ne garder qu'une image par interface (dédoublonnage par rôle et par image) + INDEX.md
node curate.mjs raw ../../docs/captures
```
Options : `--theme=light|dark`, `--size=phone|desktop`. Sans `--single=1 --maxparts=1`, les écrans longs sont découpés en plusieurs images.
Limite : une page de formulaire qui exige un paramètre d'URL (ex. nouveau devis) peut afficher l'écran précédent ; elle est alors écartée comme doublon.
