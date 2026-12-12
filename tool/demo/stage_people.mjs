import * as L from './lib.mjs';
import { BRANDS, CREATORS } from './people.mjs';

const STAMP = Date.now();

export async function admin() {
  return L.account({ email: L.ADMIN.email, password: L.ADMIN.password, userType: 'ADMIN' });
}

export async function seedPeople(ctx) {
  const adm = await admin();
  ctx.admin = adm;

  // --- marques
  ctx.brands = {};
  for (const b of BRANDS) {
    const s = await L.account({ email: b.email, userType: 'BRAND', companyName: b.company, firstName: b.first, lastName: b.last });
    await L.put('/brands/me', { token: s.token, body: { companyName: b.company, industry: b.industry, website: b.website, description: b.description, location: b.location, defaultBudget: 2500, currency: 'EUR' } });
    const me = await L.get('/brands/me', { token: s.token });
    ctx.brands[b.key] = { ...b, token: s.token, id: me.id };
    L.log('  marque', b.company);
  }

  // --- créateurs
  ctx.creators = {};
  for (const c of CREATORS) {
    const [first, ...rest] = c.display.split(' ');
    const s = await L.account({ email: c.email, userType: 'CREATOR', firstName: first, lastName: rest.join(' ') || first, displayName: c.display, primaryRole: c.role });
    const body = {
      displayName: c.display, username: c.user, bio: c.bio, primaryRole: c.role, secondaryRoles: c.secondary ?? [],
      location: c.city, country: 'TN', budgetTier: c.tier, rateMin: c.min, rateMax: c.max, currency: 'EUR', available: true,
      experienceYears: c.years,
    };
    await L.put('/creators/me', { token: s.token, body });
    await L.put('/creators/me/enrichment', { token: s.token, body: { skills: c.skills, languages: c.langs, sectors: c.sectors, introVideoUrl: c.intro, turnaroundDays: c.turnaround } });
    let me = await L.get('/creators/me', { token: s.token });
    if (!me.portfolio?.length) {
      let pos = 0;
      for (const f of c.photos) {
        const key = await L.upload(s.token, '/creators/me/portfolio/presign', L.img(f), 'image/jpeg');
        await L.post('/creators/me/portfolio', { token: s.token, body: { storageKey: key, title: `${c.display} — ${f.replace('.jpg', '')}`, description: 'Projet récent', position: pos++ } });
      }
      me = await L.get('/creators/me', { token: s.token });
    }
    // disponibilité : indisponible une semaine dans 3 semaines
    const d = (n) => { const t = new Date(); t.setDate(t.getDate() + n); return t.toISOString().slice(0, 10) + 'T00:00:00.000'; };
    await L.tolerate(() => L.put('/creators/me/availability', { token: s.token, body: { entries: [{ startDate: d(21), endDate: d(27), kind: 'BLOCKED' }] } }), [422, 400]);
    ctx.creators[c.user] = { ...c, token: s.token, id: me.id, userId: s.user.id };
    L.log('  créateur', c.display);
  }

  // --- vérification par l'admin (les « pending » restent en attente)
  for (const c of Object.values(ctx.creators)) {
    if (c.pending) continue;
    const list = await L.get('/admin/creators', { token: adm.token, query: { size: 100 } });
    const row = list.content.find((x) => x.username === c.user);
    if (row && row.verificationStatus !== 'VERIFIED') {
      await L.post(`/admin/creators/${row.id}/verify`, { token: adm.token, body: { decision: 'VERIFIED' } });
    }
  }
  L.log('  créateurs vérifiés');
}
