import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import * as L from './lib.mjs';
import * as F from './flows.mjs';

/** Un petit PDF valide (livrable « document » : audit, texte, rapport). */
function samplePdf() {
  const p = path.join(os.tmpdir(), 'yougc-demo-livrable.pdf');
  const body = '%PDF-1.4\n1 0 obj<</Type/Catalog/Pages 2 0 R>>endobj\n2 0 obj<</Type/Pages/Kids[3 0 R]/Count 1>>endobj\n3 0 obj<</Type/Page/Parent 2 0 R/MediaBox[0 0 300 200]/Contents 4 0 R/Resources<</Font<</F1 5 0 R>>>>>>endobj\n4 0 obj<</Length 55>>stream\nBT /F1 18 Tf 30 100 Td (Livrable YouGC - demo) Tj ET\nendstream endobj\n5 0 obj<</Type/Font/Subtype/Type1/BaseFont/Helvetica>>endobj\ntrailer<</Root 1 0 R>>\n%%EOF\n';
  fs.writeFileSync(p, body, 'binary');
  return p;
}

async function waitClean(token, bookingId, creatorId) {
  for (let i = 0; i < 40; i++) {
    const d = (await F.deliveriesOf(token, bookingId)).find((x) => x.creatorId === creatorId);
    if (d?.files.length && d.files.every((f) => f.scanStatus === 'CLEAN')) return d;
    await L.sleep(500);
  }
  throw new Error('analyse antivirus trop longue');
}

async function approve(S, key, bookingId, brand, creator) {
  return S(`approve:${key}:${creator.user}`, async () => {
    const d = await waitClean(brand.token, bookingId, creator.id);
    return L.post(`/deliveries/${d.id}/approve`, { token: brand.token });
  });
}
async function review(S, key, bookingId, brand, creators, rating, text) {
  for (const c of creators) {
    await S(`review:brand:${key}:${c.user}`, () => L.post(`/bookings/${bookingId}/reviews`, { token: brand.token, body: { creatorId: c.id, rating, comment: text } }));
  }
}
async function creatorReview(S, key, bookingId, creator, rating, text) {
  return S(`review:creator:${key}:${creator.user}`, () => L.post(`/bookings/${bookingId}/reviews`, { token: creator.token, body: { rating, comment: text } }));
}

async function conversationOf(token, bookingId) {
  const r = await L.get('/conversations', { token, query: { size: 100 } });
  return (r.content ?? r).find((c) => c.bookingId === bookingId);
}
async function say(S, key, bookingId, speakers) {
  // speakers : [[personne, texte], ...] — chacun écrit dans la conversation de la réservation
  const conv = await S(`conv:${key}`, async () => {
    const c = await conversationOf(speakers[0][0].token, bookingId);
    return { id: c?.id };
  });
  if (!conv.id) return;
  let i = 0;
  for (const [who, text] of speakers) {
    await S(`msg:${key}:${i++}`, () => L.post(`/conversations/${conv.id}/messages`, { token: who.token, body: { messageType: 'TEXT', content: text } }));
    await L.sleep(120);
  }
}

export async function seedProduction(ctx) {
  const S = L.step, B = ctx.brands, C = ctx.creators, M = ctx.market;
  ctx.prod = {};
  const lina = C.lina_photo, karimV = C.karim_video, meriem = C.meriem_mua, karimJ = C.karim_style, nour = C.nour_edit, omar = C.omar_audio, ines = C.ines_ugc, studio = C.studio_lumiere;
  const bookingOf = (r) => r.bookingId;

  // ---------- P1 — terminée : payée, livrée, approuvée, notée, pourboire (Atlas × Lina + Meriem)
  const p1 = ctx.prod.portraits = await F.bookBuild(S, 'portraits', B.atlas, { type: 'Portrait / Headshot', objective: 'Portraits professionnels de l’équipe Atlas Café pour le site et LinkedIn.', style: 'Naturel, lumineux, chaleureux', location: 'Tunis — La Marsa', budget: 650, startIn: 6, endIn: 7 },
    [{ id: lina.id, role: 'PHOTOGRAPHER' }, { id: meriem.id, role: 'MUA' }]);
  await F.accept(S, 'portraits', p1.bookingId, lina);
  await F.accept(S, 'portraits', p1.bookingId, meriem);
  await F.pay(S, 'portraits', p1.bookingId, B.atlas);
  await say(S, 'portraits', p1.bookingId, [[B.atlas, 'Bonjour à tous ! Le shooting est prévu à notre torréfaction de La Marsa, vers 9 h.'], [lina, 'Parfait, j’arrive à 8 h 30 pour installer la lumière.'], [meriem, 'Je serai là à 8 h 45 avec mon kit. Combien de personnes à maquiller ?'], [B.atlas, 'Six personnes, merci Meriem !']]);
  await F.deliver(S, 'portraits', p1.bookingId, lina, [['portrait.jpg', 'DRAFT'], ['team.jpg', 'FINAL'], ['fashion.jpg', 'FINAL']]);
  await F.deliver(S, 'portraits', p1.bookingId, meriem, [['crew.jpg', 'FINAL']]);
  await approve(S, 'portraits', p1.bookingId, B.atlas, lina);
  await approve(S, 'portraits', p1.bookingId, B.atlas, meriem);
  await review(S, 'portraits', p1.bookingId, B.atlas, [lina], 5, 'Lina a été formidable : ponctuelle, à l’écoute et des images qu’on utilise partout. Je recommande.');
  await review(S, 'portraits', p1.bookingId, B.atlas, [meriem], 4, 'Maquillages naturels et très appréciés de l’équipe. Un peu de retard à l’arrivée mais rien de grave.');
  await creatorReview(S, 'portraits', p1.bookingId, lina, 5, 'Client clair dans ses attentes, équipe agréable et paiement sans histoire.');
  L.log('  P1 portraits : terminée');

  // ---------- P2 — en cours, avec tableau de projet (Soleil × Lina + Karim J.)
  const p2 = ctx.prod.produits = await F.bookBuild(S, 'produits', B.soleil, { type: 'Product Photoshoot', objective: 'Photos de la collection été : 18 pièces sur fond clair puis en situation.', style: 'Lumineux, méditerranéen, tons sable', location: 'Tunis — Studio Lumière', budget: 900, tier: 'PREMIUM', startIn: 9, endIn: 10 },
    [{ id: lina.id, role: 'PHOTOGRAPHER' }, { id: karimJ.id, role: 'STYLIST' }]);
  await F.accept(S, 'produits', p2.bookingId, lina);
  await F.accept(S, 'produits', p2.bookingId, karimJ);
  await F.pay(S, 'produits', p2.bookingId, B.soleil);
  await say(S, 'produits', p2.bookingId, [[B.soleil, 'Bienvenue ! J’ai déposé le moodboard dans les fichiers du projet.'], [karimJ, 'Merci Sami, j’ai repéré une dizaine de pièces dans la collection qui iront très bien avec les décors.'], [lina, 'Super. Je propose deux ambiances : fond sable et fond blanc cassé.'], [B.soleil, 'Parfait pour moi. On valide les deux.']]);
  await F.deliver(S, 'produits', p2.bookingId, lina, [['product.jpg', 'DRAFT']]);
  await S('revision:produits', async () => {
    const d = await waitClean(B.soleil.token, p2.bookingId, lina.id);
    return L.post(`/deliveries/${d.id}/request-revision`, { token: B.soleil.token, body: { comment: 'Belle lumière ! Pouvez-vous éclaircir légèrement les fonds et recadrer plus serré sur les pièces ?' } });
  });
  L.log('  P2 produits : en cours + révision demandée');

  // ---------- P3 — livrée, en attente de validation (Jasmin × Ines, UGC vidéo)
  const p3 = ctx.prod.ugcVideo = await F.bookBuild(S, 'ugcvideo', B.jasmin, { type: 'UGC Video', objective: 'Une vidéo UGC de 30 secondes présentant la crème au jasmin dans une routine du soir.', style: 'Naturel, authentique, sans filtre', location: 'À distance', budget: 120, tier: 'BUDGET_FRIENDLY', startIn: 5, endIn: 8 },
    [{ id: ines.id, role: 'UGC_CREATOR' }]);
  await F.accept(S, 'ugcvideo', p3.bookingId, ines);
  await F.pay(S, 'ugcvideo', p3.bookingId, B.jasmin);
  await F.deliver(S, 'ugcvideo', p3.bookingId, ines, [['video.jpg', 'DRAFT'], ['portrait.jpg', 'FINAL']]);
  L.log('  P3 UGC : livrée');

  // ---------- P4 — en cours, aucune livraison (Sahara × Karim Video + Nour)
  const p4 = ctx.prod.reel = await F.bookBuild(S, 'reel', B.sahara, { type: 'Social Reel', objective: 'Reel de lancement de la collection Run 2027 (30 s) pour Instagram et TikTok.', style: 'Énergique, rythmé, lever de soleil', location: 'Sfax — corniche', budget: 500, startIn: 12, endIn: 14 },
    [{ id: karimV.id, role: 'VIDEOGRAPHER' }, { id: nour.id, role: 'EDITOR' }]);
  await F.accept(S, 'reel', p4.bookingId, karimV);
  await F.accept(S, 'reel', p4.bookingId, nour);
  await F.pay(S, 'reel', p4.bookingId, B.sahara);
  L.log('  P4 reel : payée');

  // ---------- P5 — invitations en attente (Atlas × Omar + Nour)
  const p5 = ctx.prod.podcast = await F.bookBuild(S, 'podcast', B.atlas, { type: 'Podcast Episode', objective: 'Épisode 1 du podcast « Grains d’histoires » : rencontre avec un producteur de café éthiopien.', style: 'Chaleureux, conversation, prise de son propre', location: 'Tunis — La Marsa', budget: 420, startIn: 15, endIn: 16 },
    [{ id: omar.id, role: 'AUDIO' }, { id: nour.id, role: 'EDITOR' }]);
  await F.accept(S, 'podcast', p5.bookingId, omar);
  L.log('  P5 podcast : une invitation en attente');

  // ---------- P6 — annulée (Jasmin × Studio Lumière)
  const p6 = ctx.prod.annulee = await F.bookBuild(S, 'annulee', B.jasmin, { type: 'Portrait / Headshot', objective: 'Portraits de la fondatrice pour la presse.', style: 'Élégant, sobre', location: 'Tunis', budget: 400, startIn: 28, endIn: 29 },
    [{ id: studio.id, role: 'PHOTOGRAPHER' }]);
  await F.accept(S, 'annulee', p6.bookingId, studio);
  await S('cancel:annulee', () => L.post(`/bookings/${p6.bookingId}/cancel`, { token: B.jasmin.token, body: { reason: 'Le calendrier de lancement a été décalé de deux mois.' } }));
  L.log('  P6 annulée');

  // ---------- P7 — litige ouvert (Sahara × Lina + Karim V., couverture d’événement)
  const p7 = ctx.prod.evenement = await F.bookBuild(S, 'evenement', B.sahara, { type: 'Event Coverage', objective: 'Couverture photo et vidéo de la soirée de lancement à Sfax (200 invités).', style: 'Reportage, ambiance, portraits spontanés', location: 'Sfax — Hôtel des Oliviers', budget: 800, startIn: 18, endIn: 18 },
    [{ id: lina.id, role: 'PHOTOGRAPHER' }, { id: karimV.id, role: 'VIDEOGRAPHER' }]);
  await F.accept(S, 'evenement', p7.bookingId, lina);
  await F.accept(S, 'evenement', p7.bookingId, karimV);
  await F.pay(S, 'evenement', p7.bookingId, B.sahara);
  await F.deliver(S, 'evenement', p7.bookingId, lina, [['event.jpg', 'FINAL']]);
  await S('dispute:evenement', () => L.post(`/bookings/${p7.bookingId}/disputes`, { token: B.sahara.token, body: { reason: 'Le photographe a livré 12 images au lieu des 80 prévues et la vidéo n’a pas été livrée. Nous demandons un remboursement partiel.' } }));
  L.log('  P7 événement : litige ouvert');

  // ---------- Brouillon et brief « suggéré » (Soleil)
  await S('brief:draft', async () => {
    const t = await F.productionType(B.soleil.token, 'Fashion Lookbook');
    const b = await L.post('/briefs', { token: B.soleil.token, body: { productionTypeId: t.id, objective: 'Lookbook automne-hiver : 20 looks, 2 mannequins, ambiance cosy.', style: 'Chaud, texturé, tons terre', location: 'Tunis', timelineStart: F.day(30), timelineEnd: F.day(32), budgetTier: 'PREMIUM', budgetAmount: 2200, bookingMode: 'SUGGEST' } });
    return { id: b.id };
  });
  const sug = await S('brief:suggest', async () => {
    const t = await F.productionType(B.atlas.token, 'Brand Film');
    const b = await L.post('/briefs', { token: B.atlas.token, body: { productionTypeId: t.id, objective: 'Film de marque de 90 secondes sur nos producteurs d’Éthiopie et de Colombie.', style: 'Documentaire, lumière naturelle', location: 'Tunis', timelineStart: F.day(40), timelineEnd: F.day(44), budgetTier: 'STANDARD', budgetAmount: 4500, bookingMode: 'SUGGEST' } });
    await L.post(`/briefs/${b.id}/submit`, { token: B.atlas.token });
    return { id: b.id };
  });
  ctx.prod.suggest = sug;
  L.log('  brouillon et brief suggéré');

  // ---------- Réservations de la place de marché
  const mk = ctx.prod.market = {};
  // embauche « reels » : payée, livrée, approuvée, notée
  const reels = M.hireReels?.bookingId ?? M.hireReels?.id;
  mk.reels = reels;
  await F.pay(S, 'mk-reels', reels, B.sahara);
  await F.deliver(S, 'mk-reels', reels, nour, [['video.jpg', 'FINAL'], ['crew.jpg', 'FINAL']]);
  await approve(S, 'mk-reels', reels, B.sahara, nour);
  await review(S, 'mk-reels', reels, B.sahara, [nour], 5, 'Montage rapide, sous-titres impeccables et très bonne communication.');
  // commande de service « packshot » : payée, en cours
  const pack = M.orderPackshot?.bookingId;
  await F.pay(S, 'mk-packshot', pack, B.atlas);
  // commande de service « montage » : payée, livrée, puis litige résolu par l'admin
  const mont = M.orderMontage?.bookingId;
  await F.pay(S, 'mk-montage', mont, B.jasmin);
  await F.deliver(S, 'mk-montage', mont, nour, [['video.jpg', 'DRAFT']]);
  await S('dispute:montage', () => L.post(`/bookings/${mont}/disputes`, { token: B.jasmin.token, body: { reason: 'Seulement 2 vidéos sur les 5 commandées ont été livrées avant la date convenue.' } }));
  // embauche « fiches produits » : payée, livrée (document PDF)
  const copy = M.hireCopy?.bookingId ?? M.hireCopy?.id;
  await F.pay(S, 'mk-copy', copy, B.jasmin);
  await S('deliver:mk-copy', async () => {
    const pdf = samplePdf();
    const k = await L.upload(C.farah_copy.token, `/bookings/${copy}/uploads/presign`, pdf, 'application/pdf');
    return L.post(`/bookings/${copy}/deliveries`, { token: C.farah_copy.token, body: { files: [{ storageKey: k, fileType: 'FINAL' }] } });
  });
  L.log('  place de marché : réservations payées / livrées');
  ctx.prod.market = { ...mk, packshot: pack, montage: mont, copy, lookbook: M.hireLookbook?.bookingId ?? M.hireLookbook?.id, quoteKarim: M.quoteKarim?.bookingId };
}
