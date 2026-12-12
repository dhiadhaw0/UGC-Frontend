# F-4 — Parrainage, codes promo : implémenté, À RELIRE (argent)

> **Statut** : principe validé par le propriétaire (« go with the F-4 promo and referral design »). Codes promo et parrainage de marques sont codés (backend + front, tests verts). Le **programme de fidélité à paliers n'est pas codé** (il ne figurait pas dans la décision). Le texte ci-dessous est la conception d'origine ; voir « Acquis F-4 » dans `CLAUDE.md` pour ce qui existe réellement.

Cette phase touche l'argent : elle s'arrête ici pour **votre relecture** avant la moindre ligne de code. Les montants et
les durées sont des décisions commerciales qui vous reviennent ; la conception ci-dessous les isole dans des réglages.

## Principe proposé : un seul levier, la commission, financé par la plateforme
Le backend a déjà **une seule source** du taux de commission : `CommissionService.percentFor(brandId)` (abonnements, E4),
lu **une fois à la création du paiement** et gelé sur lui (`payments.fee_percent`). On y branche trois avantages, **sans
aucun nouveau mouvement d'argent** :

| Avantage | Ce que ça donne | Qui paie |
|---|---|---|
| Code promo | commission réduite à X % pendant N jours après l'activation du code | la plateforme (manque à gagner) |
| Parrainage | idem, pour le parrain **et** le filleul, à la première réservation payée du filleul | la plateforme |
| Fidélité | paliers : au-delà de N réservations terminées, commission réduite à X % | la plateforme |

- **Pas de cumul** : le taux appliqué est le **plus bas** parmi (taux standard ou de la formule d'abonnement, promo active,
  palier de fidélité). Un taux ne dépasse jamais le taux de base.
- **Aucun crédit en espèces**, aucun portefeuille alimenté par la plateforme, aucun remboursement de récompense : le séquestre,
  le grand livre, les virements et les factures ne changent pas. Un paiement déjà créé **ne bouge jamais** (taux gelé).
- Les créateurs ne sont pas touchés (leur part brute est inchangée ; seule la commission de la plateforme baisse).

## Ce qui serait construit
- **Back** : migration (`promo_codes`, `commission_grants` = promo/parrainage/fidélité avec taux **copié**, `referrals`,
  `loyalty_tiers`), `PromoService`, `ReferralService`, `LoyaltyService`, extension de `CommissionService.percentFor`,
  endpoints marque (`POST /brands/me/promo-codes/redeem`, `GET /brands/me/rewards`, `POST /brands/me/referral/apply`) et admin
  (CRUD codes et paliers, liste des avantages accordés, audités), notifications, tests d'intégration (taux gelé sur le paiement,
  plus bas des taux, un seul usage, plafond d'utilisations, anti-auto-parrainage).
- **Front** : écran « Offres et parrainage » (marque : saisir un code, mon code de parrainage, mes avantages et le taux appliqué
  **tel que le serveur le calcule**), écrans admin dans « Plus » (codes, paliers, avantages accordés).

## Décisions qui vous reviennent
1. **Faut-il vraiment une remise sur commission ?** Alternatives plus coûteuses à construire et à auditer : crédit en
   espèces (portefeuille), bon d'achat, remise sur le montant payé par la marque (touche le séquestre).
2. **Montants** : durée et taux d'un code (ex. 5 % pendant 60 jours), récompense de parrainage (taux, durée), paliers de fidélité.
   Aucun défaut n'est imposé : tout est désactivé tant que l'admin n'a rien créé.
3. **Parrainage créateur → créateur** : exclu de cette proposition (un créateur ne paie pas de commission sur ses propres
   paiements, la récompense serait forcément en espèces).
4. **Anti-fraude** : le parrainage ne récompense qu'**à la première réservation payée du filleul** (pas à l'inscription) ;
   un compte ne peut pas utiliser son propre code ; un filleul n'a qu'un parrain ; mêmes limites de débit que le reste de l'API.
   La détection de faux comptes (même appareil, même adresse) **n'est pas couverte**.
5. **Fiscalité et mentions légales** : une remise promotionnelle, les règles d'un programme de parrainage et leurs conditions
   générales sont à valider par votre juriste/comptable.

Dites-moi : on garde ce principe (remise sur commission seulement) ? avec quels montants et quelles durées par défaut ?
