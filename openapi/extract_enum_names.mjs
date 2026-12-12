// Outil (à lancer à la main quand le backend ajoute ou modifie un enum) : lit les enums Java du
// backend et écrit openapi/enum_names.json = { "VALEUR1|VALEUR2|…": "NomDeLEnum" }.
// `prepare_spec.mjs` s'en sert pour donner aux enums inline de la spec leur vrai nom Java.
//
// Usage : node openapi/extract_enum_names.mjs <backend>/src/main/java/com/yougc/enums
import { readdirSync, readFileSync, writeFileSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';

const dir = process.argv[2];
if (!dir) {
  console.error('Usage : node extract_enum_names.mjs <dossier enums du backend>');
  process.exit(2);
}

const names = {};
for (const file of readdirSync(dir).filter((f) => f.endsWith('.java'))) {
  const src = readFileSync(join(dir, file), 'utf8');
  const match = src.match(/enum\s+(\w+)\s*\{([^}]*)\}/s);
  if (!match) continue;
  // Les commentaires (Javadoc compris) peuvent contenir des virgules : on les retire avant de découper.
  const values = match[2]
    .replace(/\/\*[\s\S]*?\*\//g, '')
    .replace(/\/\/.*$/gm, '')
    .split(',')
    .map((v) => v.replace(/\/\/.*$/gm, '').trim())
    .filter((v) => /^[A-Z][A-Z0-9_]*$/.test(v));
  if (values.length === 0) continue;
  const key = [...values].sort().join('|');
  if (names[key] && names[key] !== match[1]) {
    console.warn(`Même ensemble de valeurs pour ${names[key]} et ${match[1]} : ${match[1]} ignoré.`);
    continue;
  }
  names[key] = match[1];
}

const out = join(dirname(fileURLToPath(import.meta.url)), 'enum_names.json');
const sorted = Object.fromEntries(Object.entries(names).sort(([, a], [, b]) => a.localeCompare(b)));
writeFileSync(out, JSON.stringify(sorted, null, 2) + '\n');
console.log(`${Object.keys(sorted).length} enums écrits dans ${out}`);
