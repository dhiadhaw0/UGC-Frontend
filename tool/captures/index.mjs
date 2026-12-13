// Génère docs/captures/INDEX.md (aperçu de toutes les captures) à partir des dossiers.
//   node index.mjs <docs/captures>
import fs from 'node:fs';
import path from 'node:path';

const root = process.argv[2];
const TITLES = {
  public: 'Visiteur (sans connexion)',
  marque: 'Marque — Atelier Soleil (production en cours, devis, contrats, abonnement)',
  'marque-ugc': 'Marque — Jasmin Beauty (campagne UGC, expédition produit)',
  'marque-atlas': 'Marque — Atlas Café (production terminée, avis, pourboire, engagement)',
  createur: 'Créateur — Lina (photographe)',
  'createur-video': 'Créateur — Karim (vidéaste)',
  'createur-ugc': 'Créateur — Ines (UGC, offres de campagne)',
  'createur-portefeuille': 'Créateur — Nour (portefeuille, retraits)',
  'createur-agence': 'Créateur — Studio Lumière (agence)',
  'createur-attente': 'Créateur — Nadia (profil en attente de validation)',
  admin: 'Administrateur',
};
const THEMES = { 'clair-mobile': 'Thème clair — téléphone (390 × 844)', 'sombre-mobile': 'Thème sombre — téléphone (390 × 844)', 'clair-bureau': 'Thème clair — ordinateur (1280 × 800)', 'sombre-bureau': 'Thème sombre — ordinateur (1280 × 800)' };

let md = '# Captures de l\'application YouGC\n\n';
md += 'Captures de **l\'application réelle** (version web, build release) avec les données de démonstration, prises par `tool/captures/capture.mjs`.\n';
md += 'Les écrans longs sont découpés en plusieurs images (`_2`, `_3`…, défilement vers le bas). Un ⚠ signale un écran qui affiche une erreur ou « introuvable » : ' +
  'dans la démo, c\'est le plus souvent une route qui n\'a pas de données pour ce compte, pas un bug.\n\n';
const sets = fs.readdirSync(root, { withFileTypes: true }).filter((d) => d.isDirectory()).map((d) => d.name).sort();
let total = 0;
md += '## Sommaire\n\n';
for (const s of sets) md += `- [${THEMES[s] ?? s}](#${(THEMES[s] ?? s).toLowerCase().replace(/[^a-z0-9àâçéèêëîïôûùüÿ ]/g, '').replace(/ /g, '-')})\n`;
md += '\n';
for (const s of sets) {
  md += `## ${THEMES[s] ?? s}\n\n`;
  const accounts = fs.readdirSync(path.join(root, s), { withFileTypes: true }).filter((d) => d.isDirectory()).map((d) => d.name);
  const order = Object.keys(TITLES);
  accounts.sort((a, b) => order.indexOf(a) - order.indexOf(b));
  for (const a of accounts) {
    const dir = path.join(root, s, a);
    const files = fs.readdirSync(dir).filter((f) => f.endsWith('.jpg')).sort();
    let rows = [];
    try { rows = JSON.parse(fs.readFileSync(path.join(dir, '_index.json'), 'utf8')); } catch {}
    const byBase = new Map();
    for (const f of files) {
      const base = f.replace(/(_\d+)?\.jpg$/, '');
      byBase.set(base, [...(byBase.get(base) ?? []), f]);
    }
    md += `### ${TITLES[a] ?? a}  \n_${byBase.size} écrans, ${files.length} images_\n\n`;
    for (const [base, list] of byBase) {
      const num = Number(base.slice(0, 3));
      const row = rows.find((r) => r.n === num);
      const flag = row?.flag ? ' ⚠' : '';
      md += `**${base}**${flag} — \`${row?.url ?? ''}\`  \n`;
      md += list.map((f) => `<img src="${s}/${a}/${f}" width="180" alt="${base}">`).join(' ') + '\n\n';
      total += list.length;
    }
  }
}
md += `\n_Total : ${total} images._\n`;
fs.writeFileSync(path.join(root, 'INDEX.md'), md);
console.log('INDEX.md', total, 'images');
