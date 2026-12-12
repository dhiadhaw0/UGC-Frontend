import * as L from './lib.mjs';

const day = (n) => { const t = new Date(); t.setDate(t.getDate() + n); return t.toISOString().slice(0, 10); };

export async function seedMarket(ctx) {
  const B = ctx.brands, C = ctx.creators;
  ctx.market = {};
  const S = L.step;

  // ---------- missions
  const jobs = [
    { by: 'soleil', key: 'lookbook', body: { title: 'Photographe pour le lookbook printemps', description: 'Nous cherchons un·e photographe pour une journée de shooting en studio : 24 pièces, 2 mannequins, retouche incluse. Moodboard fourni.', requiredRole: 'PHOTOGRAPHER', category: 'PHOTO_PRODUCTION', budgetMin: 400, budgetMax: 700, location: 'Tunis', remote: false, applyUntil: day(14), dueDate: day(35) } },
    { by: 'atlas', key: 'film', body: { title: 'Film de marque « Origine » (90 secondes)', description: 'Film documentaire sur la torréfaction et nos producteurs. Tournage 2 jours à Tunis, drone souhaité. Montage et étalonnage inclus.', requiredRole: 'VIDEOGRAPHER', category: 'VIDEO_PRODUCTION', budgetMin: 900, budgetMax: 1500, location: 'Tunis', remote: false, applyUntil: day(10), dueDate: day(45) } },
    { by: 'atlas', key: 'cm', body: { title: 'Community manager — 3 mois', description: 'Animation Instagram et TikTok, 4 publications par semaine, modération, reporting mensuel. Possibilité de reconduction.', requiredRole: 'COMMUNITY_MANAGER', category: 'CAMPAIGN_PRODUCTION', budgetMin: 600, budgetMax: 900, location: 'À distance', remote: true, applyUntil: day(20), dueDate: day(90) } },
    { by: 'jasmin', key: 'copy', body: { title: 'Fiches produits FR/AR (20 références)', description: 'Rédaction de 20 fiches produits bilingues, ton chaleureux, SEO de base. Brief et glossaire fournis.', requiredRole: 'COPYWRITER', category: 'CAMPAIGN_PRODUCTION', budgetMin: 250, budgetMax: 400, location: 'À distance', remote: true, applyUntil: day(7), dueDate: day(21) } },
    { by: 'sahara', key: 'reels', body: { title: 'Montage de 6 reels pour le lancement Run 2027', description: 'Rushes fournis (2 h). Formats 9:16, sous-titres FR, musique libre de droits. Livraison en 10 jours.', requiredRole: 'EDITOR', category: 'VIDEO_PRODUCTION', budgetMin: 180, budgetMax: 320, location: 'À distance', remote: true, applyUntil: day(5), dueDate: day(18) } },
    { by: 'jasmin', key: 'logo', body: { title: 'Logo animé pour la gamme Jasmin', description: 'Animation de 5 secondes du logo, versions carrée et verticale.', requiredRole: 'MOTION_DESIGNER', category: 'VIDEO_PRODUCTION', budgetMin: 150, budgetMax: 260, location: 'À distance', remote: true, applyUntil: day(12), dueDate: day(30) } },
  ];
  for (const j of jobs) {
    ctx.market[j.key] = await S('job:' + j.key, () => L.post('/jobs', { token: B[j.by].token, body: j.body }));
  }
  L.log('  missions créées');

  const apply = (who, key, price, days, message) => S(`apply:${who}:${key}`, async () => {
    try {
      return await L.post(`/jobs/${ctx.market[key].id}/applications`, { token: C[who].token, body: { price, deliveryDays: days, message } });
    } catch (e) {
      if (e.code !== 'ALREADY_APPLIED') throw e;
      const mine = await L.get('/creators/me/job-applications', { token: C[who].token, query: { size: 100 } });
      return (mine.content ?? mine).find((a) => a.jobId === ctx.market[key].id);
    }
  });
  const apps = {};
  apps.lookbookLina = await apply('lina_photo', 'lookbook', 520, 10, 'Bonjour, votre univers me parle beaucoup. Je propose une journée de shooting en studio avec retouche de 24 images. Mon portfolio mode est en ligne.');
  apps.lookbookStudio = await apply('studio_lumiere', 'lookbook', 690, 7, 'Notre studio (cyclo + loges) est disponible à la date souhaitée. Photographe et assistant inclus.');
  apps.filmKarim = await apply('karim_video', 'film', 1280, 25, 'Je peux tourner sur 2 jours avec drone et fournir un montage étalonné. Je joins ma bobine.');
  apps.cmWalid = await apply('walid_cm', 'cm', 780, 90, 'Je prends en charge calendrier éditorial, création des visuels avec votre équipe et reporting mensuel.');
  apps.copyFarah = await apply('farah_copy', 'copy', 320, 8, 'Bilingue FR/AR, j’ai déjà rédigé pour la cosmétique. Je livre 5 fiches par jour.');
  apps.reelsNour = await apply('nour_edit', 'reels', 240, 8, 'Je monte vos 6 reels avec sous-titres animés. Première version sous 4 jours.');
  apps.reelsBilel = await apply('bilel_motion', 'reels', 300, 10, 'Je peux ajouter des effets motion sur chaque reel.');
  L.log('  candidatures envoyées');

  await S('shortlist', () => L.post(`/job-applications/${apps.lookbookStudio.id}/shortlist`, { token: B.soleil.token }));
  await S('reject', () => L.post(`/job-applications/${apps.reelsBilel.id}/reject`, { token: B.sahara.token }));
  // embauches -> réservations à payer plus tard
  ctx.market.hireLookbook = await S('hire:lookbook', () => L.post(`/job-applications/${apps.lookbookLina.id}/accept`, { token: B.soleil.token, idem: `hire:${apps.lookbookLina.id}` }));
  ctx.market.hireCopy = await S('hire:copy', () => L.post(`/job-applications/${apps.copyFarah.id}/accept`, { token: B.jasmin.token, idem: `hire:${apps.copyFarah.id}` }));
  ctx.market.hireReels = await S('hire:reels', () => L.post(`/job-applications/${apps.reelsNour.id}/accept`, { token: B.sahara.token, idem: `hire:${apps.reelsNour.id}` }));
  await S('close:logo', () => L.post(`/jobs/${ctx.market.logo.id}/close`, { token: B.jasmin.token }));
  L.log('  embauches faites');

  // ---------- services au forfait
  const gigs = [
    { by: 'lina_photo', key: 'packshot', body: { title: 'Packshot e-commerce sur fond blanc', description: 'Photos produit propres et détourées, prêtes pour votre boutique en ligne. Lumière studio, retouche colorimétrique incluse.', role: 'PHOTOGRAPHER', category: 'PHOTO_PRODUCTION', packages: [
      { tier: 'BASIC', name: '10 photos', description: '10 photos sur fond blanc', price: 120, deliveryDays: 3, revisions: 1 },
      { tier: 'STANDARD', name: '25 photos', description: '25 photos, 2 angles par produit', price: 260, deliveryDays: 4, revisions: 2 },
      { tier: 'PREMIUM', name: '60 photos + mise en scène', description: '60 photos dont 10 mises en situation', price: 540, deliveryDays: 6, revisions: 3 }] } },
    { by: 'karim_video', key: 'reel', body: { title: 'Reel Instagram de 30 secondes', description: 'Scénario, tournage et montage d’un reel dynamique pour votre marque.', role: 'VIDEOGRAPHER', category: 'VIDEO_PRODUCTION', packages: [
      { tier: 'BASIC', name: 'Reel simple', description: 'Tournage 2 h, montage simple', price: 280, deliveryDays: 5, revisions: 1 },
      { tier: 'STANDARD', name: 'Reel + variantes', description: 'Reel + 2 variantes de format', price: 450, deliveryDays: 7, revisions: 2 }] } },
    { by: 'nour_edit', key: 'montage', body: { title: 'Montage de vos vidéos verticales', description: 'Je monte vos rushes : coupes, rythme, sous-titres, musique.', role: 'EDITOR', category: 'VIDEO_PRODUCTION', packages: [
      { tier: 'BASIC', name: '1 vidéo', description: 'Une vidéo jusqu’à 60 s', price: 45, deliveryDays: 2, revisions: 1 },
      { tier: 'STANDARD', name: '5 vidéos', description: 'Cinq vidéos jusqu’à 60 s', price: 190, deliveryDays: 5, revisions: 2 },
      { tier: 'PREMIUM', name: '12 vidéos', description: 'Douze vidéos + sous-titres animés', price: 410, deliveryDays: 8, revisions: 2 }] } },
    { by: 'farah_copy', key: 'textes', body: { title: 'Pack textes pour réseaux sociaux', description: 'Légendes, scripts de reels et hashtags en français et en arabe.', role: 'COPYWRITER', category: 'CAMPAIGN_PRODUCTION', packages: [
      { tier: 'BASIC', name: '10 légendes', description: '10 légendes + hashtags', price: 60, deliveryDays: 2, revisions: 1 },
      { tier: 'STANDARD', name: '30 légendes + 5 scripts', description: '30 légendes et 5 scripts de reels', price: 190, deliveryDays: 5, revisions: 2 }] } },
    { by: 'amel_design', key: 'identite', body: { title: 'Identité visuelle express', description: 'Logo, palette et déclinaisons de base pour lancer votre marque.', role: 'GRAPHIC_DESIGNER', category: 'CAMPAIGN_PRODUCTION', packages: [
      { tier: 'BASIC', name: 'Logo', description: '2 pistes, 1 retenue', price: 150, deliveryDays: 5, revisions: 2 },
      { tier: 'PREMIUM', name: 'Identité complète', description: 'Logo, palette, typographies, 6 supports', price: 480, deliveryDays: 12, revisions: 3 }] } },
    { by: 'meriem_mua', key: 'mua', body: { title: 'Maquillage pour shooting ou événement', description: 'Maquillage beauté ou éditorial, déplacement sur Tunis et banlieue nord.', role: 'MUA', category: 'PHOTO_PRODUCTION', packages: [
      { tier: 'BASIC', name: 'Demi-journée', description: 'Jusqu’à 4 h, 3 modèles', price: 110, deliveryDays: 2, revisions: 0 },
      { tier: 'STANDARD', name: 'Journée', description: 'Jusqu’à 8 h, 6 modèles', price: 200, deliveryDays: 2, revisions: 0 }] } },
  ];
  ctx.market.gigs = {};
  for (const g of gigs) {
    ctx.market.gigs[g.key] = await S('gig:' + g.key, async () => {
      const row = await L.post('/gigs', { token: C[g.by].token, body: g.body });
      if (g.key !== 'mua') await L.post(`/gigs/${row.id}/publish`, { token: C[g.by].token });
      return L.get(`/gigs/${row.id}`, { token: C[g.by].token });
    });
  }
  L.log('  services publiés');
  const pk = (g, tier) => g.packages.find((p) => p.tier === tier).id;
  const g1 = ctx.market.gigs.packshot, g2 = ctx.market.gigs.montage;
  const o1 = { gig: g1, pkg: pk(g1, 'STANDARD'), req: 'Nous avons 18 produits de maroquinerie, merci de prévoir deux angles chacun.' };
  ctx.market.orderPackshot = await S('order:packshot', () => L.post(`/gigs/${g1.id}/orders`, { token: B.atlas.token, idem: `order:${g1.id}:${o1.pkg}:${o1.req}`, body: { packageId: o1.pkg, requirements: o1.req } }));
  const o2 = { req: 'Rushes de 40 minutes, sous-titres en français, logo en fin de vidéo.' };
  ctx.market.orderMontage = await S('order:montage', () => L.post(`/gigs/${g2.id}/orders`, { token: B.jasmin.token, idem: `order:${g2.id}:${pk(g2, 'STANDARD')}:${o2.req}`, body: { packageId: pk(g2, 'STANDARD'), requirements: o2.req } }));
  L.log('  commandes de services');

  // ---------- devis
  const q = {};
  q.karim = await S('quote:karim', () => L.post('/quotes', { token: B.soleil.token, body: { creatorId: C.karim_video.id, title: 'Film de présentation de la collection été', description: 'Film de 60 secondes tourné dans notre atelier à Tunis, avec 3 modèles. Besoin d’un drone pour les plans extérieurs.', budgetHint: 1100 } }));
  q.meriem = await S('quote:meriem', () => L.post('/quotes', { token: B.jasmin.token, body: { creatorId: C.meriem_mua.id, title: 'Maquillage pour le shooting de la gamme Jasmin', description: 'Une journée de shooting, 4 modèles, looks naturels mettant en valeur nos produits.', budgetHint: 250 } }));
  q.studio = await S('quote:studio', () => L.post('/quotes', { token: B.atlas.token, body: { creatorId: C.studio_lumiere.id, title: 'Location du studio pour une journée de packshots', description: 'Journée complète, fond blanc et mise en scène, 40 produits.', budgetHint: 500 } }));
  q.rania = await S('quote:rania', () => L.post('/quotes', { token: B.sahara.token, body: { creatorId: C.rania_prod.id, title: 'Production exécutive d’un événement de lancement', description: 'Coordination de la journée de lancement de la collection Run 2027 à Sfax (200 invités).', budgetHint: 900 } }));
  await S('offer:karim', () => L.post(`/quotes/${q.karim.id}/offer`, { token: C.karim_video.token, body: { price: 1250, deliveryDays: 21, message: 'Drone et deux jours de tournage inclus. Une révision de montage comprise.', validDays: 10 } }));
  await S('offer:meriem', () => L.post(`/quotes/${q.meriem.id}/offer`, { token: C.meriem_mua.token, body: { price: 230, deliveryDays: 3, message: 'Je viens avec une assistante pour les 4 modèles.', validDays: 7 } }));
  await S('decline:rania', () => L.post(`/quotes/${q.rania.id}/decline`, { token: C.rania_prod.token }));
  ctx.market.quoteKarim = await S('accept:karim', () => L.post(`/quotes/${q.karim.id}/accept`, { token: B.soleil.token, idem: `quote:${q.karim.id}` }));
  ctx.market.quotes = q;
  L.log('  devis');
}
