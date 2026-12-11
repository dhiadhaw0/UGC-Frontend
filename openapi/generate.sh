#!/usr/bin/env bash
# Génère le client Dio (packages/yougc_api) depuis le contrat du backend.
# Usage : ./openapi/generate.sh [chemin/vers/openapi.json]
# Prérequis : Java 17+, Node (npx) ; Flutter dans le PATH.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SPEC="${1:-$ROOT/docs/openapi.json}"
OUT="$ROOT/packages/yougc_api"
WORK="$ROOT/build/openapi"
GENERATOR_VERSION="7.10.0"

# On vide le contenu plutôt que le dossier : un éditeur (analyseur Dart) peut garder
# un verrou sur le dossier lui-même, surtout sous Windows.
mkdir -p "$OUT" "$WORK"
find "$OUT" -mindepth 1 -delete
find "$WORK" -mindepth 1 -delete

# 1. Copie corrigée de la spec (contournement d'un bug du générateur, voir le script).
node "$ROOT/openapi/prepare_spec.mjs" "$SPEC" "$WORK/openapi.json"

# 2. Génération.
npx --yes @openapitools/openapi-generator-cli@2 version-manager set "$GENERATOR_VERSION" >/dev/null
npx --yes @openapitools/openapi-generator-cli@2 generate \
  --input-spec "$WORK/openapi.json" \
  --generator-name dart-dio \
  --output "$OUT" \
  --config "$ROOT/openapi/config.yaml"

# 3. Correctifs du code généré.
node "$ROOT/openapi/postprocess_client.mjs" "$OUT"

# Le générateur écrit un pubspec avec un vieux SDK (>=2.17) : json_serializable
# produit alors du code que ce langage ne sait pas lire. On aligne sur l'app.
sed -i \
  -e "s|^  sdk: .*|  sdk: ^3.14.0|" \
  -e "s|^  dio: .*|  dio: ^5.11.1|" \
  -e "s|^  json_annotation: .*|  json_annotation: ^4.12.0|" \
  -e "s|^  json_serializable: .*|  json_serializable: ^6.15.2|" \
  "$OUT/pubspec.yaml"

# 4. Code json_serializable. Un enum inconnu (valeur ajoutée par un backend plus
#    récent) devient `unknownDefaultOpenApi` au lieu de planter : voir
#    openapi/config.yaml (enumUnknownDefaultCase).
( cd "$OUT" && flutter pub get && dart run build_runner build )

# 5. Correctif des fichiers .g.dart (valeur inconnue dans les listes d'enums).
node "$ROOT/openapi/postprocess_client.mjs" "$OUT"
echo "Client généré dans $OUT"
