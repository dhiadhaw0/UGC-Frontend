// Faux Stripe pour la démo locale : répond aux seuls appels de StripeGateway et
// signe les webhooks comme le vrai Stripe. Jamais utilisé en production.
//   node tool/demo/mock_stripe.mjs        (port 12111)
//   POST /mock/confirm/<pi_id>            -> marque le paiement réussi + envoie le webhook
import http from 'node:http';
import crypto from 'node:crypto';

const PORT = Number(process.env.MOCK_STRIPE_PORT ?? 12111);
const BACKEND = process.env.BACKEND_URL ?? 'http://localhost:8080';
const SECRET = process.env.STRIPE_WEBHOOK_SECRET ?? 'whsec_demo';

const intents = new Map();
const accounts = new Map();
const idem = new Map();
let seq = 1;
const id = (p) => `${p}_demo_${Date.now().toString(36)}${(seq++).toString(36)}`;

function form(body) {
  const o = {};
  for (const [k, v] of new URLSearchParams(body)) o[k] = v;
  return o;
}

async function webhook(type, object) {
  const payload = JSON.stringify({ id: id('evt'), type, data: { object } });
  const t = Math.floor(Date.now() / 1000);
  const sig = crypto.createHmac('sha256', SECRET).update(`${t}.${payload}`).digest('hex');
  const r = await fetch(`${BACKEND}/api/v1/webhooks/stripe`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', 'Stripe-Signature': `t=${t},v1=${sig}` },
    body: payload,
  });
  return { status: r.status, body: await r.text() };
}

const json = (res, code, o) => {
  res.writeHead(code, { 'Content-Type': 'application/json' });
  res.end(JSON.stringify(o));
};

http.createServer(async (req, res) => {
  const chunks = [];
  for await (const c of req) chunks.push(c);
  const f = form(Buffer.concat(chunks).toString('utf8'));
  const url = new URL(req.url, 'http://x');
  const p = url.pathname;
  const key = req.headers['idempotency-key'];
  const cacheKey = key ? `${req.method} ${p} ${key}` : null;
  if (cacheKey && idem.has(cacheKey)) return json(res, 200, idem.get(cacheKey));
  const reply = (o) => { if (cacheKey) idem.set(cacheKey, o); json(res, 200, o); };

  try {
    let m;
    if (req.method === 'POST' && p === '/v1/payment_intents') {
      const pi = { id: id('pi'), object: 'payment_intent', status: 'requires_payment_method', amount: Number(f.amount), currency: f.currency };
      pi.client_secret = `${pi.id}_secret_demo`;
      intents.set(pi.id, pi);
      return reply(pi);
    }
    if ((m = p.match(/^\/v1\/payment_intents\/([^/]+)$/)) && req.method === 'GET') {
      const pi = intents.get(m[1]);
      return pi ? json(res, 200, pi) : json(res, 404, { error: { message: 'No such payment_intent' } });
    }
    if ((m = p.match(/^\/v1\/payment_intents\/([^/]+)\/cancel$/))) {
      const pi = intents.get(m[1]);
      if (!pi) return json(res, 404, { error: { message: 'No such payment_intent' } });
      pi.status = 'canceled';
      return reply(pi);
    }
    if (req.method === 'POST' && p === '/v1/transfers') return reply({ id: id('tr'), amount: Number(f.amount) });
    if (req.method === 'POST' && p === '/v1/refunds') return reply({ id: id('re'), status: 'succeeded' });
    if (req.method === 'POST' && p === '/v1/accounts') {
      const a = { id: id('acct'), charges_enabled: true, payouts_enabled: true, details_submitted: true, requirements: {} };
      accounts.set(a.id, a);
      return reply(a);
    }
    if ((m = p.match(/^\/v1\/accounts\/([^/]+)$/)) && req.method === 'GET') {
      return json(res, 200, accounts.get(m[1]) ?? { id: m[1], charges_enabled: true, payouts_enabled: true, details_submitted: true, requirements: {} });
    }
    if (req.method === 'POST' && p === '/v1/account_links') {
      return reply({ url: 'http://localhost:3000/', expires_at: Math.floor(Date.now() / 1000) + 3600 });
    }
    if ((m = p.match(/^\/mock\/confirm\/([^/]+)$/))) {
      const pi = intents.get(m[1]);
      if (!pi) return json(res, 404, { error: 'unknown intent' });
      pi.status = 'succeeded';
      pi.amount_received = pi.amount;
      return json(res, 200, await webhook('payment_intent.succeeded', pi));
    }
    if (p === '/mock/health') return json(res, 200, { ok: true, intents: intents.size });
    json(res, 404, { error: { message: `mock: ${req.method} ${p} not implemented` } });
  } catch (e) {
    json(res, 500, { error: { message: String(e) } });
  }
}).listen(PORT, () => console.log(`mock stripe on :${PORT}`));
