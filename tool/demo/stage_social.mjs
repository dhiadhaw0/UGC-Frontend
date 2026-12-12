import * as L from './lib.mjs';
import * as F from './flows.mjs';

async function intentPaid(token, path, idem, poll) {
  const intent = await L.post(path, { token, idem, ...(path.endsWith('/gratuities') ? {} : {}) });
  return intent;
}

export async function seedSocial(ctx) {
  const S = L.step, B = ctx.brands, C = ctx.creators, adm = ctx.admin;
  const soleil = B.soleil, atlas = B.atlas, jasmin = B.jasmin, sahara = B.sahara;

  // ---------- favoris, listes, consultations (Soleil)
  for (const u of ['lina_photo', 'yasmine_model', 'meriem_mua', 'karim_style', 'studio_lumiere', 'karim_video']) {
    await S(`fav:${u}`, () => L.put(`/brands/me/favorites/${C[u].id}`, { token: soleil.token }));
  }
  const list = await S('list:ete', () => L.post('/brands/me/creator-lists', { token: soleil.token, body: { name: 'Shooting collection été' } }));
  for (const u of ['lina_photo', 'yasmine_model', 'meriem_mua', 'karim_style']) await S(`list:ete:${u}`, () => L.put(`/brands/me/creator-lists/${list.id}/creators/${C[u].id}`, { token: soleil.token }));
  const list2 = await S('list:video', () => L.post('/brands/me/creator-lists', { token: soleil.token, body: { name: 'Vidéastes à tester' } }));
  for (const u of ['karim_video', 'nour_edit', 'bilel_motion']) await S(`list:video:${u}`, () => L.put(`/brands/me/creator-lists/${list2.id}/creators/${C[u].id}`, { token: soleil.token }));
  for (const u of ['omar_audio', 'rania_prod', 'amel_design', 'farah_copy', 'walid_cm']) await S(`viewed:${u}`, () => L.post(`/brands/me/recently-viewed/${C[u].id}`, { token: soleil.token }));
  for (const u of ['ines_ugc', 'salma_ugc']) await S(`fav:jasmin:${u}`, () => L.put(`/brands/me/favorites/${C[u].id}`, { token: jasmin.token }));
  L.log('  favoris et listes');

  // ---------- réponse d'un créateur à un avis public
  const lr = await L.get(`/creators/${C.lina_photo.id}/reviews`, { token: C.lina_photo.token });
  const rv = (lr.content ?? lr)[0];
  if (rv && !rv.reply) await S('review:reply', () => L.post(`/reviews/${rv.id}/reply`, { token: C.lina_photo.token, body: { reply: 'Merci beaucoup Atlas Café ! Ce fut un plaisir, et vos cafés sont délicieux.' } }));

  // ---------- pourboire sur la production terminée (Atlas → Lina)
  const p1 = ctx.prod.portraits.bookingId;
  await S('tip:lina', async () => {
    const g = await L.post(`/bookings/${p1}/gratuities`, { token: atlas.token, idem: `tip:${p1}:lina`, body: { creatorId: C.lina_photo.id, kind: 'TIP', amount: 30, message: 'Merci pour la bonne humeur et les belles images !' } });
    await L.confirmPayment(g.paymentIntentId);
    for (let i = 0; i < 20; i++) { const x = await L.get(`/gratuities/${g.gratuityId ?? g.id}`, { token: atlas.token }); if (x.status === 'PAID') return x.status; await L.sleep(300); }
    return 'pending';
  });

  // ---------- abonnement de marque (Soleil → Pro) + Sahara en attente d'une autre formule
  await S('subscribe:soleil', async () => {
    const plan = ctx.plans.PRO;
    const s = await L.post('/brands/me/subscription', { token: soleil.token, idem: `sub:${plan.id}:soleil`, body: { planId: plan.id } });
    await L.confirmPayment(s.paymentIntentId);
    for (let i = 0; i < 20; i++) { const x = await L.get(`/subscriptions/${s.subscriptionId ?? s.id}`, { token: soleil.token }); if (x.status === 'ACTIVE') return x.status; await L.sleep(300); }
    return 'pending';
  });
  L.log('  pourboire et abonnement');

  // ---------- engagements mensuels
  await S('retainer:walid', async () => {
    const r = await L.post('/retainers', { token: atlas.token, body: { creatorId: C.walid_cm.id, title: 'Animation mensuelle des réseaux Atlas Café', description: '12 publications, 8 stories, modération et rapport mensuel.', monthlyAmount: 420, deliveryDays: 30, startDate: F.day(2) } });
    await L.post(`/retainers/${r.id}/accept`, { token: C.walid_cm.token });
    return r;
  });
  await S('retainer:farah', () => L.post('/retainers', { token: jasmin.token, body: { creatorId: C.farah_copy.id, title: 'Rédaction mensuelle — newsletter et blog', description: '2 newsletters et 2 articles par mois.', monthlyAmount: 260, deliveryDays: 30, startDate: F.day(7) } }));
  L.log('  engagements');

  // ---------- agence (Studio Lumière)
  const studio = C.studio_lumiere;
  const agency = await S('agency:create', () => L.post('/agencies', { token: studio.token, body: { name: 'Lumière Collective', description: 'Le studio et ses créatifs partenaires : photo, direction artistique et son, pour des productions clés en main.' } }));
  for (const u of ['marwen_da', 'omar_audio']) await S(`agency:invite:${u}`, () => L.post('/agencies/me/members', { token: studio.token, body: { creatorId: C[u].id } }));
  const inv = await L.get('/creators/me/agency-invitations', { token: C.marwen_da.token });
  const invite = (inv.content ?? inv)[0];
  if (invite) await S('agency:accept:marwen', () => L.post(`/agency-invitations/${invite.id}/accept`, { token: C.marwen_da.token }));
  await S('agency:shares', () => L.put('/agencies/me/shares', { token: studio.token, body: { shares: [{ creatorId: studio.id, shareBps: 7000 }, { creatorId: C.marwen_da.id, shareBps: 3000 }] } })).catch(() => null);
  L.log('  agence');

  // ---------- portefeuille : retrait demandé par Nour, un second payé par l'admin
  const nour = C.nour_edit;
  const w = await L.get('/creators/me/wallet', { token: nour.token });
  L.log('  portefeuille Nour', JSON.stringify(w).slice(0, 160));
  const wd = await S('withdraw:nour', () => L.post('/creators/me/wallet/withdrawals', { token: nour.token, idem: 'withdraw:nour:1', body: { amount: 50, currency: 'EUR' } }));
  const wlist = await L.get('/admin/withdrawals', { token: adm.token, query: { status: 'REQUESTED' } });
  const mine = (wlist.content ?? wlist).find((x) => x.id === wd.id);
  if (mine) await S('withdraw:paid', () => L.post(`/admin/withdrawals/${wd.id}/paid`, { token: adm.token, body: { reference: 'VIR-2026-0412', note: 'Virement SIBTEL du jour' } }));
  await S('withdraw:nour2', () => L.post('/creators/me/wallet/withdrawals', { token: nour.token, idem: 'withdraw:nour:2', body: { amount: 25, currency: 'EUR' } }));

  // ---------- litiges : la place de marché « montage » est tranchée par l'admin
  const montage = ctx.prod.market.montage;
  const disputes = await L.get('/admin/disputes', { token: adm.token, query: { status: 'OPEN', size: 50 } });
  const d = (disputes.content ?? disputes).find((x) => x.bookingId === montage);
  if (d) {
    await S('dispute:review', () => L.post(`/admin/disputes/${d.id}/review`, { token: adm.token }));
    await S('dispute:resolve', () => L.post(`/admin/disputes/${d.id}/resolve`, { token: adm.token, body: { decision: 'SPLIT', resolution: 'Deux vidéos sur cinq ont été livrées dans les délais : partage 40 % marque / 60 % créateur.', brandSharePercent: 40 } }));
  }
  L.log('  retraits et litiges');

  // ---------- signalement d'un message, traité par l'admin
  const conv = (await L.get('/conversations', { token: sahara.token, query: { size: 50 } }));
  L.log('  conversations Sahara', (conv.content ?? conv).length);

  // ---------- messages sur les devis
  const qk = ctx.market.quotes.karim;
  const quote = await L.get(`/quotes/${qk.id}`, { token: soleil.token });
  if (quote.conversationId) {
    const msgs = [[soleil, 'Bonjour Karim, merci pour votre offre. Pouvez-vous inclure un plan drone au lever du soleil ?'], [C.karim_video, 'Bien sûr, c’est même le plan que je préfère. Je prévois le repérage la veille.'], [soleil, 'Parfait, on valide ainsi.']];
    let i = 0;
    for (const [who, text] of msgs) await S(`quote:msg:${i++}`, () => L.post(`/conversations/${quote.conversationId}/messages`, { token: who.token, body: { messageType: 'TEXT', content: text } }));
  }
}

export async function seedModeration(ctx) {
  const S = L.step, B = ctx.brands, C = ctx.creators, adm = ctx.admin;

  // signalements : un message (rejeté par l'admin) et une photo de portfolio (en attente)
  const conv = (await L.get('/conversations', { token: C.meriem_mua.token, query: { size: 50 } }));
  const c = (conv.content ?? conv).find((x) => x.bookingId === ctx.prod.portraits.bookingId);
  if (c) {
    const msgs = await L.get(`/conversations/${c.id}/messages`, { token: C.meriem_mua.token, query: { size: 20 } });
    const theirs = (msgs.content ?? msgs).find((m) => m.senderName && m.senderName !== C.meriem_mua.display && m.messageType === 'TEXT');
    if (theirs) await S('report:msg', () => L.post('/reports', { token: C.meriem_mua.token, body: { targetType: 'MESSAGE', targetId: theirs.id, reason: 'SPAM', details: 'Je ne comprends pas pourquoi ce message m’est adressé.' } }));
  }
  const nad = await L.get('/creators/me', { token: C.nadia_ferchichi.token });
  const item = nad.portfolio?.[0];
  if (item) await S('report:portfolio', () => L.post('/reports', { token: B.sahara.token, body: { targetType: 'PORTFOLIO_ITEM', targetId: item.id, reason: 'INAPPROPRIATE', details: 'La photo ne correspond pas à un travail de photographe.' } }));
  const reports = await L.get('/admin/reports', { token: adm.token, query: { status: 'OPEN', size: 20 } });
  const first = (reports.content ?? reports).find((r) => r.targetType === 'MESSAGE');
  if (first) await S('report:dismiss', () => L.post(`/admin/reports/${first.id}/resolve`, { token: adm.token, body: { action: 'DISMISS', note: 'Message normal entre les participants du projet.' } }));

  // brief « sur mesure » qui attend une équipe composée par l'admin
  await S('brief:curated', async () => {
    const t = await F.productionType(B.jasmin.token, 'Editorial Campaign Shoot');
    const b = await L.post('/briefs', { token: B.jasmin.token, body: { productionTypeId: t.id, objective: 'Campagne éditoriale de lancement de la gamme Jasmin : 6 visuels pour le web et l’affichage.', style: 'Poétique, floral, lumière dorée', location: 'Sousse', timelineStart: F.day(35), timelineEnd: F.day(37), budgetTier: 'PREMIUM', budgetAmount: 3800, bookingMode: 'CURATED' } });
    await L.post(`/briefs/${b.id}/submit`, { token: B.jasmin.token });
    return { id: b.id };
  });
  L.log('  signalements et brief sur mesure');
}
