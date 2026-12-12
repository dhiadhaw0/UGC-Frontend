import * as L from './lib.mjs';

const SETTINGS = {
  invoice_vat_percent: '19',
  invoice_issuer_name: 'YouGC SARL',
  invoice_issuer_tax_id: '1234567/A/M/000',
  invoice_issuer_address: '12 rue de la Liberté, 1002 Tunis, Tunisie',
  invoicing_enabled: 'true',
  withholding_percent: '1.5',
  withholding_base: 'NET',
  withholding_enabled: 'true',
  wallet_min_withdrawal: '20',
};

const PLANS = [
  { code: 'essentiel', name: 'Essentiel', description: 'Pour tester la plateforme avec une commission réduite.', monthlyPrice: 29, commissionPercent: 12, sortOrder: 1 },
  { code: 'pro', name: 'Pro', description: 'Pour les marques qui produisent chaque mois : commission réduite et priorité de matching.', monthlyPrice: 79, commissionPercent: 9, sortOrder: 2 },
  { code: 'studio', name: 'Studio', description: 'Grands volumes : la commission la plus basse de la plateforme.', monthlyPrice: 199, commissionPercent: 6, sortOrder: 3 },
];

const CERTS = {
  lina_photo: [{ name: 'Photographie professionnelle', issuer: 'ISAMM Tunis', year: 2018 }, { name: 'Lightroom & Capture One avancé', issuer: 'Adobe Learn', year: 2021 }],
  karim_video: [{ name: 'Pilote de drone — catégorie ouverte', issuer: 'OACA Tunisie', year: 2020 }, { name: 'DaVinci Resolve Certified', issuer: 'Blackmagic Design', year: 2022 }],
  meriem_mua: [{ name: 'Maquillage professionnel', issuer: 'Académie Beauté Tunis', year: 2019 }],
  rania_prod: [{ name: 'Gestion de production audiovisuelle', issuer: 'IPSI La Manouba', year: 2015 }],
  farah_copy: [{ name: 'Rédaction web & SEO', issuer: 'Google Digital Garage', year: 2020 }],
};
const CASES = {
  lina_photo: [{ title: 'Lookbook automne — Atelier Soleil', clientName: 'Atelier Soleil', challenge: 'Présenter 24 pièces en une journée avec peu de budget.', solution: 'Plan de shooting par silhouette et lumière naturelle de la terrasse.', result: '+38 % de clics sur la campagne Instagram.' }],
  karim_video: [{ title: 'Aftermovie du Marathon de Hammamet', clientName: 'Sahara Sportswear', challenge: 'Raconter 3 000 coureurs en 90 secondes.', solution: 'Drone, ralentis et montage rythmé sur un morceau local.', result: '210 000 vues en une semaine.' }],
  farah_copy: [{ title: 'Refonte du ton de voix — Atlas Café', clientName: 'Atlas Café', challenge: 'Une marque sympathique mais incohérente selon les canaux.', solution: 'Charte éditoriale bilingue FR/AR et 40 modèles de posts.', result: 'Temps de production des posts divisé par 2.' }],
  amel_design: [{ title: 'Packaging — gamme Jasmin', clientName: 'Jasmin Beauty', challenge: 'Se démarquer en rayon avec un budget d’impression serré.', solution: 'Motifs de zelliges en deux encres.', result: 'Gamme référencée dans 14 pharmacies.' }],
};
// créateurs payés sur le portefeuille plutôt que par virement automatique
const WALLET = ['nour_edit', 'hedi_ugc'];

export async function seedSetup(ctx) {
  const adm = ctx.admin;
  for (const [k, v] of Object.entries(SETTINGS)) {
    await L.tolerate(() => L.put(`/admin/settings/${k}`, { token: adm.token, body: { value: v } }), []);
  }
  L.log('  réglages admin');

  const existing = await L.get('/admin/subscription-plans', { token: adm.token });
  ctx.plans = {};
  for (const p of PLANS) {
    let row = existing.find?.((x) => x.code === p.code) ?? (existing.content ?? []).find((x) => x.code === p.code);
    if (!row) row = await L.post('/admin/subscription-plans', { token: adm.token, body: { ...p, currency: 'EUR' } });
    ctx.plans[p.code.toUpperCase()] = row;
  }
  L.log('  formules d’abonnement');

  const tax = await L.get('/ugc/taxonomy', { token: ctx.brands.soleil.token });
  ctx.taxonomy = tax;
  for (const c of Object.values(ctx.creators)) {
    if (c.pending) continue;
    const t = c.token;
    const me = await L.get('/creators/me', { token: t });
    // identité de facturation
    await L.put('/me/billing-profile', { token: t, body: { legalName: c.display, taxId: `${1000000 + Math.floor(Math.random() * 8999999)}/A`, address: `${c.city}, Tunisie`, country: 'TN' } });
    // références
    for (const x of CERTS[c.user] ?? []) await L.step(`cert:${c.user}:${x.name}`, () => L.post('/creators/me/certifications', { token: t, body: x }));
    for (const x of CASES[c.user] ?? []) await L.step(`case:${c.user}:${x.title}`, () => L.post('/creators/me/case-studies', { token: t, body: x }));
    // compte de versement
    await L.post('/creators/me/payout-account', { token: t });
    await L.get('/creators/me/payout-account', { token: t }); // relit l'état chez la passerelle
    if (WALLET.includes(c.user)) {
      await L.tolerate(() => L.put('/creators/me/wallet/bank-account', { token: t, body: { holderName: c.display, bankName: 'Banque de Tunisie', accountNumber: '08006000123456789012' } }), []);
      await L.tolerate(() => L.put('/creators/me/wallet/payout-mode', { token: t, body: { mode: 'WALLET' } }), []);
    }
    // profil UGC
    if (c.ugc) {
      const cat = (n) => tax.categories.find((x) => x.name === n)?.id;
      const tags = tax.tags.slice(0, 3).map((x) => x.id);
      await L.put('/creators/me/ugc-profile', { token: t, body: { handle: c.ugc.handle, platform: c.ugc.platform, avgViews: c.ugc.views, engagementRate: Math.round(c.ugc.eng * 100) / 10000, postingFrequency: 4, pricePerVideo: c.ugc.price, acceptsGifted: true, acceptsPaid: true, categoryIds: c.ugc.cats.map(cat).filter(Boolean), tagIds: tags } });
    }
    L.log('  profil complété', c.display);
  }
}
