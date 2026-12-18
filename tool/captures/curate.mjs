// Garde UNE capture par interface et génère INDEX.md.
//   node curate.mjs <dossier brut (sortie de capture.mjs --single=1)> <docs/captures>
// Dans un même rôle, une interface qui apparaît chez plusieurs comptes n'est gardée qu'une fois (le premier compte).
import fs from 'node:fs';
import path from 'node:path';
import crypto from 'node:crypto';

const [raw, out] = process.argv.slice(2);
const GROUPS = [
  ['01-visiteur', 'Visiteur (sans connexion)', ['public']],
  ['02-marque', 'Marque', ['marque', 'marque-ugc', 'marque-atlas']],
  ['03-createur', 'Créateur', ['createur', 'createur-video', 'createur-ugc', 'createur-portefeuille', 'createur-agence']],
  ['04-createur-en-attente', 'Créateur en attente de validation (accueil seulement)', ['createur-attente'], ['accueil']],
  ['05-admin', 'Administrateur', ['admin']],
];
fs.mkdirSync(out, { recursive: true });
let md = "# Captures de l'application YouGC\n\nUne capture par interface (application web réelle, thème clair, format téléphone 390 × 844, données de démonstration). " +
  'Générées par `tool/captures` (`capture.mjs --single=1` puis `curate.mjs`).\n\n';
let total = 0;
for (const [dir, title, accounts, only] of GROUPS) {
  const seen = new Set();
  const hashes = new Set();
  const items = [];
  for (const a of accounts) {
    let rows = [];
    try { rows = JSON.parse(fs.readFileSync(path.join(raw, a, '_index.json'), 'utf8')); } catch { continue; }
    for (const r of rows) {
      if (r.flag || seen.has(r.name) || (only && !only.includes(r.name))) continue;
      const src = path.join(raw, a, `${String(r.n).padStart(3, '0')}-${r.name}.jpg`);
      if (!fs.existsSync(src)) continue;
      const h = crypto.createHash('md5').update(fs.readFileSync(src)).digest('hex');
      if (hashes.has(h)) continue; // même image = même interface
      hashes.add(h);
      seen.add(r.name);
      items.push({ name: r.name, src, url: r.url.replace(/[0-9a-f]{8}-[0-9a-f-]{27}/g, ':id') });
    }
  }
  const target = path.join(out, dir);
  fs.rmSync(target, { recursive: true, force: true });
  fs.mkdirSync(target, { recursive: true });
  md += `## ${title} — ${items.length} interfaces\n\n`;
  items.forEach((it, i) => {
    const file = `${String(i + 1).padStart(3, '0')}-${it.name}.jpg`;
    fs.copyFileSync(it.src, path.join(target, file));
    md += `<a href="${dir}/${file}"><img src="${dir}/${file}" width="170" alt="${it.name}" title="${it.name} — ${it.url}"></a> `;
    total++;
  });
  md += '\n\n';
  md += '<details><summary>Liste</summary>\n\n' + items.map((it, i) => `${i + 1}. \`${it.name}\` — \`${it.url}\``).join('\n') + '\n\n</details>\n\n';
}
md += `_Total : ${total} captures._\n`;
fs.writeFileSync(path.join(out, 'INDEX.md'), md);
console.log('captures gardées :', total);
