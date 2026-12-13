import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc_api/yougc_api.dart';

/// Back-office (`/admin/…`) et remboursements.
///
/// Le serveur est seul juge : l'app n'y calcule ni commission, ni remboursement,
/// ni répartition de litige. Elle envoie ce que l'administrateur a saisi.
class AdminRepository {
  new(this._admin, this._payments);

  final AdminApi _admin;
  final PaymentApi _payments;

  static const _invalid = ApiFailure(
    kind: FailureKind.unknown,
    code: 'INVALID_RESPONSE',
  );

  Future<T> _data<T>(Future<Response<T>> call) async =>
      (await call).data ?? (throw _invalid);

  // ----------------------------------------------------- tableau de bord

  Future<DashboardView> dashboard() =>
      guardApi(() => _data(_admin.dashboard1()));

  // ---------------------------------------------------------- créateurs

  Future<PageChunk<AdminCreatorView>> creators({
    required VerificationStatus status,
    int page = 0,
  }) => guardApi(() async {
    final b = await _data(_admin.list7(status: status, page: page));
    return PageChunk(
      items: b.content ?? const [],
      page: b.page ?? page,
      totalPages: b.totalPages ?? 0,
      totalElements: b.totalElements ?? 0,
    );
  });

  /// `POST …/verify` : `VERIFIED` ou `REJECTED` (avec motif).
  Future<AdminCreatorView> verifyCreator(
    String id, {
    required VerificationStatus decision,
    String? reason,
  }) => guardApi(
    () => _data(
      _admin.verify(
        id: id,
        verifyCreatorRequest: VerifyCreatorRequest(
          decision: decision,
          reason: reason,
        ),
      ),
    ),
  );

  /// `PUT …/withholding-exemption` : exonère (ou rétablit la retenue à la source).
  Future<AdminCreatorView> setWithholdingExemption(
    String id, {
    required bool exempt,
  }) => guardApi(
    () => _data(
      _admin.setWithholdingExemption(
        id: id,
        withholdingExemptionRequest: WithholdingExemptionRequest(
          exempt: exempt,
        ),
      ),
    ),
  );

  // ---------------------------------------------------------- paiements

  Future<PageChunk<AdminPaymentView>> payments({
    PaymentStatus? status,
    int page = 0,
  }) => guardApi(() async {
    final b = await _data(_admin.payments(status: status, page: page));
    return PageChunk(
      items: b.content ?? const [],
      page: b.page ?? page,
      totalPages: b.totalPages ?? 0,
      totalElements: b.totalElements ?? 0,
    );
  });

  /// `POST /bookings/{id}/refund` : sans [amount], remboursement total de ce
  /// qui reste en séquestre. [idempotencyKey] est **obligatoire**.
  Future<RefundView> refundBooking(
    String bookingId, {
    required String idempotencyKey,
    num? amount,
    String? reason,
  }) => guardApi(
    () => _data(
      _payments.refund(
        bookingId: bookingId,
        idempotencyKey: idempotencyKey,
        refundRequest: RefundRequest(amount: amount, reason: reason),
      ),
    ),
  );

  /// `POST /admin/ugc/campaign-creators/{id}/refund` : retire un créateur
  /// après l'activation et rembourse sa part à la marque (sans frais).
  Future<RefundView> removeUgcCreator(
    String campaignCreatorId, {
    required String idempotencyKey,
    required String reason,
  }) => guardApi(
    () => _data(
      _admin.removeCreator(
        id: campaignCreatorId,
        idempotencyKey: idempotencyKey,
        removeCreatorRequest: RemoveCreatorRequest(reason: reason),
      ),
    ),
  );

  // ------------------------------------------------------------- litiges

  Future<PageChunk<DisputeView>> disputes({
    List<DisputeStatus>? status,
    int page = 0,
  }) => guardApi(() async {
    final b = await _data(_admin.disputes(status: status, page: page));
    return PageChunk(
      items: b.content ?? const [],
      page: b.page ?? page,
      totalPages: b.totalPages ?? 0,
      totalElements: b.totalElements ?? 0,
    );
  });

  /// `OPEN → UNDER_REVIEW`.
  Future<DisputeView> reviewDispute(String id) =>
      guardApi(() => _data(_admin.review1(id: id)));

  /// Tranche : `BRAND` (remboursement), `CREATOR` (libération) ou `SPLIT`
  /// (part de la marque en %, de 0,01 à 99,99). Le serveur applique l'argent.
  Future<DisputeView> resolveDispute(
    String id, {
    required DisputeDecision decision,
    required String resolution,
    num? brandSharePercent,
  }) => guardApi(
    () => _data(
      _admin.resolve1(
        id: id,
        resolveDisputeRequest: ResolveDisputeRequest(
          decision: decision,
          resolution: resolution,
          brandSharePercent: brandSharePercent,
        ),
      ),
    ),
  );

  // ----------------------------------------------------- briefs sur mesure

  Future<PageChunk<AdminBriefView>> briefs({
    BriefStatus? status,
    BookingMode? bookingMode,
    int page = 0,
  }) => guardApi(() async {
    final b = await _data(
      _admin.list8(status: status, bookingMode: bookingMode, page: page),
    );
    return PageChunk(
      items: b.content ?? const [],
      page: b.page ?? page,
      totalPages: b.totalPages ?? 0,
      totalElements: b.totalElements ?? 0,
    );
  });

  Future<TeamView> createCuratedTeam(
    String briefId,
    CuratedTeamRequest request,
  ) => guardApi(
    () => _data(
      _admin.createCurated(briefId: briefId, curatedTeamRequest: request),
    ),
  );

  // -------------------------------------------------------- signalements

  Future<PageChunk<AdminReportView>> reports({
    ReportStatus? status,
    int page = 0,
  }) => guardApi(() async {
    final b = await _data(_admin.list5(status: status, page: page));
    return PageChunk(
      items: b.content ?? const [],
      page: b.page ?? page,
      totalPages: b.totalPages ?? 0,
      totalElements: b.totalElements ?? 0,
    );
  });

  Future<AdminReportView> resolveReport(
    String id, {
    required ModerationAction action,
    String? note,
  }) => guardApi(
    () => _data(
      _admin.resolve(
        id: id,
        resolveReportRequest: ResolveReportRequest(action: action, note: note),
      ),
    ),
  );

  // ------------------------------------------------------------ fichiers

  Future<PageChunk<FileView>> files({FileScanStatus? status, int page = 0}) =>
      guardApi(() async {
        final b = await _data(_admin.list6(status: status, page: page));
        return PageChunk(
          items: b.content ?? const [],
          page: b.page ?? page,
          totalPages: b.totalPages ?? 0,
          totalElements: b.totalElements ?? 0,
        );
      });

  /// `ERROR → PENDING` : relance l'analyse d'un fichier.
  Future<FileView> rescanFile(String id) =>
      guardApi(() => _data(_admin.rescan(id: id)));

  // --------------------------------------------------------------- audit

  Future<PageChunk<AuditLogView>> auditLogs({
    String? entityType,
    String? entityId,
    int page = 0,
  }) => guardApi(() async {
    final b = await _data(
      _admin.auditLogs(entityType: entityType, entityId: entityId, page: page),
    );
    return PageChunk(
      items: b.content ?? const [],
      page: b.page ?? page,
      totalPages: b.totalPages ?? 0,
      totalElements: b.totalElements ?? 0,
    );
  });

  // ------------------------------------------------- catalogue et réglages

  /// `PUT /admin/rate-ranges` : crée ou met à jour des fourchettes.
  Future<List<RateRangeView>> saveRateRanges(List<RateRangeUpdate> ranges) =>
      guardApi(
        () => _data(
          _admin.rateRanges(rateRangesUpdate: RateRangesUpdate(ranges: ranges)),
        ),
      );

  /// `PUT /admin/settings/{key}` (le contrat n'a aucune lecture des
  /// paramètres : on ne peut qu'écrire).
  Future<SettingView> saveSetting(String key, String value) => guardApi(
    () => _data(
      _admin.setting(
        key: key,
        settingUpdate: SettingUpdate(value: value),
      ),
    ),
  );

  // -------------------------------------------- catalogue et paramètres (lecture)

  /// `GET /admin/settings` : tous les paramètres métier et leur valeur actuelle.
  Future<List<SettingEntry>> settings() =>
      guardApi(() => _data(_admin.listSettings()));

  Future<List<ProductionTypeView>> productionTypes() =>
      guardApi(() => _data(_admin.adminProductionTypes()));

  Future<ProductionTypeView> createProductionType(ProductionTypeRequest body) =>
      guardApi(
        () => _data(_admin.createProductionType(productionTypeRequest: body)),
      );

  Future<ProductionTypeView> updateProductionType(
    String id,
    ProductionTypeRequest body,
  ) => guardApi(
    () =>
        _data(_admin.updateProductionType(id: id, productionTypeRequest: body)),
  );

  Future<List<CampaignSizeView>> campaignSizes() =>
      guardApi(() => _data(_admin.adminCampaignSizes()));

  Future<CampaignSizeView> updateCampaignSize(
    String id,
    CampaignSizeRequest body,
  ) => guardApi(
    () => _data(_admin.updateCampaignSize(id: id, campaignSizeRequest: body)),
  );

  // ---------------------------------------- comptes et rôles d'administration

  /// `GET /admin/me` : mon rôle et les rubriques du back-office qu'il ouvre.
  Future<AdminSelfView> self() => guardApi(() => _data(_admin.adminSelf()));

  /// `GET /admin/users` : texte libre (e-mail, nom, société) + type + état.
  Future<PageChunk<AdminUserRow>> users({
    String? query,
    UserType? type,
    AccountStatus? status,
    int page = 0,
  }) => guardApi(() async {
    final b = await _data(
      _admin.searchUsers(
        q: (query ?? '').trim().isEmpty ? null : query!.trim(),
        type: type,
        status: status,
        page: page,
      ),
    );
    return PageChunk(
      items: b.content ?? const [],
      page: b.page ?? page,
      totalPages: b.totalPages ?? 0,
      totalElements: b.totalElements ?? 0,
    );
  });

  Future<AdminUserDetail> userDetail(String id) =>
      guardApi(() => _data(_admin.userDetail(id: id)));

  Future<AdminUserDetail> suspendUser(String id, String reason) => guardApi(
    () => _data(
      _admin.suspendUser(
        id: id,
        suspendUserRequest: SuspendUserRequest(reason: reason),
      ),
    ),
  );

  Future<AdminUserDetail> reactivateUser(String id, {String? reason}) =>
      guardApi(
        () => _data(
          _admin.reactivateUser(
            id: id,
            reactivateUserRequest: ReactivateUserRequest(reason: reason),
          ),
        ),
      );

  Future<AdminUserDetail> changeAdminRole(String id, AdminRole role) =>
      guardApi(
        () => _data(
          _admin.changeAdminRole(
            id: id,
            changeAdminRoleRequest: ChangeAdminRoleRequest(role: role),
          ),
        ),
      );

  Future<AdminUserDetail> createAdministrator(
    CreateAdministratorRequest body,
  ) => guardApi(
    () => _data(_admin.createAdministrator(createAdministratorRequest: body)),
  );

  /// `POST /admin/creators/verify-batch` : la même décision pour 1 à 50
  /// créateurs ; le serveur rapporte chacun (les autres sont traités quand même).
  Future<BatchVerifyCreatorsResult> verifyCreatorsInBatch(
    List<String> creatorIds, {
    required VerificationStatus decision,
    String? reason,
  }) => guardApi(
    () => _data(
      _admin.verifyCreatorsInBatch(
        batchVerifyCreatorsRequest: BatchVerifyCreatorsRequest(
          creatorIds: creatorIds,
          decision: decision,
          reason: reason,
        ),
      ),
    ),
  );
}

final adminRepositoryProvider = Provider<AdminRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return AdminRepository(AdminApi(dio), PaymentApi(dio));
});
