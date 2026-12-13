import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for AdminApi
void main() {
  final instance = YougcApi().getAdminApi();

  group(AdminApi, () {
    // Tailles de campagne S / M / L (lecture d'administration)
    //
    //Future<List<CampaignSizeView>> adminCampaignSizes() async
    test('test adminCampaignSizes', () async {
      // TODO
    });

    // Tous les types de production, actifs ou non
    //
    //Future<List<ProductionTypeView>> adminProductionTypes() async
    test('test adminProductionTypes', () async {
      // TODO
    });

    // Mon rôle d'administration et les rubriques du back-office qu'il ouvre
    //
    //Future<AdminSelfView> adminSelf() async
    test('test adminSelf', () async {
      // TODO
    });

    // Journal d'audit (append-only), filtrable par type et identifiant d'entité
    //
    //Future<PageResponseAuditLogView> auditLogs({ String entityType, String entityId, int page, int size, List<String> sort }) async
    test('test auditLogs', () async {
      // TODO
    });

    // Change le rôle d'un administrateur (SUPER seulement ; jamais le sien)
    //
    //Future<AdminUserDetail> changeAdminRole(String id, ChangeAdminRoleRequest changeAdminRoleRequest) async
    test('test changeAdminRole', () async {
      // TODO
    });

    // Crée un compte administrateur avec son rôle (SUPER seulement)
    //
    //Future<AdminUserDetail> createAdministrator(CreateAdministratorRequest createAdministratorRequest) async
    test('test createAdministrator', () async {
      // TODO
    });

    // CURATED : crée une équipe sur mesure (avec moodboard) pour un brief en mode CURATED
    //
    //Future<TeamView> createCurated(String briefId, CuratedTeamRequest curatedTeamRequest) async
    test('test createCurated', () async {
      // TODO
    });

    // Crée un type de production (modes de réservation et rôles par défaut compris)
    //
    //Future<ProductionTypeView> createProductionType(ProductionTypeRequest productionTypeRequest) async
    test('test createProductionType', () async {
      // TODO
    });

    // Indicateurs : utilisateurs, bookings, paiements, séquestre, revenus de la plateforme, litiges ouverts
    //
    //Future<DashboardView> dashboard1() async
    test('test dashboard1', () async {
      // TODO
    });

    // Litiges (filtre par statut)
    //
    //Future<PageResponseDisputeView> disputes({ List<DisputeStatus> status, int page, int size, List<String> sort }) async
    test('test disputes', () async {
      // TODO
    });

    // Signalements (filtre par statut : OPEN, ACTIONED, DISMISSED), avec un aperçu du contenu signalé
    //
    //Future<PageResponseAdminReportView> list5({ ReportStatus status, int page, int size, List<String> sort }) async
    test('test list5', () async {
      // TODO
    });

    // Fichiers et statut d'analyse antivirus (filtre par statut : PENDING, CLEAN, INFECTED, ERROR)
    //
    //Future<PageResponseFileView> list6({ FileScanStatus status, int page, int size, List<String> sort }) async
    test('test list6', () async {
      // TODO
    });

    // Liste des créateurs par statut de vérification (PENDING par défaut)
    //
    //Future<PageResponseAdminCreatorView> list7({ VerificationStatus status, int page, int size, List<String> sort }) async
    test('test list7', () async {
      // TODO
    });

    // Briefs à traiter, filtrables par statut et mode de réservation (ex. SUBMITTED + CURATED)
    //
    //Future<PageResponseAdminBriefView> list8({ BriefStatus status, BookingMode bookingMode, int page, int size, List<String> sort }) async
    test('test list8', () async {
      // TODO
    });

    // Paramètres métier avec leur valeur actuelle (l'écriture reste PUT /admin/settings/{key})
    //
    //Future<List<SettingEntry>> listSettings() async
    test('test listSettings', () async {
      // TODO
    });

    // Paiements de la plateforme (filtre par statut) avec le solde restant en séquestre
    //
    //Future<PageResponseAdminPaymentView> payments({ PaymentStatus status, int page, int size, List<String> sort }) async
    test('test payments', () async {
      // TODO
    });

    // Met à jour (ou crée) des fourchettes de tarifs par rôle et palier de budget — audité
    //
    //Future<List<RateRangeView>> rateRanges(RateRangesUpdate rateRangesUpdate) async
    test('test rateRanges', () async {
      // TODO
    });

    // Réactive un compte suspendu
    //
    //Future<AdminUserDetail> reactivateUser(String id, { ReactivateUserRequest reactivateUserRequest }) async
    test('test reactivateUser', () async {
      // TODO
    });

    // Retire un créateur après l'activation et rembourse sa part à la marque (total, sans frais) — Idempotency-Key obligatoire
    //
    //Future<RefundView> removeCreator(String id, RemoveCreatorRequest removeCreatorRequest, { String idempotencyKey }) async
    test('test removeCreator', () async {
      // TODO
    });

    // Relance l'analyse d'un fichier dont l'analyse a échoué (ERROR → PENDING)
    //
    //Future<FileView> rescan(String id) async
    test('test rescan', () async {
      // TODO
    });

    // Rejette le signalement (DISMISS) ou retire le contenu (REMOVE_CONTENT, motif obligatoire)
    //
    //Future<AdminReportView> resolve(String id, ResolveReportRequest resolveReportRequest) async
    test('test resolve', () async {
      // TODO
    });

    // Tranche le litige : BRAND (remboursement), CREATOR (libération) ou SPLIT (partage en %) — audité
    //
    //Future<DisputeView> resolve1(String id, ResolveDisputeRequest resolveDisputeRequest) async
    test('test resolve1', () async {
      // TODO
    });

    // Prend le litige en charge (OPEN → UNDER_REVIEW)
    //
    //Future<DisputeView> review1(String id) async
    test('test review1', () async {
      // TODO
    });

    // Recherche de comptes (texte libre sur e-mail, nom, société ; filtres type et état)
    //
    //Future<PageResponseAdminUserRow> searchUsers({ String q, UserType type, AccountStatus status, int page, int size, List<String> sort }) async
    test('test searchUsers', () async {
      // TODO
    });

    // Exonère un créateur de la retenue à la source (ou la rétablit)
    //
    //Future<AdminCreatorView> setWithholdingExemption(String id, WithholdingExemptionRequest withholdingExemptionRequest) async
    test('test setWithholdingExemption', () async {
      // TODO
    });

    // Modifie un paramètre métier de platform_settings (commission, délais, plafond de révisions…) — audité
    //
    //Future<SettingView> setting(String key, SettingUpdate settingUpdate) async
    test('test setting', () async {
      // TODO
    });

    // Suspend un compte (motif obligatoire) : l'accès est coupé tout de suite
    //
    //Future<AdminUserDetail> suspendUser(String id, SuspendUserRequest suspendUserRequest) async
    test('test suspendUser', () async {
      // TODO
    });

    // Modifie une taille de campagne : budget, volumes de livrables, rôles prédéfinis
    //
    //Future<CampaignSizeView> updateCampaignSize(String id, CampaignSizeRequest campaignSizeRequest) async
    test('test updateCampaignSize', () async {
      // TODO
    });

    // Modifie un type de production, ses modes de réservation, ses rôles par défaut ou l'active / désactive
    //
    //Future<ProductionTypeView> updateProductionType(String id, ProductionTypeRequest productionTypeRequest) async
    test('test updateProductionType', () async {
      // TODO
    });

    // Détail d'un compte et historique de ses changements d'état
    //
    //Future<AdminUserDetail> userDetail(String id) async
    test('test userDetail', () async {
      // TODO
    });

    // Valide (VERIFIED) ou rejette (REJECTED) un créateur
    //
    //Future<AdminCreatorView> verify(String id, VerifyCreatorRequest verifyCreatorRequest) async
    test('test verify', () async {
      // TODO
    });

    // Valide ou rejette plusieurs créateurs (50 au plus) : chacun est traité à part, le résultat est détaillé
    //
    //Future<BatchVerifyCreatorsResult> verifyCreatorsInBatch(BatchVerifyCreatorsRequest batchVerifyCreatorsRequest) async
    test('test verifyCreatorsInBatch', () async {
      // TODO
    });

  });
}
