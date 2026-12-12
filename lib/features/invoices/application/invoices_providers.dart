import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/async/action_state.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/core/pagination/paged_notifier.dart';
import 'package:yougc/core/storage/file_save_service.dart';
import 'package:yougc/features/invoices/data/invoices_repository.dart';
import 'package:yougc_api/yougc_api.dart';

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore_for_file: specify_nonobvious_property_types

/// Mes factures et relevés (créateur), filtrés par type (`null` = tous).
class MyInvoicesController extends PagedNotifier<InvoiceView> {
  new(this.kind);

  final InvoiceKind? kind;

  @override
  Future<PageChunk<InvoiceView>> load(int page) =>
      ref.read(invoicesRepositoryProvider).mine(kind: kind, page: page);

  @override
  String? idOf(InvoiceView item) => item.id;
}

final myInvoicesProvider = AsyncNotifierProvider.autoDispose
    .family<MyInvoicesController, Paged<InvoiceView>, InvoiceKind?>(
      MyInvoicesController.new,
    );

/// Tous les documents (admin), filtrés par type.
class AdminInvoicesController extends PagedNotifier<InvoiceView> {
  new(this.kind);

  final InvoiceKind? kind;

  @override
  Future<PageChunk<InvoiceView>> load(int page) =>
      ref.read(invoicesRepositoryProvider).all(kind: kind, page: page);

  @override
  String? idOf(InvoiceView item) => item.id;
}

final adminInvoicesProvider = AsyncNotifierProvider.autoDispose
    .family<AdminInvoicesController, Paged<InvoiceView>, InvoiceKind?>(
      AdminInvoicesController.new,
    );

/// Identité de facturation du créateur ; `null` tant qu'elle manque.
final FutureProvider<BillingProfileView?> billingProfileProvider =
    FutureProvider.autoDispose<BillingProfileView?>(
      (ref) => ref.watch(invoicesRepositoryProvider).billingProfile(),
    );

/// Actions : enregistrer l'identité, télécharger un PDF. Un seul contrôleur ;
/// l'identité est relue après chaque enregistrement, réussi ou refusé.
class InvoiceActions extends ActionNotifier {
  /// Remet l'état à zéro à l'ouverture d'un écran (état partagé).
  void reset() => state = const ActionState();

  Future<bool> saveProfile(BillingProfileRequest body) => run(() async {
    try {
      await ref.read(invoicesRepositoryProvider).saveBillingProfile(body);
    } finally {
      ref.invalidate(billingProfileProvider);
    }
  });

  /// Télécharge le PDF puis propose de l'enregistrer. `true` si enregistré,
  /// `false` si l'utilisateur annule (ni succès ni échec affiché).
  Future<bool> downloadPdf(InvoiceView invoice) async {
    final id = invoice.id;
    if (id == null) return false;
    var saved = false;
    await run(() async {
      final bytes = await ref.read(invoicesRepositoryProvider).pdf(id);
      final number = invoice.number ?? id;
      saved = await ref
          .read(fileSaveServiceProvider)
          .save(
            fileName: '$number.pdf',
            bytes: bytes,
            mimeType: 'application/pdf',
          );
    });
    return saved;
  }
}

final NotifierProvider<InvoiceActions, ActionState> invoiceActionsProvider =
    NotifierProvider.autoDispose<InvoiceActions, ActionState>(
      InvoiceActions.new,
    );
