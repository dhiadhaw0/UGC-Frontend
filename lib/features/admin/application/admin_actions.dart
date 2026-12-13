import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/idempotency.dart';
import 'package:yougc/core/async/action_state.dart';
import 'package:yougc/features/admin/application/admin_providers.dart';
import 'package:yougc/features/admin/data/admin_repository.dart';
import 'package:yougc/features/catalog/application/catalog_providers.dart';
import 'package:yougc_api/yougc_api.dart';

/// Actions du back-office. Un seul appel à la fois (boutons désactivés).
///
/// Après chaque action, **réussie ou refusée**, les listes et indicateurs
/// sont relus : le serveur dit ce qu'il est advenu (litige déjà tranché,
/// solde déjà remboursé…).
///
/// Argent (remboursements) : `Idempotency-Key` unique par intention, **gardée
/// tant que le résultat n'est pas connu** (échec réseau, délai dépassé = même
/// clé, donc jamais deux remboursements) ; rendue quand le serveur a répondu.
class AdminActions extends ActionNotifier {
  AdminRepository get _repo => ref.read(adminRepositoryProvider);
  IdempotencyKeys get _keys => ref.read(idempotencyKeysProvider);

  /// Remet l'état à zéro avant d'ouvrir une boîte de dialogue.
  void reset() => state = const ActionState();

  Future<T?> _act<T>(
    Future<T> Function() call, {
    void Function()? refresh,
  }) async {
    T? result;
    try {
      final ok = await run(() async {
        result = await call();
      });
      return ok ? result : null;
    } finally {
      if (ref.mounted) {
        ref
          ..invalidate(adminDashboardProvider)
          ..invalidate(adminHomeProvider);
        refresh?.call();
      }
    }
  }

  // --------------------------------------------------------- catalogue

  void _refreshCatalog() => ref
    ..invalidate(adminProductionTypesProvider)
    ..invalidate(adminCampaignSizesProvider)
    // le catalogue vu par les marques change aussi
    ..invalidate(productionTypesProvider)
    ..invalidate(campaignSizesProvider);

  Future<bool> saveProductionType(
    ProductionTypeRequest body, {
    String? id,
  }) async =>
      await _act(
        () => id == null
            ? _repo.createProductionType(body)
            : _repo.updateProductionType(id, body),
        refresh: _refreshCatalog,
      ) !=
      null;

  Future<bool> saveCampaignSize(String id, CampaignSizeRequest body) async =>
      await _act(
        () => _repo.updateCampaignSize(id, body),
        refresh: _refreshCatalog,
      ) !=
      null;

  // ------------------------------------------- comptes et rôles d'administration

  void _refreshUsers() => ref
    ..invalidate(adminUsersProvider)
    ..invalidate(adminUserDetailProvider)
    ..invalidate(adminSelfProvider);

  Future<bool> suspendUser(String id, String reason) async =>
      await _act(() => _repo.suspendUser(id, reason), refresh: _refreshUsers) !=
      null;

  Future<bool> reactivateUser(String id, {String? reason}) async =>
      await _act(
        () => _repo.reactivateUser(id, reason: reason),
        refresh: _refreshUsers,
      ) !=
      null;

  Future<bool> changeAdminRole(String id, AdminRole role) async =>
      await _act(
        () => _repo.changeAdminRole(id, role),
        refresh: _refreshUsers,
      ) !=
      null;

  Future<bool> createAdministrator(CreateAdministratorRequest body) async =>
      await _act(
        () => _repo.createAdministrator(body),
        refresh: _refreshUsers,
      ) !=
      null;

  /// Vérification par lot : le résultat détaille chaque créateur (les refus
  /// n'empêchent pas les autres). `null` si l'appel entier a échoué.
  Future<BatchVerifyCreatorsResult?> verifyBatch(
    List<String> creatorIds, {
    required VerificationStatus decision,
    String? reason,
  }) => _act(
    () => _repo.verifyCreatorsInBatch(
      creatorIds,
      decision: decision,
      reason: reason,
    ),
    refresh: () => ref.invalidate(adminCreatorsProvider),
  );

  // ---------------------------------------------------------- créateurs

  Future<bool> approveCreator(String id) async =>
      await _act(
        () => _repo.verifyCreator(id, decision: VerificationStatus.VERIFIED),
        refresh: () => ref.invalidate(adminCreatorsProvider),
      ) !=
      null;

  Future<bool> rejectCreator(String id, String reason) async =>
      await _act(
        () => _repo.verifyCreator(
          id,
          decision: VerificationStatus.REJECTED,
          reason: reason,
        ),
        refresh: () => ref.invalidate(adminCreatorsProvider),
      ) !=
      null;

  /// Exonère un créateur de la retenue à la source (ou la rétablit).
  Future<bool> setWithholdingExempt(String id, {required bool exempt}) async =>
      await _act(
        () => _repo.setWithholdingExemption(id, exempt: exempt),
        refresh: () => ref.invalidate(adminCreatorsProvider),
      ) !=
      null;

  // ---------------------------------------------------------- paiements

  /// Rembourse ce qui reste en séquestre de la réservation ([amount] `null` :
  /// tout). Renvoie la réponse du serveur, ou `null` en cas d'échec.
  Future<RefundView?> refundBooking(
    String bookingId, {
    num? amount,
    String? reason,
  }) async {
    final intent = 'refund:$bookingId:${amount ?? 'full'}:${reason ?? ''}';
    final key = _keys.keyFor(intent);
    final result = await _act(
      () => _repo.refundBooking(
        bookingId,
        idempotencyKey: key,
        amount: amount,
        reason: reason,
      ),
      refresh: () => ref
        ..invalidate(adminPaymentsProvider)
        ..invalidate(adminDisputesProvider),
    );
    // Résultat connu (même un remboursement refusé par la banque) : une
    // nouvelle tentative exige une nouvelle clé.
    if (result != null) _keys.complete(intent);
    return result;
  }

  // ------------------------------------------------------------- litiges

  Future<bool> takeDispute(String id) async =>
      await _act(
        () => _repo.reviewDispute(id),
        refresh: () => ref.invalidate(adminDisputesProvider),
      ) !=
      null;

  Future<bool> resolveDispute(
    String id, {
    required DisputeDecision decision,
    required String resolution,
    num? brandSharePercent,
  }) async =>
      await _act(
        () => _repo.resolveDispute(
          id,
          decision: decision,
          resolution: resolution,
          brandSharePercent: brandSharePercent,
        ),
        refresh: () => ref
          ..invalidate(adminDisputesProvider)
          ..invalidate(adminPaymentsProvider),
      ) !=
      null;

  /// Retire un créateur de campagne et rembourse sa part à la marque.
  Future<RefundView?> removeUgcCreator(
    String campaignCreatorId,
    String reason,
  ) async {
    final intent = 'ugc-remove:$campaignCreatorId:$reason';
    final key = _keys.keyFor(intent);
    final result = await _act(
      () => _repo.removeUgcCreator(
        campaignCreatorId,
        idempotencyKey: key,
        reason: reason,
      ),
      refresh: () => ref
        ..invalidate(adminDisputesProvider)
        ..invalidate(adminPaymentsProvider),
    );
    if (result != null) _keys.complete(intent);
    return result;
  }

  // ----------------------------------------------------- briefs sur mesure

  Future<TeamView?> createCuratedTeam(
    String briefId,
    CuratedTeamRequest request,
  ) => _act(
    () => _repo.createCuratedTeam(briefId, request),
    refresh: () => ref.invalidate(adminBriefsProvider),
  );

  // -------------------------------------------------------- signalements

  Future<bool> resolveReport(
    String id, {
    required ModerationAction action,
    String? note,
  }) async =>
      await _act(
        () => _repo.resolveReport(id, action: action, note: note),
        refresh: () => ref.invalidate(adminReportsProvider),
      ) !=
      null;

  // ------------------------------------------------------------ fichiers

  Future<bool> rescanFile(String id) async =>
      await _act(
        () => _repo.rescanFile(id),
        refresh: () => ref.invalidate(adminFilesProvider),
      ) !=
      null;

  // ------------------------------------------------- catalogue et réglages

  Future<bool> saveRateRanges(List<RateRangeUpdate> ranges) async =>
      await _act(
        () => _repo.saveRateRanges(ranges),
        refresh: () => ref.invalidate(rateRangesProvider),
      ) !=
      null;

  Future<SettingView?> saveSetting(String key, String value) => _act(
    () => _repo.saveSetting(key, value),
    refresh: () => ref.invalidate(adminSettingsProvider),
  );
}

final NotifierProvider<AdminActions, ActionState> adminActionsProvider =
    NotifierProvider.autoDispose<AdminActions, ActionState>(AdminActions.new);
