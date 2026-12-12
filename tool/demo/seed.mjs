// Jeu de données de démonstration complet, créé via l'API réelle.
// Prérequis : docker compose up -d, backend lancé avec le faux Stripe (voir tool/demo/README.md).
import * as L from './lib.mjs';
import { seedPeople } from './stage_people.mjs';

const only = new Set((process.argv.find((a) => a.startsWith('--only='))?.slice(7) ?? '').split(',').filter(Boolean));
const want = (n) => only.size === 0 || only.has(n);

const ctx = {};
const stages = [
  ['people', seedPeople],
];
await import('./stage_extra.mjs').then(async (m) => { for (const s of m.stages) stages.push(s); }).catch(() => {});

for (const [name, fn] of stages) {
  if (name !== 'people' && !want(name)) continue;
  if (name === 'people' || want(name)) {
    console.log(`== ${name}`);
    const t = Date.now();
    await fn(ctx);
    console.log(`   ok (${Math.round((Date.now() - t) / 1000)} s)`);
  }
}
console.log('Terminé.');
