import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/core/pagination/paged_notifier.dart';
import 'package:yougc/features/admin/data/admin_home_repository.dart';
import 'package:yougc/features/admin/data/admin_repository.dart';
import 'package:yougc_api/yougc_api.dart';

// Toutes les données admin sont `autoDispose` : elles disparaissent à la
// déconnexion. Les listes se relisent après chaque action (le serveur est
// seul juge des statuts et de l'argent).

/// Accueil de l'administrateur connecté : blocs de son rôle et courbes.
final FutureProvider<AdminHomeView> adminHomeProvider =
    FutureProvider.autoDispose(
      (ref) => ref.watch(adminHomeRepositoryProvider).home(),
    );

/// Indicateurs de la plateforme.
final FutureProvider<DashboardView> adminDashboardProvider =
    FutureProvider.autoDispose(
      (ref) => ref.watch(adminRepositoryProvider).dashboard(),
    );

/// Créateurs d'un statut de vérification.
class AdminCreatorsController extends PagedNotifier<AdminCreatorView> {
  new(this.status);

  final VerificationStatus status;

  @override
  Future<PageChunk<AdminCreatorView>> load(int page) =>
      ref.read(adminRepositoryProvider).creators(status: status, page: page);

  @override
  String? idOf(AdminCreatorView item) => item.id;
}

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore: specify_nonobvious_property_types
final adminCreatorsProvider = AsyncNotifierProvider.autoDispose
    .family<
      AdminCreatorsController,
      Paged<AdminCreatorView>,
      VerificationStatus
    >(AdminCreatorsController.new);

/// Paiements de la plateforme (`null` : tous les statuts).
class AdminPaymentsController extends PagedNotifier<AdminPaymentView> {
  new(this.status);

  final PaymentStatus? status;

  @override
  Future<PageChunk<AdminPaymentView>> load(int page) =>
      ref.read(adminRepositoryProvider).payments(status: status, page: page);

  @override
  String? idOf(AdminPaymentView item) => item.id;
}

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore: specify_nonobvious_property_types
final adminPaymentsProvider = AsyncNotifierProvider.autoDispose
    .family<AdminPaymentsController, Paged<AdminPaymentView>, PaymentStatus?>(
      AdminPaymentsController.new,
    );

/// Regroupement des statuts de litige proposé à l'administrateur.
enum DisputeFilter {
  open([DisputeStatus.OPEN, DisputeStatus.UNDER_REVIEW]),
  resolved([
    DisputeStatus.RESOLVED_BRAND,
    DisputeStatus.RESOLVED_CREATOR,
    DisputeStatus.SPLIT,
  ]),
  all(null);

  new(this.statuses);

  /// `null` : pas de filtre.
  final List<DisputeStatus>? statuses;
}

class AdminDisputesController extends PagedNotifier<DisputeView> {
  new(this.filter);

  final DisputeFilter filter;

  @override
  Future<PageChunk<DisputeView>> load(int page) => ref
      .read(adminRepositoryProvider)
      .disputes(status: filter.statuses, page: page);

  @override
  String? idOf(DisputeView item) => item.id;
}

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore: specify_nonobvious_property_types
final adminDisputesProvider = AsyncNotifierProvider.autoDispose
    .family<AdminDisputesController, Paged<DisputeView>, DisputeFilter>(
      AdminDisputesController.new,
    );

/// Briefs en mode sur mesure (`null` : tous les statuts).
class AdminBriefsController extends PagedNotifier<AdminBriefView> {
  new(this.status);

  final BriefStatus? status;

  @override
  Future<PageChunk<AdminBriefView>> load(int page) => ref
      .read(adminRepositoryProvider)
      .briefs(status: status, bookingMode: BookingMode.CURATED, page: page);

  @override
  String? idOf(AdminBriefView item) => item.id;
}

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore: specify_nonobvious_property_types
final adminBriefsProvider = AsyncNotifierProvider.autoDispose
    .family<AdminBriefsController, Paged<AdminBriefView>, BriefStatus?>(
      AdminBriefsController.new,
    );

class AdminReportsController extends PagedNotifier<AdminReportView> {
  new(this.status);

  final ReportStatus? status;

  @override
  Future<PageChunk<AdminReportView>> load(int page) =>
      ref.read(adminRepositoryProvider).reports(status: status, page: page);

  @override
  String? idOf(AdminReportView item) => item.id;
}

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore: specify_nonobvious_property_types
final adminReportsProvider = AsyncNotifierProvider.autoDispose
    .family<AdminReportsController, Paged<AdminReportView>, ReportStatus?>(
      AdminReportsController.new,
    );

class AdminFilesController extends PagedNotifier<FileView> {
  new(this.status);

  final FileScanStatus? status;

  @override
  Future<PageChunk<FileView>> load(int page) =>
      ref.read(adminRepositoryProvider).files(status: status, page: page);

  @override
  String? idOf(FileView item) => item.id;
}

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore: specify_nonobvious_property_types
final adminFilesProvider = AsyncNotifierProvider.autoDispose
    .family<AdminFilesController, Paged<FileView>, FileScanStatus?>(
      AdminFilesController.new,
    );

/// Filtre du journal d'audit : type et identifiant d'entité (facultatifs).
typedef AuditFilter = ({String? entityType, String? entityId});

class AdminAuditController extends PagedNotifier<AuditLogView> {
  new(this.filter);

  final AuditFilter filter;

  @override
  Future<PageChunk<AuditLogView>> load(int page) => ref
      .read(adminRepositoryProvider)
      .auditLogs(
        entityType: filter.entityType,
        entityId: filter.entityId,
        page: page,
      );

  @override
  String? idOf(AuditLogView item) => item.id;
}

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore: specify_nonobvious_property_types
final adminAuditProvider = AsyncNotifierProvider.autoDispose
    .family<AdminAuditController, Paged<AuditLogView>, AuditFilter>(
      AdminAuditController.new,
    );

/// Mon rôle d'administration et les rubriques qu'il ouvre (`GET /admin/me`).
/// Sert à masquer ce que le serveur refuserait ; **le serveur reste juge**.
final FutureProvider<AdminSelfView> adminSelfProvider =
    FutureProvider.autoDispose<AdminSelfView>(
      (ref) => ref.watch(adminRepositoryProvider).self(),
    );

/// Critères immuables de la recherche de comptes (clé de famille).
@immutable
class UserSearch {
  const new({this.query = '', this.type, this.status});

  final String query;
  final UserType? type;
  final AccountStatus? status;

  @override
  bool operator ==(Object other) =>
      other is UserSearch &&
      other.query == query &&
      other.type == type &&
      other.status == status;

  @override
  int get hashCode => Object.hash(query, type, status);
}

class AdminUsersController extends PagedNotifier<AdminUserRow> {
  new(this.search);

  final UserSearch search;

  @override
  Future<PageChunk<AdminUserRow>> load(int page) => ref
      .read(adminRepositoryProvider)
      .users(
        query: search.query,
        type: search.type,
        status: search.status,
        page: page,
      );

  @override
  String? idOf(AdminUserRow item) => item.id;
}

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore: specify_nonobvious_property_types
final adminUsersProvider = AsyncNotifierProvider.autoDispose
    .family<AdminUsersController, Paged<AdminUserRow>, UserSearch>(
      AdminUsersController.new,
    );

/// Détail d'un compte et historique de ses changements d'état.
// ignore: specify_nonobvious_property_types
final adminUserDetailProvider = FutureProvider.autoDispose
    .family<AdminUserDetail, String>(
      (ref, id) => ref.watch(adminRepositoryProvider).userDetail(id),
    );

/// Paramètres métier et leur valeur actuelle (`GET /admin/settings`).
final FutureProvider<List<SettingEntry>> adminSettingsProvider =
    FutureProvider.autoDispose<List<SettingEntry>>(
      (ref) => ref.watch(adminRepositoryProvider).settings(),
    );

/// Tous les types de production, actifs ou non.
final FutureProvider<List<ProductionTypeView>> adminProductionTypesProvider =
    FutureProvider.autoDispose<List<ProductionTypeView>>(
      (ref) => ref.watch(adminRepositoryProvider).productionTypes(),
    );

final FutureProvider<List<CampaignSizeView>> adminCampaignSizesProvider =
    FutureProvider.autoDispose<List<CampaignSizeView>>(
      (ref) => ref.watch(adminRepositoryProvider).campaignSizes(),
    );
