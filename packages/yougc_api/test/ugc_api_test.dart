import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for UgcApi
void main() {
  final instance = YougcApi().getUgcApi();

  group(UgcApi, () {
    // Accepte l'offre de campagne (id = créateur de campagne)
    //
    //Future<OfferView> accept(String id) async
    test('test accept', () async {
      // TODO
    });

    // Approuve un contenu ; l'approbation du FINAL libère la part du créateur
    //
    //Future<UgcDeliverableView> approve(String id) async
    test('test approve', () async {
      // TODO
    });

    // Brief de la campagne
    //
    //Future<UgcBriefView> brief(String id) async
    test('test brief', () async {
      // TODO
    });

    // Détail d'une campagne
    //
    //Future<CampaignView> callGet(String id) async
    test('test callGet', () async {
      // TODO
    });

    // Litiges sur la part d'un créateur, du plus récent au plus ancien (marque de la campagne, créateur concerné, admin)
    //
    //Future<List<DisputeView>> campaignCreatorDisputes(String id) async
    test('test campaignCreatorDisputes', () async {
      // TODO
    });

    // Annule la campagne (avant COMPLETED) : offres retirées, dépôt remboursé moins les frais de traitement
    //
    //Future<CampaignView> cancel(String id, { CancelCampaignRequest cancelCampaignRequest }) async
    test('test cancel', () async {
      // TODO
    });

    // Confirme la shortlist (liste de créateurs, ou automatique sans liste) : la campagne passe en MATCHING
    //
    //Future<List<CampaignCreatorView>> confirm(String id, { ConfirmShortlistRequest confirmShortlistRequest }) async
    test('test confirm', () async {
      // TODO
    });

    // Crée une campagne (assistant en 7 étapes) en statut SETUP
    //
    //Future<CampaignView> create(CampaignRequest campaignRequest) async
    test('test create', () async {
      // TODO
    });

    // Créateurs de la campagne avec leur statut, prix et échéance (paginé, filtrable par statut)
    //
    //Future<PageResponseCampaignCreatorView> creators(String id, { CreatorCampaignStatus status, int page, int size, List<String> sort }) async
    test('test creators', () async {
      // TODO
    });

    // Tableau de bord : créateurs par statut, budget engagé, séquestre, reach estimé, envois, progression
    //
    //Future<CampaignDashboardView> dashboard(String id) async
    test('test dashboard', () async {
      // TODO
    });

    // Refuse l'offre : un remplaçant de Brand Fit proche est proposé dans la limite du budget restant
    //
    //Future<OfferView> decline(String id) async
    test('test decline', () async {
      // TODO
    });

    // Contenus d'un créateur de campagne (les RAW restent cachés à la marque avant le paiement du créateur)
    //
    //Future<List<UgcDeliverableView>> deliverables(String id) async
    test('test deliverables', () async {
      // TODO
    });

    // Assistant : complète nombre de créateurs, budget et reach estimé à partir d'une de ces grandeurs (sans enregistrer)
    //
    //Future<PlanView> estimate(PlanRequest planRequest) async
    test('test estimate', () async {
      // TODO
    });

    // Génère le brief de la campagne à partir de l'assistant (modifiable ensuite)
    //
    //Future<UgcBriefView> generateBrief(String id) async
    test('test generateBrief', () async {
      // TODO
    });

    // Historique des changements de statut
    //
    //Future<List<CampaignHistoryView>> history1(String id) async
    test('test history1', () async {
      // TODO
    });

    // Mes campagnes (marque) ou toutes (admin), paginées, filtrables par statut
    //
    //Future<PageResponseCampaignSummaryView> list({ CampaignStatus status, int page, int size, List<String> sort }) async
    test('test list', () async {
      // TODO
    });

    // Une de mes offres de campagne (id = créateur de campagne) ; 404 si ce n'est pas la mienne ou si elle n'est pas envoyée
    //
    //Future<OfferView> myOffer(String id) async
    test('test myOffer', () async {
      // TODO
    });

    // Mes offres de campagne (envoyées), avec le brief, le prix et l'échéance
    //
    //Future<PageResponseOfferView> myOffers({ CreatorCampaignStatus status, int page, int size, List<String> sort }) async
    test('test myOffers', () async {
      // TODO
    });

    // Mon profil UGC (réseau, audience, tarif, scores calculés par la plateforme)
    //
    //Future<UgcProfileView> myProfile() async
    test('test myProfile', () async {
      // TODO
    });

    // Met les offres en file : une tâche les envoie à 50 par minute (bulk_offers_per_minute)
    //
    //Future<OffersView> offers(String id, { OffersRequest offersRequest }) async
    test('test offers', () async {
      // TODO
    });

    // Ouvre un litige sur la part d'un créateur (marque de la campagne ou créateur concerné) : cette part est gelée
    //
    //Future<DisputeView> open(String id, OpenDisputeRequest openDisputeRequest) async
    test('test open', () async {
      // TODO
    });

    // Dépôt unique de la marque (PaymentIntent) pour les créateurs qui ont accepté — Idempotency-Key obligatoire
    //
    //Future<PayIntentView> pay(String id, { String idempotencyKey }) async
    test('test pay', () async {
      // TODO
    });

    // Dépôt de la campagne : statut, séquestre restant et une part par créateur
    //
    //Future<CampaignPaymentView> payment(String id) async
    test('test payment', () async {
      // TODO
    });

    // URL pré-signée (type et taille contrôlés) pour envoyer un contenu directement dans le stockage
    //
    //Future<PresignedUpload> presign(String id, PresignRequest presignRequest) async
    test('test presign', () async {
      // TODO
    });

    // Confirme la réception du produit : le délai de livraison court à partir de ce moment
    //
    //Future<ShippingView> received(String id) async
    test('test received', () async {
      // TODO
    });

    // Demande une révision (plafond max_revisions_per_deliverable, sinon 422 REVISION_LIMIT_REACHED)
    //
    //Future<UgcDeliverableView> requestRevision(String id, RevisionRequest revisionRequest) async
    test('test requestRevision', () async {
      // TODO
    });

    // Envoi du produit : statut, suivi ; l'adresse n'est visible que du créateur et de la marque
    //
    //Future<ShippingView> shipping(String id) async
    test('test shipping', () async {
      // TODO
    });

    // Shortlist triée par Brand Fit (créateurs vérifiés, disponibles, payables)
    //
    //Future<ShortlistView> shortlist(String id, { int limit }) async
    test('test shortlist', () async {
      // TODO
    });

    // Enregistre un contenu DRAFT, FINAL ou RAW déjà envoyé (un nouveau fichier n'est accepté qu'après une révision)
    //
    //Future<UgcDeliverableView> submit(String id, UgcDeliverableRequest ugcDeliverableRequest) async
    test('test submit', () async {
      // TODO
    });

    // Catégories et étiquettes (style, ton, format, personnalité) disponibles
    //
    //Future<TaxonomyView> taxonomy() async
    test('test taxonomy', () async {
      // TODO
    });

    // Modifie les réponses de l'assistant (statut SETUP uniquement)
    //
    //Future<CampaignView> update(String id, CampaignRequest campaignRequest) async
    test('test update', () async {
      // TODO
    });

    // Écrit ou corrige le brief (avant l'envoi des premières offres)
    //
    //Future<UgcBriefView> updateBrief(String id, BriefUpdate briefUpdate) async
    test('test updateBrief', () async {
      // TODO
    });

    // Crée ou met à jour mon profil UGC ; le tier (NANO à CELEB) est déduit des vues moyennes
    //
    //Future<UgcProfileView> updateProfile(UgcProfileUpdate ugcProfileUpdate) async
    test('test updateProfile', () async {
      // TODO
    });

    // Créateur : renseigne son adresse (chiffrée). Marque : renseigne transporteur et suivi (envoi), ou signale DELIVERED / LOST
    //
    //Future<ShippingView> updateShipping(String id, ShippingUpdate shippingUpdate) async
    test('test updateShipping', () async {
      // TODO
    });

  });
}
