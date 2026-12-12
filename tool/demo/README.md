# Données de démonstration (YouGC)

Remplit une base **locale** avec un jeu réaliste : 4 marques, 19 créateurs, missions, services, devis, productions à tous les stades
(invitations, paiement en séquestre, livraison, révision, litige, terminée), campagne UGC, tableau de projet, contrats, agence,
portefeuille, abonnement, factures, etc. Tout passe par l'API réelle : aucune écriture SQL.

## Ordre de lancement
1. `docker compose up -d` (backend) — postgres, redis, minio, mailhog.
2. Bucket MinIO (une fois) : `docker exec yougc-minio sh -c "mc alias set l http://localhost:9000 yougc-minio yougc-minio-secret && mc mb --ignore-existing l/yougc-files"`.
   Pour que les photos de portfolio **s'affichent** (URL publiques) il faut aussi : `mc anonymous set download l/yougc-files`.
3. Faux Stripe : `node tool/demo/mock_stripe.mjs` (port 12111, `STRIPE_WEBHOOK_SECRET=whsec_demo`).
4. Backend avec ces variables (voir `start_backend.sh`) : `STRIPE_API_BASE=http://localhost:12111`, `STRIPE_SECRET_KEY=sk_test_demo`,
   `STRIPE_WEBHOOK_SECRET=whsec_demo`, `S3_ENDPOINT=http://[::1]:9000` (sur cette machine MinIO n'est joignable qu'en IPv6 depuis Java),
   limites de débit relevées (`YOUGC_RATELIMIT_*`), `ADMIN_EMAIL/ADMIN_PASSWORD`.
5. `node tool/demo/seed.mjs` (≈ 3 minutes). Reprise possible : l'état des étapes faites est dans `tool/demo/.state.json`.
   `--only=people,market` pour ne rejouer que certaines étapes (`people`, `setup`, `market`, `production`, `project`, `ugc`, `social`, `moderation`).

**Repartir de zéro** : supprimer `tool/demo/.state.json` **et** vider la base (`docker compose down -v` puis `up -d`), sinon le script croira
que les étapes sont déjà faites.

## Comptes (mot de passe `Test1234!Yougc`, admin `Admin1234!Yougc`)
| Rôle | E-mail | Ce qu'on y voit |
|---|---|---|
| Admin | `admin@yougc.test` | tableau de bord, créateur en attente (Nadia), litige ouvert, signalement, brief sur mesure, retraits, factures |
| Marque | `marque@yougc.test` (Atelier Soleil) | production en cours + révision demandée, tableau de projet, contrats, devis accepté, abonnement Pro, favoris/listes |
| Marque | `atlas@yougc.test` (Atlas Café) | production terminée + avis + pourboire, invitations en attente, brief suggéré, commande de service, engagement mensuel |
| Marque | `jasmin@yougc.test` (Jasmin Beauty) | campagne UGC payée avec expédition, livraison à valider, réservation annulée, devis en attente |
| Marque | `sahara@yougc.test` (Sahara Sportswear) | reel en cours, litige ouvert, embauche terminée |
| Créateur | `createur@yougc.test` (Lina, photo) | 6 réservations de tous statuts, avis reçus, contrat signé, gains |
| Créateur | `createur2@yougc.test` (Karim, vidéo) | devis à honorer, couverture d'événement en litige |
| Créateur | `nour.edit@yougc.test` (montage, portefeuille) | solde, retrait payé, retrait en attente |
| Créateur | `ines.ugc@yougc.test`, `salma.ugc@…`, `hedi.ugc@…` | offres et contenus UGC |
| Créateur | `studio.lumiere@yougc.test` | agence « Lumière Collective » |
| Créateur | `probe1@yougc.test` (Nadia) | profil en attente de validation |

Les autres créateurs : `yasmine.model`, `meriem.mua`, `karim.style`, `omar.audio`, `rania.prod`, `marwen.da`, `aymen.ugc`, `farah.copy`,
`walid.cm`, `amel.design`, `bilel.motion` (`@yougc.test`).

## Réglages activés pour la démo
Facturation (TVA 19 %), retenue à la source 1,5 % sur base nette, retrait minimum 20 €, 3 formules d'abonnement. Montants en **EUR** (le TND
n'est pas encore pris en charge, voir `CLAUDE.md`). Le faux Stripe ne fait que ce que `StripeGateway` appelle : jamais en production.
