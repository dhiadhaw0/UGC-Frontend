// Petit client pour le jeu de données de démonstration. Tout passe par l'API réelle du backend.
import fs from 'node:fs';
import path from 'node:path';
import crypto from 'node:crypto';

export const BASE = process.env.API_BASE ?? 'http://localhost:8080/api/v1';
export const MAIL = process.env.MAILHOG ?? 'http://localhost:8025';
export const MOCK = process.env.MOCK_STRIPE ?? 'http://localhost:12111';
export const PASSWORD = 'Test1234!Yougc';
export const ADMIN = { email: 'admin@yougc.test', password: 'Admin1234!Yougc' };
export const IMAGES = path.resolve(import.meta.dirname, '../../assets/images');

export const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
export const log = (...a) => console.log(...a);

export class ApiError extends Error {
  constructor(status, body, where) {
    super(`${where} -> ${status} ${body?.code ?? ''} ${body?.detail ?? JSON.stringify(body)}`);
    this.status = status; this.body = body; this.code = body?.code;
  }
}

export async function call(method, p, { token, body, idem, query, raw } = {}) {
  const url = new URL(BASE + p);
  for (const [k, v] of Object.entries(query ?? {})) if (v !== undefined && v !== null) url.searchParams.set(k, v);
  const headers = {};
  if (token) headers.Authorization = `Bearer ${token}`;
  if (body !== undefined) headers['Content-Type'] = 'application/json';
  if (idem) headers['Idempotency-Key'] = idem === true ? crypto.randomUUID() : idem;
  for (let attempt = 0; attempt < 6; attempt++) {
    const r = await fetch(url, { method, headers, body: body === undefined ? undefined : JSON.stringify(body) });
    if (r.status === 429) { await sleep(1500 * (attempt + 1)); continue; }
    if (raw) return r;
    const text = await r.text();
    let j; try { j = text ? JSON.parse(text) : null; } catch { j = text; }
    if (!r.ok) throw new ApiError(r.status, j, `${method} ${p}`);
    return j;
  }
  throw new Error(`rate limited: ${method} ${p}`);
}
export const get = (p, o) => call('GET', p, o);
export const post = (p, o) => call('POST', p, o);
export const put = (p, o) => call('PUT', p, o);

/** Essaie `fn` et renvoie `fallback` si le serveur refuse avec l'un des `codes` (déjà fait, déjà existant…). */
export async function tolerate(fn, codes = [], fallback = null) {
  try { return await fn(); } catch (e) {
    if (e instanceof ApiError && (codes.includes(e.code) || (codes.includes(e.status)))) return fallback;
    throw e;
  }
}

export async function verifyMail(email) {
  for (let i = 0; i < 20; i++) {
    const r = await fetch(`${MAIL}/api/v2/search?kind=to&query=${encodeURIComponent(email)}`);
    const j = await r.json();
    for (const m of j.items ?? []) {
      const mm = (m.Content.Body.match(/verify-email\?token=([A-Za-z0-9_-]+)/));
      if (mm) { await post('/auth/verify-email', { body: { token: mm[1] } }); return true; }
    }
    await sleep(300);
  }
  throw new Error('mail de vérification introuvable pour ' + email);
}

const sessions = new Map();
/** Crée le compte s'il n'existe pas (inscription + confirmation par e-mail), puis ouvre une session. */
export async function account(reg) {
  if (sessions.has(reg.email)) return sessions.get(reg.email);
  const password = reg.password ?? PASSWORD;
  let tok;
  try {
    tok = await post('/auth/login', { body: { email: reg.email, password } });
  } catch (e) {
    if (!(e instanceof ApiError) || ![401, 403, 400].includes(e.status)) throw e;
    await tolerate(() => post('/auth/register', { body: { ...reg, password, locale: reg.locale ?? 'fr' } }), ['EMAIL_ALREADY_REGISTERED', 'EMAIL_TAKEN', 409]);
    await tolerate(() => verifyMail(reg.email), []);
    tok = await post('/auth/login', { body: { email: reg.email, password } });
  }
  const s = { email: reg.email, token: tok.accessToken, refresh: tok.refreshToken, user: tok.user };
  sessions.set(reg.email, s);
  return s;
}

/** Envoi direct d'un fichier : presign -> PUT (en-têtes exacts) -> renvoie la clé de stockage. */
export async function upload(token, presignPath, file, contentType) {
  const bytes = fs.readFileSync(file);
  const p = await post(presignPath, { token, body: { contentType, sizeBytes: bytes.length } });
  const r = await fetch(p.uploadUrl, { method: p.method ?? 'PUT', headers: p.headers ?? { 'Content-Type': contentType }, body: bytes });
  if (!r.ok) throw new Error(`PUT stockage ${r.status}: ${await r.text()}`);
  return p.storageKey;
}
export const img = (name) => path.join(IMAGES, name);

export async function confirmPayment(paymentIntentId) {
  const r = await fetch(`${MOCK}/mock/confirm/${paymentIntentId}`, { method: 'POST' });
  if (!r.ok) throw new Error('mock confirm ' + r.status);
  return r.json();
}

// État des étapes déjà faites : une exécution interrompue reprend où elle s'est arrêtée.
// Pour repartir de zéro : supprimer tool/demo/.state.json ET réinitialiser la base (voir README).
const STATE_FILE = path.resolve(import.meta.dirname, '.state.json');
const state = fs.existsSync(STATE_FILE) ? JSON.parse(fs.readFileSync(STATE_FILE, 'utf8')) : {};
export async function step(name, fn) {
  if (name in state) return state[name];
  const v = await fn();
  state[name] = v ?? null;
  fs.writeFileSync(STATE_FILE, JSON.stringify(state, null, 1), 'utf8');
  return state[name];
}
