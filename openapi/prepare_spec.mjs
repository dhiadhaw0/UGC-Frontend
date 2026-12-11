// Prétraitement de docs/openapi.json AVANT génération (le fichier source n'est pas modifié).
//
// Deux contournements de défauts de `dart-dio` :
//
// 1. Enums inline. springdoc écrit chaque enum Java « en ligne » dans chaque modèle ; le générateur
//    en fait alors une copie par modèle (`BookingViewStatusEnum`, `BookingSummaryViewStatusEnum`…)
//    et se trompe sur les doublons. On remonte chaque enum inline en schéma partagé, nommé comme
//    l'enum Java (`BookingStatus`, `CreativeRole`…) grâce à openapi/enum_names.json (produit par
//    extract_enum_names.mjs). Un seul type Dart par enum, comme le demande le spec du front.
//    Un enum absent de enum_names.json fait échouer le script (dérive à corriger) plutôt que
//    de produire un nom arbitraire.
//
// 2. Tableaux `uniqueItems: true` (Set Java) : le générateur produit `Set<InvalidType>` pour un
//    enum inline. Sans `uniqueItems` on obtient une `List<...>` correcte ; le serveur garantit déjà
//    l'unicité.
//
// Usage : node openapi/prepare_spec.mjs <entrée.json> <sortie.json>
import { readFileSync, writeFileSync, mkdirSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';

const [input, output] = process.argv.slice(2);
if (!input || !output) {
  console.error('Usage : node prepare_spec.mjs <entrée.json> <sortie.json>');
  process.exit(2);
}

const here = dirname(fileURLToPath(import.meta.url));
const enumNames = JSON.parse(readFileSync(join(here, 'enum_names.json'), 'utf8'));
const spec = JSON.parse(readFileSync(input, 'utf8'));

spec.components ??= {};
spec.components.schemas ??= {};

// 3. Collision de noms « BriefView » (DÉFAUT DU CONTRAT, à corriger côté backend).
//    Deux records Java portent ce nom : `BriefDtos.BriefView` (brief de production) et `UgcDtos.BriefView`
//    (brief de campagne UGC). springdoc ne garde qu'un schéma `BriefView`, celui de l'UGC : les routes
//    `/briefs/**` sont alors décrites avec les champs de l'UGC et le client perd `objective`, `style`,
//    `location`, les dates, le budget et `status` du brief de production.
//    Correctif backend proposé : renommer le record UGC en `UgcBriefView`. On reproduit ici EXACTEMENT ce
//    renommage (les noms Dart ne changeront donc pas quand le backend sera corrigé) :
//      - `BriefView`    = brief de production (champs lus dans BriefDtos.java) ;
//      - `UgcBriefView` = brief UGC (routes /ugc/**).
//    Ce correctif s'efface seul dès que `UgcBriefView` existe dans le contrat.
function fixBriefViewCollision() {
  const schemas = spec.components.schemas;
  const current = schemas.BriefView;
  if (!current || schemas.UgcBriefView || !current.properties?.campaignId) return false;

  schemas.UgcBriefView = current;
  const uuid = { type: 'string', format: 'uuid' };
  schemas.BriefView = {
    type: 'object',
    properties: {
      id: uuid,
      brandId: uuid,
      productionTypeId: uuid,
      objective: { type: 'string' },
      style: { type: 'string' },
      location: { type: 'string' },
      timelineStart: { type: 'string', format: 'date' },
      timelineEnd: { type: 'string', format: 'date' },
      budgetTier: { type: 'string', enum: ['BUDGET_FRIENDLY', 'STANDARD', 'PREMIUM'] },
      budgetAmount: { type: 'number' },
      currency: { type: 'string' },
      campaignSize: { type: 'string', enum: ['S', 'M', 'L'] },
      bookingMode: { type: 'string', enum: ['BUILD', 'SUGGEST', 'CURATED'] },
      status: { type: 'string', enum: ['DRAFT', 'SUBMITTED', 'MATCHED', 'BOOKED', 'CANCELLED'] },
      createdAt: { type: 'string', format: 'date-time' },
      updatedAt: { type: 'string', format: 'date-time' },
    },
  };

  // Les routes UGC gardent la forme UGC (désormais `UgcBriefView`).
  let repointed = 0;
  for (const [path, item] of Object.entries(spec.paths)) {
    if (!path.startsWith('/api/v1/ugc/')) continue;
    (function walk(node) {
      if (Array.isArray(node)) return node.forEach(walk);
      if (!node || typeof node !== 'object') return;
      if (node.$ref === '#/components/schemas/BriefView') {
        node.$ref = '#/components/schemas/UgcBriefView';
        repointed++;
      }
      Object.values(node).forEach(walk);
    })(item);
  }
  console.warn(
    `ATTENTION : collision BriefView corrigée dans la copie de la spec (${repointed} références UGC repointées). ` +
      'À corriger dans le backend : renommer UgcDtos.BriefView en UgcBriefView.',
  );
  return true;
}
fixBriefViewCollision();

let strippedUnique = 0;
let hoisted = 0;
const hoistedNames = new Set();
const unknown = new Map(); // clé de valeurs -> premier chemin rencontré

function walk(node, path) {
  if (Array.isArray(node)) {
    node.forEach((child, i) => walk(child, `${path}[${i}]`));
    return;
  }
  if (!node || typeof node !== 'object') return;

  if (node.type === 'array' && node.uniqueItems === true) {
    delete node.uniqueItems;
    strippedUnique++;
  }

  for (const [key, child] of Object.entries(node)) {
    if (isInlineEnum(child)) {
      const values = child.enum;
      const sortedKey = [...values].sort().join('|');
      const name = enumNames[sortedKey];
      if (!name) {
        if (!unknown.has(sortedKey)) unknown.set(sortedKey, `${path}/${key}`);
        continue;
      }
      if (!hoistedNames.has(name)) {
        spec.components.schemas[name] = { type: 'string', enum: values };
        hoistedNames.add(name);
      }
      node[key] = { $ref: `#/components/schemas/${name}` };
      hoisted++;
    } else {
      walk(child, `${path}/${key}`);
    }
  }
}

function isInlineEnum(n) {
  return n && typeof n === 'object' && !Array.isArray(n) && n.type === 'string' && Array.isArray(n.enum);
}

// Ne pas toucher aux enums déjà déclarés comme schémas (rien à faire) : on ne parcourt que le reste.
walk(spec.paths, 'paths');
const componentSchemas = spec.components.schemas;
for (const [name, schema] of Object.entries({ ...componentSchemas })) {
  if (hoistedNames.has(name)) continue;
  walk(schema, `components/schemas/${name}`);
}

if (unknown.size > 0) {
  console.error('Enums absents de openapi/enum_names.json (relancer extract_enum_names.mjs) :');
  for (const [k, p] of unknown) console.error(`  ${k.slice(0, 80)}  (ex. ${p})`);
  process.exit(1);
}

mkdirSync(dirname(output), { recursive: true });
writeFileSync(output, JSON.stringify(spec, null, 2));
console.log(
  `Spec préparée : ${hoisted} enum(s) inline remontés en ${hoistedNames.size} schémas nommés, ` +
    `${strippedUnique} tableau(x) uniqueItems converti(s) en liste.`,
);
