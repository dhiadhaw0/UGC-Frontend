import * as L from './lib.mjs';
import * as F from './flows.mjs';

const at = (n, h = 10) => { const t = new Date(); t.setDate(t.getDate() + n); t.setHours(h, 0, 0, 0); return t.toISOString(); };

export async function seedProject(ctx) {
  const S = L.step, B = ctx.brands, C = ctx.creators;
  const id = ctx.prod.produits.bookingId, brand = B.soleil, lina = C.lina_photo, karimJ = C.karim_style;
  const P = (p) => `/bookings/${id}/project${p}`;

  // jalons
  const ms = {};
  const mk = async (key, body) => { ms[key] = await S(`ms:${key}`, () => L.post(P('/milestones'), { token: brand.token, body })); };
  await mk('moodboard', { title: 'Moodboard et liste des pièces', description: 'Validation des ambiances, des pièces à photographier et des accessoires.', dueDate: F.day(4) });
  await mk('shooting', { title: 'Journée de shooting', description: 'Tournage en studio : fonds sable et blanc cassé, puis mises en situation.', dueDate: F.day(9) });
  await mk('retouche', { title: 'Retouches et livraison finale', description: 'Retouche des 18 images retenues, export web et print.', dueDate: F.day(14) });
  await mk('social', { title: 'Déclinaisons réseaux sociaux', description: 'Recadrages 4:5 et 9:16 pour Instagram.', dueDate: F.day(17) });

  // jalon 1 : soumis par le créateur puis approuvé
  await S('ms:moodboard:start', () => L.post(P(`/milestones/${ms.moodboard.id}/start`), { token: karimJ.token }));
  await S('ms:moodboard:submit', () => L.post(P(`/milestones/${ms.moodboard.id}/submit`), { token: karimJ.token, body: { message: 'Voici la sélection de 22 pièces et les accessoires associés. Dites-moi si vous voulez en retirer.' } }));
  await S('ms:moodboard:approve', () => L.post(P(`/milestones/${ms.moodboard.id}/approve`), { token: brand.token, body: { message: 'Parfait, on garde 18 pièces.' } }));
  await S('ms:moodboard:comment', () => L.post(P(`/milestones/${ms.moodboard.id}/comments`), { token: lina.token, body: { message: 'Merci, je prépare mes réglages pour ces teintes.' } }));
  // jalon 2 : en cours, soumis, changements demandés
  await S('ms:shooting:start', () => L.post(P(`/milestones/${ms.shooting.id}/start`), { token: lina.token }));
  await S('ms:shooting:submit', () => L.post(P(`/milestones/${ms.shooting.id}/submit`), { token: lina.token, body: { message: 'Premières planches contact déposées dans les fichiers du projet.' } }));
  await S('ms:shooting:changes', () => L.post(P(`/milestones/${ms.shooting.id}/request-changes`), { token: brand.token, body: { message: 'Pouvez-vous ajouter 3 plans larges sur le fond sable ? Le reste est très bien.' } }));
  // jalon 3 : commence
  await S('ms:retouche:start', () => L.post(P(`/milestones/${ms.retouche.id}/start`), { token: lina.token }));

  // tâches
  const tasks = [
    ['Réserver le studio', 'Confirmer le créneau avec Studio Lumière', ms.moodboard, null, 2, 'DONE'],
    ['Apporter les accessoires', 'Sacs, chapeaux de paille et bijoux', ms.shooting, karimJ, 8, 'DOING'],
    ['Préparer les presets de retouche', 'Presets sable et blanc cassé', ms.retouche, lina, 10, 'TODO'],
    ['Exporter les fichiers web', 'JPEG 2400 px, sRGB', ms.retouche, lina, 14, 'TODO'],
    ['Valider les légendes Instagram', 'Textes FR de la série', ms.social, null, 16, 'TODO'],
  ];
  let ti = 0;
  for (const [title, description, m, who, due, status] of tasks) {
    const t = await S(`task:${ti++}`, () => L.post(P('/tasks'), { token: brand.token, body: { title, description, milestoneId: m.id, assigneeCreatorId: who?.id, dueDate: F.day(due) } }));
    if (status !== 'TODO') await S(`task:${ti}:status`, () => L.post(P(`/tasks/${t.id}/status`), { token: brand.token, body: { status } }));
  }
  L.log('  jalons et tâches');

  // rendez-vous
  await S('meet:1', () => L.post(P('/meetings'), { token: brand.token, body: { title: 'Point de cadrage avant shooting', description: 'Dernières précisions sur les looks et le déroulé.', startsAt: at(3, 11), durationMinutes: 30, creatorIds: [lina.id, karimJ.id] } }));
  const m2 = await S('meet:2', () => L.post(P('/meetings'), { token: lina.token, body: { title: 'Repérage au studio', description: 'Visite du plateau et test lumière.', startsAt: at(7, 15), durationMinutes: 60, creatorIds: [karimJ.id] } }));
  await S('meet:2:respond', () => L.post(P(`/meetings/${m2.id}/respond`), { token: karimJ.token, body: { accept: true } }));
  L.log('  rendez-vous');

  // fichiers partagés (versions + commentaires)
  const addFile = async (key, creator, name, imageFile, note) => S(`file:${key}`, async () => {
    const sk = await L.upload(creator.token, P('/files/presign'), L.img(imageFile), 'image/jpeg');
    return L.post(P('/files'), { token: creator.token, body: { name, storageKey: sk, note } });
  });
  const f1 = await addFile('moodboard', brand, 'Moodboard collection été.jpg', 'fashion.jpg', 'Ambiances validées en interne.');
  const f2 = await addFile('planche', lina, 'Planche contact — fond sable.jpg', 'product.jpg', 'Première série, non retouchée.');
  await S('file:planche:v2', async () => {
    const sk = await L.upload(lina.token, P('/files/presign'), L.img('portrait.jpg'), 'image/jpeg');
    return L.post(P(`/files/${f2.id}/versions`), { token: lina.token, body: { storageKey: sk, note: 'Version avec fonds éclaircis.' } });
  });
  const files = await L.get(P('/files'), { token: brand.token });
  const planche = (files.content ?? files).find((x) => x.name.startsWith('Planche'));
  const fid = planche?.id ?? f2.id;
  const detail = await L.get(P(`/files/${fid}`), { token: brand.token }).catch(() => null);
  const versions = detail?.versions ?? planche?.versions ?? [];
  const v = versions[versions.length - 1] ?? versions[0];
  if (v) {
    const c1 = await S('fcomment:1', () => L.post(P(`/files/${fid}/versions/${v.id}/comments`), { token: brand.token, body: { message: 'Le coin supérieur droit est un peu sombre.', pinX: 820, pinY: 140 } }));
    await S('fcomment:2', () => L.post(P(`/files/${fid}/versions/${v.id}/comments`), { token: lina.token, body: { message: 'Noté, je corrige à la retouche.', pinX: 820, pinY: 160 } }));
    await S('fcomment:resolve', () => L.post(P(`/files/${fid}/versions/${v.id}/comments/${c1.id}/resolve`), { token: lina.token }));
  }
  L.log('  fichiers partagés');

  // contrat de cession : un proposé, un signé
  const tpl = (await L.get('/contract-templates', { token: brand.token })).find((t) => t.code === 'USAGE_RIGHTS' && t.language === 'fr');
  const contract = async (key, creator, terms, sign) => {
    const c = await S(`contract:${key}`, () => L.post(P('/contracts'), { token: brand.token, body: { creatorId: creator.id, templateId: tpl.id, terms } }));
    await S(`contract:${key}:propose`, () => L.post(P(`/contracts/${c.id}/propose`), { token: brand.token, body: { signedName: 'Sami Ben Ali', accepted: true } }));
    if (sign) await S(`contract:${key}:sign`, () => L.post(P(`/contracts/${c.id}/sign`), { token: creator.token, body: { signedName: creator.display, accepted: true } }));
    return c;
  };
  await contract('lina', lina, { usageScopes: ['SOCIAL', 'WEBSITE', 'PRINT'], territoryCodes: ['TN', 'FR'], perpetual: false, usageMonths: 24, exclusivityMonths: 3, exclusivityNote: 'Pas d’autre marque de prêt-à-porter pendant 3 mois.' }, true);
  await contract('karimj', karimJ, { usageScopes: ['SOCIAL', 'IN_STORE'], territoryCodes: [], perpetual: true, exclusivityMonths: 0 }, false);
  L.log('  contrats');
}
