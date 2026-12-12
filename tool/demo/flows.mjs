// Enchaînements métier réutilisés par les étapes du jeu de données.
import * as L from './lib.mjs';

export const day = (n) => { const t = new Date(); t.setDate(t.getDate() + n); return t.toISOString().slice(0, 10); };

let types;
export async function productionType(token, name) {
  types ??= await L.get('/production-types', { token });
  const t = types.find((x) => x.name === name);
  if (!t) throw new Error('type de production inconnu : ' + name);
  return t;
}

/** Brief (BUILD) → soumission → équipe → réservation. Les invitations restent à répondre. */
export async function bookBuild(S, key, brand, spec, members) {
  const brief = await S(`brief:${key}`, async () => {
    const type = await productionType(brand.token, spec.type);
    const br = await L.post('/briefs', { token: brand.token, body: {
      productionTypeId: type.id, objective: spec.objective, style: spec.style, location: spec.location,
      timelineStart: day(spec.startIn ?? 10), timelineEnd: day(spec.endIn ?? 12),
      budgetTier: spec.tier ?? 'STANDARD', budgetAmount: spec.budget, bookingMode: 'BUILD' } });
    return { id: br.id };
  });
  await S(`submit:${key}`, () => L.post(`/briefs/${brief.id}/submit`, { token: brand.token }));
  const team = await S(`team:${key}`, async () => {
    await L.post(`/briefs/${brief.id}/team`, { token: brand.token, body: { members: members.map((m) => ({ creatorId: m.id, role: m.role })) } });
    const teams = await L.get(`/briefs/${brief.id}/suggested-teams`, { token: brand.token });
    return { id: teams[teams.length - 1].id };
  });
  return S(`book:${key}`, async () => {
    await L.tolerate(() => L.post(`/briefs/${brief.id}/suggested-teams/${team.id}/select`, { token: brand.token }), ['PROPOSAL_ALREADY_SELECTED']);
    const booking = await L.post('/bookings', { token: brand.token, idem: `book:${key}`, body: { briefId: brief.id, teamId: team.id } });
    return { briefId: brief.id, bookingId: booking.id };
  });
}

export async function booking(token, id) { return L.get(`/bookings/${id}`, { token }); }

export async function accept(S, key, bookingId, creator) {
  return S(`accept:${key}:${creator.user}`, async () => {
    const b = await booking(creator.token, bookingId);
    const mine = b.members.find((m) => m.creatorId === creator.id && m.inviteStatus === 'INVITED' || m.inviteStatus === 'PENDING' && m.creatorId === creator.id);
    if (!mine) throw new Error(`pas d'invitation pour ${creator.user} sur ${bookingId}: ${JSON.stringify(b.members.map((m) => [m.displayName, m.inviteStatus]))}`);
    return L.post(`/bookings/${bookingId}/members/${mine.id}/accept`, { token: creator.token });
  });
}
export async function decline(S, key, bookingId, creator) {
  return S(`decline:${key}:${creator.user}`, async () => {
    const b = await booking(creator.token, bookingId);
    const mine = b.members.find((m) => m.creatorId === creator.id);
    return L.post(`/bookings/${bookingId}/members/${mine.id}/decline`, { token: creator.token });
  });
}

/** Paiement en séquestre par le faux Stripe : pay → webhook signé → relecture jusqu'à ESCROWED. */
export async function pay(S, key, bookingId, brand) {
  return S(`pay:${key}`, async () => {
    const intent = await L.post(`/bookings/${bookingId}/pay`, { token: brand.token, idem: `pay:${key}` });
    await L.confirmPayment(intent.paymentIntentId);
    for (let i = 0; i < 20; i++) {
      const p = await L.get(`/bookings/${bookingId}/payment`, { token: brand.token });
      if (p.status === 'ESCROWED' || p.status === 'RELEASED') return p.status;
      await L.sleep(300);
    }
    throw new Error('paiement non encaissé : ' + bookingId);
  });
}

export async function waitClean(token, bookingId, deliveryId, creatorToken) {
  for (let i = 0; i < 40; i++) {
    const ds = await L.get(`/bookings/${bookingId}/deliveries`, { token });
    const d = ds.find((x) => x.id === deliveryId) ?? ds[0];
    if (d?.files?.length && d.files.every((f) => f.scanStatus === 'CLEAN')) return d;
    await L.sleep(500);
  }
  throw new Error('fichiers non analysés');
}

/** Livraison d'un créateur : envoi des fichiers puis soumission. */
export async function deliver(S, key, bookingId, creator, files) {
  return S(`deliver:${key}:${creator.user}`, async () => {
    const out = [];
    for (const [file, fileType, ct] of files) {
      const storageKey = await L.upload(creator.token, `/bookings/${bookingId}/uploads/presign`, L.img(file), ct ?? 'image/jpeg');
      out.push({ storageKey, fileType });
    }
    return L.post(`/bookings/${bookingId}/deliveries`, { token: creator.token, body: { files: out } });
  });
}

export async function deliveriesOf(token, bookingId) { return L.get(`/bookings/${bookingId}/deliveries`, { token }); }
