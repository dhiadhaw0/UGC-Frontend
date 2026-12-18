// Captures de toutes les interfaces de l'application (web, données de démonstration).
//   node capture.mjs --accounts=public,marque --theme=light --size=phone --out=<dossier>
// Prérequis : `npm install puppeteer-core`, Chrome, l'app web sur :3000 (build release
// recommandé : pas de bandeau « DEBUG »), le backend de démonstration sur :8080.
import puppeteer from 'puppeteer-core';
import crypto from 'node:crypto';
import fs from 'node:fs';
import path from 'node:path';

const args = Object.fromEntries(process.argv.slice(2).map((a) => a.replace(/^--/, '').split('=')));
const BASE = 'http://localhost:3000';
const API = process.env.API ?? 'http://localhost:8080/api/v1';
const THEME = args.theme ?? 'light';
const SIZE = args.size ?? 'phone';
const OUT = args.out ?? 'shots';
const RELOAD = args.reload === '1';
const MAXPARTS = Number(args.maxparts ?? 6);
const PW = 'Test1234!Yougc';
const CHROME = 'C:/Program Files/Google/Chrome/Application/chrome.exe';
const VIEW = SIZE === 'desktop' ? { width: 1280, height: 800, deviceScaleFactor: 1 } : { width: 390, height: 844, deviceScaleFactor: 2 };
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

const ACCOUNTS = {
  public: null,
  marque: 'marque@yougc.test',
  'marque-ugc': 'jasmin@yougc.test',
  'marque-atlas': 'atlas@yougc.test',
  createur: 'createur@yougc.test',
  'createur-video': 'createur2@yougc.test',
  'createur-ugc': 'ines.ugc@yougc.test',
  'createur-portefeuille': 'nour.edit@yougc.test',
  'createur-agence': 'studio.lumiere@yougc.test',
  'createur-attente': 'probe1@yougc.test',
  admin: 'admin@yougc.test',
};

// ───────────── API (seulement pour retrouver des identifiants) ─────────────
async function apiLogin(email) {
  const password = email.startsWith('admin') ? 'Admin1234!Yougc' : PW;
  const r = await fetch(`${API}/auth/login`, { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ email, password }) });
  return (await r.json()).accessToken;
}
function makeApi(token) {
  return async (p) => {
    try {
      const r = await fetch(API + p, { headers: { Authorization: `Bearer ${token}` } });
      if (!r.ok) return [];
      const j = await r.json();
      return Array.isArray(j) ? j : (j.content ?? j.items ?? (j.id ? [j] : []));
    } catch { return []; }
  };
}
const ids = (arr, n = 3) => arr.filter((x) => x && x.id).slice(0, n).map((x) => x.id);

// ───────────── Routes par compte ─────────────
async function routesFor(key, api) {
  const R = [];
  const add = (name, url) => R.push({ name, url });
  const many = (prefix, list, fn) => (args.single === '1' ? list.slice(0, 1) : list).forEach((id, i, l) => fn(id, `${prefix}${l.length > 1 ? '-' + (i + 1) : ''}`));

  if (key === 'public') {
    [['accueil-public', '/welcome'], ['connexion', '/login'], ['inscription-marque', '/register'], ['inscription-createur', '/register?type=creator'],
      ['mot-de-passe-oublie', '/forgot-password'], ['reinitialiser-mot-de-passe', '/reset-password?token=demo'], ['verifier-email', '/verify-email'],
      ['aide', '/help'], ['ressources', '/resources'], ['legal-cgu', '/legal/TERMS'], ['legal-confidentialite', '/legal/PRIVACY'],
      ['metier-photographe', '/metiers/PHOTOGRAPHER'], ['metier-videaste', '/metiers/VIDEOGRAPHER'], ['metier-ugc', '/metiers/UGC_CREATOR'],
      ['metier-community-manager', '/metiers/COMMUNITY_MANAGER']].forEach(([n, u]) => add(n, u));
    const pages = await fetch(`${API}/content/pages`).then((r) => r.json()).catch(() => []);
    (Array.isArray(pages) ? pages : pages.content ?? []).filter((p) => p.kind === 'ARTICLE').slice(0, 2).forEach((p, i) => add(`ressource-${i + 1}`, `/resources/${p.slug}`));
    const creators = await fetch(`${API}/creators?size=2`).then((r) => r.json()).catch(() => ({}));
    return R; // les profils publics se voient connecté
  }

  const common = [['notifications', '/notifications'], ['reglages', '/settings'], ['reglages-compte', '/settings/account'], ['reglages-notifications', '/settings/notifications'],
    ['mes-signalements', '/settings/reports'], ['support', '/support'], ['support-nouveau', '/support/new'], ['messages', '/chat']];

  if (key === 'admin') {
    const s = [['accueil', '/admin'], ['createurs', '/admin/creators'], ['paiements', '/admin/payments'], ['litiges', '/admin/disputes'], ['plus', '/admin/more'],
      ['briefs-sur-mesure', '/admin/curated'], ['catalogue', '/admin/catalog'], ['catalogue-types', '/admin/catalog/types'], ['catalogue-types-nouveau', '/admin/catalog/types/new'],
      ['catalogue-tailles', '/admin/catalog/sizes'], ['parametres', '/admin/settings'], ['factures', '/admin/invoices'], ['retraits', '/admin/withdrawals'],
      ['signalements', '/admin/reports'], ['fichiers', '/admin/files'], ['journal-audit', '/admin/audit'], ['modeles-contrat', '/admin/contract-templates'],
      ['modeles-contrat-nouveau', '/admin/contract-templates/new'], ['support', '/admin/support'], ['temoignages', '/admin/testimonials'], ['temoignages-nouveau', '/admin/testimonials/new'],
      ['contenu', '/admin/content'], ['contenu-nouveau', '/admin/content/new'], ['formules', '/admin/subscription-plans'], ['formules-nouvelle', '/admin/subscription-plans/new'],
      ['abonnements-marques', '/admin/brand-subscriptions'], ['codes-promo', '/admin/promo-codes'], ['codes-promo-nouveau', '/admin/promo-codes/new'], ['parrainages', '/admin/referrals'],
      ['utilisateurs', '/admin/users'], ['equipe-admin', '/admin/admins'], ['equipe-admin-nouveau', '/admin/admins/new'], ['reglages-compte', '/settings'], ['notifications', '/notifications']];
    s.forEach(([n, u]) => add(n, u));
    many('utilisateur', ids(await api('/admin/users?size=6'), 4), (id, n) => add(n, `/admin/users/${id}`));
    many('formule', ids(await api('/admin/subscription-plans'), 2), (id, n) => add(n, `/admin/subscription-plans/${id}`));
    many('code-promo', ids(await api('/admin/promo-codes'), 2), (id, n) => add(n, `/admin/promo-codes/${id}`));
    many('page-contenu', ids(await api('/admin/content/pages'), 2), (id, n) => add(n, `/admin/content/${id}`));
    many('temoignage', ids(await api('/admin/content/testimonials'), 2), (id, n) => add(n, `/admin/testimonials/${id}`));
    many('modele-contrat', ids(await api('/admin/contract-templates'), 2), (id, n) => add(n, `/admin/contract-templates/${id}`));
    many('type-production', ids(await api('/admin/production-types'), 2), (id, n) => add(n, `/admin/catalog/types/${id}`));
    many('taille-campagne', ids(await api('/admin/campaign-sizes'), 2), (id, n) => add(n, `/admin/catalog/sizes/${id}`));
    many('brief-sur-mesure', ids(await api('/admin/briefs'), 2), (id, n) => add(n, `/admin/curated/${id}`));
    many('ticket-support', ids(await api('/admin/support/tickets'), 2), (id, n) => add(n, `/support/tickets/${id}`));
    return R;
  }

  const isBrand = key.startsWith('marque');
  const r = isBrand ? 'brand' : 'creator';
  common.forEach(([n, u]) => add(n, u));
  const bookings = await api('/bookings?size=20');
  const sub = (b, base) => [['', ''], ['livraisons', '/deliveries'], ['projet', '/project'], ['fichiers', '/project/files'], ['contrats', '/project/contracts'], ['rendez-vous', '/project/meetings'], ['calendrier', '/project/calendar'], ['avis', '/review']]
    .map(([n, s]) => [n, `${base}/${b}${s}`]);

  if (isBrand) {
    [['accueil', '/brand'], ['reservations', '/brand/bookings'], ['catalogue', '/brand/catalog'], ['createurs', '/brand/creators'], ['profil', '/brand/profile'], ['nouveau-brief', '/brand/brief/new'],
      ['campagnes-ugc', '/brand/ugc'], ['campagne-ugc-nouvelle', '/brand/ugc/new'], ['missions', '/brand/jobs'], ['mission-nouvelle', '/brand/jobs/new'], ['services', '/brand/gigs'],
      ['devis', '/brand/quotes'], ['devis-nouveau', '/brand/quotes/new'], ['agenda', '/brand/agenda'], ['mes-createurs', '/brand/collections'], ['abonnement', '/brand/subscription'],
      ['performance', '/brand/performance'], ['offres-parrainage', '/brand/rewards'], ['engagements', '/brand/retainers'], ['engagement-nouveau', '/brand/retainers/new']].forEach(([n, u]) => add(n, u));
    many('brief', ids(await api('/briefs'), 3), (id, n) => { add(`${n}-edition`, `/brand/brief/${id}/edit`); add(`${n}-equipes`, `/brand/brief/${id}/teams`); add(`${n}-construire`, `/brand/brief/${id}/build`); });
    ids(bookings, 4).forEach((b, i) => sub(b, '/brand/bookings').forEach(([n, u]) => add(`reservation-${i + 1}${n ? '-' + n : ''}`, u)));
    ids(bookings, 2).forEach((b, i) => add(`reservation-${i + 1}-pourboire`, `/brand/bookings/${b}/tip`));
    for (const b of ids(bookings, 2)) {
      const proj = await api(`/bookings/${b}/project/milestones`); const f = await api(`/bookings/${b}/project/files`); const c = await api(`/bookings/${b}/project/contracts`);
      ids(proj, 1).forEach((id) => add(`jalon-${b.slice(0, 4)}`, `/brand/bookings/${b}/project/${id}`));
      ids(f, 1).forEach((id) => add(`fichier-${b.slice(0, 4)}`, `/brand/bookings/${b}/project/files/${id}`));
      ids(c, 1).forEach((id) => { add(`contrat-${b.slice(0, 4)}`, `/brand/bookings/${b}/project/contracts/${id}`); add(`contrat-edition-${b.slice(0, 4)}`, `/brand/bookings/${b}/project/contracts/${id}/edit`); });
      add(`contrat-nouveau-${b.slice(0, 4)}`, `/brand/bookings/${b}/project/contracts/new`);
    }
    const camps = await api('/ugc/campaigns');
    ids(camps, 2).forEach((c, i) => [['', ''], ['modifier', '/edit'], ['brief', '/brief'], ['preselection', '/shortlist'], ['statistiques', '/insights']].forEach(([n, s]) => add(`campagne-${i + 1}${n ? '-' + n : ''}`, `/brand/ugc/${c}${s}`)));
    for (const c of ids(camps, 1)) {
      const detail = await fetch(`${API}/ugc/campaigns/${c}/creators`, { headers: { Authorization: `Bearer ${await apiLogin(ACCOUNTS[key])}` } }).then((r) => r.json()).catch(() => []);
      const list = Array.isArray(detail) ? detail : detail.content ?? [];
      ids(list, 2).forEach((cc, i) => add(`campagne-contenus-${i + 1}`, `/brand/ugc/${c}/creators/${cc}`));
    }
    many('mission', ids(await api('/jobs/mine'), 2), (id, n) => { add(n, `/brand/jobs/${id}`); add(`${n}-edition`, `/brand/jobs/${id}/edit`); });
    many('service', ids(await api('/gigs?size=4'), 3), (id, n) => add(n, `/brand/gigs/${id}`));
    many('devis', ids(await api('/quotes'), 3), (id, n) => add(n, `/brand/quotes/${id}`));
    many('engagement', ids(await api('/retainers'), 2), (id, n) => add(n, `/brand/retainers/${id}`));
    many('liste-createurs', ids(await api('/brands/me/creator-lists'), 2), (id, n) => add(n, `/brand/collections/lists/${id}`));
    many('conversation', ids(await api('/conversations'), 3), (id, n) => add(n, `/chat/${id}`));
    many('ticket-support', ids(await api('/support/tickets'), 1), (id, n) => add(n, `/support/tickets/${id}`));
    const cs = await api('/creators?size=6');
    many('profil-public-createur', ids(cs, 4), (id, n) => add(n, `/creators/${id}`));
    const me = await api('/brands/me');
    ids(me, 1).forEach((id) => add('page-publique-marque', `/brands/${id}`));
  } else {
    [['accueil', '/creator'], ['missions-reservations', '/creator/bookings'], ['mon-profil', '/creator/me'], ['profil-edition', '/creator/me/edit'], ['portfolio', '/creator/me/portfolio'],
      ['disponibilites', '/creator/me/availability'], ['compte-paiement', '/creator/me/payout'], ['gains', '/creator/me/earnings'], ['performance', '/creator/me/performance'],
      ['documents', '/creator/me/invoices'], ['facturation', '/creator/me/billing'], ['competences', '/creator/me/enrichment'], ['profil-ugc', '/creator/me/ugc'], ['offres-campagne', '/creator/offers'],
      ['invitations', '/creator/invitations'], ['missions-a-pourvoir', '/creator/jobs'], ['mes-candidatures', '/creator/applications'], ['mes-services', '/creator/gigs'], ['service-nouveau', '/creator/gigs/new'],
      ['agence', '/creator/agency'], ['agence-inviter', '/creator/agency/invite'], ['agence-parts', '/creator/agency/shares'], ['agence-edition', '/creator/agency/edit'], ['agence-versements', '/creator/agency/payouts'],
      ['portefeuille', '/creator/me/wallet'], ['portefeuille-historique', '/creator/me/wallet/history'], ['engagements', '/creator/retainers'], ['devis', '/creator/quotes'], ['agenda', '/creator/agenda']].forEach(([n, u]) => add(n, u));
    ids(bookings, 4).forEach((b, i) => {
      sub(b, '/creator/bookings').forEach(([n, u]) => add(`reservation-${i + 1}${n ? '-' + n : ''}`, u));
      add(`reservation-${i + 1}-livrer`, `/creator/bookings/${b}/deliver`);
    });
    for (const b of ids(bookings, 2)) {
      const proj = await api(`/bookings/${b}/project/milestones`); const f = await api(`/bookings/${b}/project/files`); const c = await api(`/bookings/${b}/project/contracts`);
      ids(proj, 1).forEach((id) => add(`jalon-${b.slice(0, 4)}`, `/creator/bookings/${b}/project/${id}`));
      ids(f, 1).forEach((id) => add(`fichier-${b.slice(0, 4)}`, `/creator/bookings/${b}/project/files/${id}`));
      ids(c, 1).forEach((id) => add(`contrat-${b.slice(0, 4)}`, `/creator/bookings/${b}/project/contracts/${id}`));
    }
    many('offre-campagne', ids(await api('/ugc/offers'), 2), (id, n) => add(n, `/creator/offers/${id}`));
    many('mission', ids(await api('/jobs?size=4'), 3), (id, n) => add(n, `/creator/jobs/${id}`));
    many('mon-service', ids(await api('/creators/me/gigs'), 2), (id, n) => { add(n, `/creator/gigs/${id}`); add(`${n}-edition`, `/creator/gigs/${id}/edit`); });
    many('devis', ids(await api('/quotes'), 2), (id, n) => add(n, `/creator/quotes/${id}`));
    many('engagement', ids(await api('/retainers'), 2), (id, n) => add(n, `/creator/retainers/${id}`));
    many('conversation', ids(await api('/conversations'), 2), (id, n) => add(n, `/chat/${id}`));
    many('ticket-support', ids(await api('/support/tickets'), 1), (id, n) => add(n, `/support/tickets/${id}`));
    many('profil-public-createur', ids(await api('/creators?size=3'), 2), (id, n) => add(n, `/creators/${id}`));
    many('page-publique-marque', (await api('/jobs?size=3')).map((j) => j.brandId).filter((x) => typeof x === 'string'), (id, n) => add(n, `/brands/${id}`));
  }
  return R;
}

// ───────────── Navigateur ─────────────
async function enableSemantics(p) {
  await p.evaluate(() => document.querySelector('flt-semantics-placeholder')?.click());
  await sleep(400);
}
async function appReady(p) {
  await p.waitForSelector('flt-glass-pane', { timeout: 90000 });
  await sleep(2500);
}
async function login(p, email) {
  await p.goto(`${BASE}/login`, { waitUntil: 'networkidle2', timeout: 120000 });
  await appReady(p);
  if (new URL(p.url()).pathname !== '/login') return true;
  await enableSemantics(p);
  const password = email.startsWith('admin') ? 'Admin1234!Yougc' : PW;
  await p.focus('input[aria-label="Adresse e-mail"]');
  await p.keyboard.type(email, { delay: 10 });
  await p.keyboard.press('Tab'); await sleep(300);
  await p.keyboard.type(password, { delay: 10 });
  await p.keyboard.press('Enter');
  try { await p.waitForFunction(() => location.pathname !== '/login', { timeout: 20000 }); } catch {
    await p.evaluate(() => [...document.querySelectorAll('flt-semantics[role=button]')].find((e) => /Se connecter/.test(e.textContent))?.click());
    await p.waitForFunction(() => location.pathname !== '/login', { timeout: 20000 });
  }
  await sleep(2500);
  return true;
}
async function go(p, url) {
  if (RELOAD) { await p.goto(BASE + url, { waitUntil: 'networkidle2', timeout: 120000 }); await appReady(p); return; }
  await p.evaluate((u) => { history.pushState({}, '', u); dispatchEvent(new PopStateEvent('popstate', { state: {} })); }, url);
}
const md5 = (b) => crypto.createHash('md5').update(b).digest('hex');
async function settle(p) {
  let prev = null;
  for (let i = 0; i < 9; i++) {
    await sleep(i === 0 ? 1000 : 650);
    const h = md5(await p.screenshot({ type: 'jpeg', quality: 30 }));
    if (h === prev) return;
    prev = h;
  }
}
async function pageText(p) {
  return p.evaluate(() => [...document.querySelectorAll('flt-semantics')].map((e) => e.textContent).join(' ').slice(0, 4000)).catch(() => '');
}

async function main() {
  const wanted = (args.accounts ?? Object.keys(ACCOUNTS).join(',')).split(',');
  for (const key of wanted) {
    const email = ACCOUNTS[key];
    const dir = path.join(OUT, key);
    fs.mkdirSync(dir, { recursive: true });
    const token = email ? await apiLogin(email) : null;
    const api = token ? makeApi(token) : async () => [];
    const routes = await routesFor(key, api);
    console.log(`[${key}] ${routes.length} écrans`);
    let browser, p;
    const open = async () => {
      browser = await puppeteer.launch({ executablePath: CHROME, headless: true, userDataDir: path.join('profiles', `${key}-${SIZE}`), defaultViewport: VIEW, args: ['--lang=fr-FR'] });
      p = await browser.newPage();
      await p.emulateMediaFeatures([{ name: 'prefers-color-scheme', value: THEME }]);
      await p.setExtraHTTPHeaders({ 'Accept-Language': 'fr-FR,fr;q=0.9' });
      if (email) await login(p, email); else { await p.goto(`${BASE}/welcome`, { waitUntil: 'networkidle2', timeout: 120000 }); await appReady(p); }
      await enableSemantics(p);
    };
    await open();
    const rows = [];
    let n = 0;
    for (const r of routes) {
      n++;
      const base = `${String(n).padStart(3, '0')}-${r.name}`;
      let done = false;
      for (let attempt = 0; attempt < 3 && !done; attempt++) {
        try {
          await go(p, r.url);
          await settle(p);
          const text = await pageText(p);
          const final = new URL(p.url()).pathname;
          let prevHash = null;
          let part = 0;
          for (let k = 0; k < MAXPARTS; k++) {
            const buf = await p.screenshot({ type: 'jpeg', quality: 86 });
            const h = md5(buf);
            if (h === prevHash) break;
            prevHash = h;
            fs.writeFileSync(path.join(dir, `${base}${k ? '_' + (k + 1) : ''}.jpg`), buf);
            part = k + 1;
            await p.mouse.move(VIEW.width / 2, VIEW.height / 2);
            await p.mouse.wheel({ deltaY: VIEW.height * 0.8 });
            await sleep(450);
          }
          await p.mouse.wheel({ deltaY: -20000 });
          const flag = /introuvable|erreur est survenue|Page introuvable/i.test(text) ? 'erreur' : '';
          rows.push({ n, name: r.name, url: r.url, final, parts: part, flag });
          console.log(`  ${base} ${r.url} → ${final} x${part} ${flag}`);
          done = true;
        } catch (e) {
          const msg = String(e);
          console.log(`  ${base} tentative ${attempt + 1} : ${msg.slice(0, 90)}`);
          if (/detached|closed|Target|Session|crash|Protocol|Navigating/i.test(msg)) {
            await browser.close().catch(() => {});
            try { await open(); } catch (e2) { console.log('  réouverture impossible', String(e2).slice(0, 80)); }
          }
        }
      }
      if (!done) rows.push({ n, name: r.name, url: r.url, final: '', parts: 0, flag: 'echec' });
    }
    fs.writeFileSync(path.join(dir, '_index.json'), JSON.stringify(rows, null, 1));
    await browser.close();
  }
}
await main();
