import * as L from './lib.mjs';
import * as F from './flows.mjs';

export async function seedUgc(ctx) {
  const S = L.step, B = ctx.brands, C = ctx.creators;
  const jas = B.jasmin;
  const camp = await S('ugc:camp1', () => L.post('/ugc/campaigns', { token: jas.token, body: {
    name: 'Lancement de la crème de nuit au jasmin', objective: 'UGC_CREATION', productType: 'Cosmétique — soin visage',
    productDescription: 'Crème de nuit à l’huile d’olive et au jasmin, pot de 50 ml. Texture fondante, parfum floral.',
    expectedCreators: 4, budgetTotal: 900, startDate: F.day(3), endDate: F.day(18), tone: 'Authentique, doux, sans promesse excessive',
    platforms: ['INSTAGRAM', 'TIKTOK'], targetCountries: ['TN'], formats: ['Reel 30 s', 'Story'], shipsProduct: true } }));
  L.log('  campagne créée', camp.id);
  await S('ugc:brief', () => L.put(`/ugc/campaigns/${camp.id}/brief`, { token: jas.token, body: {
    text: 'Montrez votre routine du soir avec la crème de nuit Jasmin : ouverture du pot, texture, application, ressenti le lendemain matin. Restez naturelle, parlez avec vos mots.',
    tone: 'Authentique, doux', guidelines: 'Pas de promesse médicale. Mentionner #pub. Lumière naturelle, vertical 9:16.',
    deliverables: [{ format: 'Reel', count: 1, durationSeconds: 30, platform: 'INSTAGRAM' }, { format: 'TikTok', count: 1, durationSeconds: 25, platform: 'TIKTOK' }] } }));

  const sl = await S('ugc:shortlist', () => L.get(`/ugc/campaigns/${camp.id}/shortlist`, { token: jas.token }));
  L.log('  shortlist', (sl.entries ?? []).length, 'entrées');
  const wanted = ['ines_ugc', 'salma_ugc', 'aymen_ugc', 'hedi_ugc'].map((u) => C[u].id);
  const pick = (sl.entries ?? []).map((e) => e.creatorId).filter((id) => wanted.includes(id));
  const ids = pick.length >= 3 ? pick : (sl.entries ?? []).slice(0, 4).map((e) => e.creatorId);
  await S('ugc:confirm', () => L.post(`/ugc/campaigns/${camp.id}/shortlist/confirm`, { token: jas.token, body: { creatorIds: ids } }));
  const ccs = await L.get(`/ugc/campaigns/${camp.id}/creators`, { token: jas.token, query: { size: 50 } });
  const rows = ccs.content ?? ccs;
  await S('ugc:offers', () => L.post(`/ugc/campaigns/${camp.id}/offers`, { token: jas.token, body: { campaignCreatorIds: rows.map((r) => r.id) } }));
  const byUser = {};
  for (const r of (await L.get(`/ugc/campaigns/${camp.id}/creators`, { token: jas.token, query: { size: 50 } })).content) {
    const u = Object.values(C).find((c) => c.id === r.creatorId)?.user; if (u) byUser[u] = r;
  }
  L.log('  offres envoyées à', Object.keys(byUser).join(', '));
  ctx.ugc = { campaignId: camp.id, byUser };

  // les offres partent par un envoi différé du serveur : on attend qu'elles soient ouvertes
  for (let i = 0; i < 40; i++) {
    const cur = (await L.get(`/ugc/campaigns/${camp.id}/creators`, { token: jas.token, query: { size: 50 } })).content;
    if (cur.every((r) => r.status !== 'PENDING')) break;
    if (i === 0) L.log('  attente de l’envoi des offres par le serveur…');
    await L.sleep(3000);
  }
  // réponses : trois acceptent, un refuse
  const accepters = Object.keys(byUser).slice(0, 3), decliner = Object.keys(byUser)[3];
  for (const u of accepters) await S(`ugc:accept:${u}`, () => L.post(`/ugc/offers/${byUser[u].id}/accept`, { token: C[u].token }));
  if (decliner) await S(`ugc:decline:${decliner}`, () => L.post(`/ugc/offers/${byUser[decliner].id}/decline`, { token: C[decliner].token }));

  // paiement de la campagne (séquestre)
  await S('ugc:pay', async () => {
    const intent = await L.post(`/ugc/campaigns/${camp.id}/pay`, { token: jas.token, idem: `pay:campaign:${camp.id}` });
    await L.confirmPayment(intent.paymentIntentId);
    for (let i = 0; i < 20; i++) {
      const p = await L.get(`/ugc/campaigns/${camp.id}/payment`, { token: jas.token });
      if (p.status === 'ESCROWED' || p.status === 'RELEASED') return p.status;
      await L.sleep(300);
    }
    throw new Error('paiement de campagne non encaissé');
  });
  L.log('  campagne payée');

  // expédition du produit : le créateur donne son adresse, la marque expédie
  const first = accepters[0], second = accepters[1];
  for (const [u, city] of [[first, 'Tunis, 12 rue de Marseille, 1000'], [second, 'Bizerte, 4 avenue Habib Bourguiba, 7000']]) {
    const cc = byUser[u].id;
    await S(`ugc:addr:${u}`, () => L.put(`/ugc/campaign-creators/${cc}/shipping`, { token: C[u].token, body: { address: city } }));
    await S(`ugc:ship:${u}`, () => L.put(`/ugc/campaign-creators/${cc}/shipping`, { token: jas.token, body: { carrier: 'Aramex', trackingNumber: `TN${Math.floor(100000 + Math.random() * 899999)}`, status: 'SHIPPED' } }));
  }
  await S(`ugc:received:${first}`, () => L.post(`/ugc/campaign-creators/${byUser[first].id}/shipping/received`, { token: C[first].token }));

  // contenus : le premier créateur dépose et se fait approuver ; le deuxième dépose un brouillon
  const upl = async (u, file, type) => {
    const cc = byUser[u].id;
    const key = await L.upload(C[u].token, `/ugc/campaign-creators/${cc}/uploads/presign`, L.img(file), 'image/jpeg');
    return L.post(`/ugc/campaign-creators/${cc}/deliverables`, { token: C[u].token, body: { storageKey: key, type } });
  };
  const d1 = await S('ugc:d1', () => upl(first, 'portrait.jpg', 'FINAL'));
  await S('ugc:d1:approve', async () => { await L.sleep(2500); return L.post(`/ugc/deliverables/${d1.id}/approve`, { token: jas.token }); });
  await S('ugc:insight', () => L.post(`/ugc/campaign-creators/${byUser[first].id}/insights`, { token: C[first].token, body: { postUrl: 'https://www.instagram.com/p/demo-jasmin-1/', views: 18400, likes: 1320, comments: 87, shares: 140, saves: 410 } }));
  await S(`ugc:received:${second}`, () => L.post(`/ugc/campaign-creators/${byUser[second].id}/shipping/received`, { token: C[second].token }));
  await S('ugc:d2', () => upl(second, 'fashion.jpg', 'DRAFT'));
  L.log('  contenus déposés');

  // campagne 2 (Atlas) : brouillon, à compléter par la marque
  await S('ugc:camp2', () => L.post('/ugc/campaigns', { token: B.atlas.token, body: {
    name: 'Atlas Café — saison des cafés d’Éthiopie', objective: 'AWARENESS', productType: 'Café en grains — édition limitée',
    productDescription: 'Café éthiopien Yirgacheffe, notes de jasmin et de citron, sachet de 250 g.', targetReach: 250000, budgetTotal: 1500,
    startDate: F.day(20), endDate: F.day(50), tone: 'Chaleureux, curieux', platforms: ['INSTAGRAM', 'YOUTUBE'], targetCountries: ['TN'], formats: ['Reel 30 s'], shipsProduct: true } }));
  L.log('  campagne brouillon Atlas');
}
