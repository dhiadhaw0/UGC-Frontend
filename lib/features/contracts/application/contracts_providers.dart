import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/async/action_state.dart';
import 'package:yougc/core/storage/file_save_service.dart';
import 'package:yougc/features/contracts/data/contracts_repository.dart';
import 'package:yougc_api/yougc_api.dart';

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore_for_file: specify_nonobvious_property_types

/// Contrats d'une réservation (un créateur ne voit que les siens).
final contractsProvider = FutureProvider.autoDispose
    .family<List<ContractSummaryView>, String>(
      (ref, bookingId) =>
          ref.watch(contractsRepositoryProvider).list(bookingId),
    );

/// Un contrat complet : texte, conditions, signatures, empreinte.
final contractProvider = FutureProvider.autoDispose
    .family<ContractView, ({String bookingId, String contractId})>(
      (ref, key) => ref
          .watch(contractsRepositoryProvider)
          .get(key.bookingId, key.contractId),
    );

/// Modèles de contrat actifs (marque).
final FutureProvider<List<ContractTemplateView>> contractTemplatesProvider =
    FutureProvider.autoDispose<List<ContractTemplateView>>(
      (ref) => ref.watch(contractsRepositoryProvider).activeTemplates(),
    );

/// Tous les modèles, actifs ou non (administration).
final FutureProvider<List<ContractTemplateView>>
adminContractTemplatesProvider =
    FutureProvider.autoDispose<List<ContractTemplateView>>(
      (ref) => ref.watch(contractsRepositoryProvider).adminTemplates(),
    );

/// Gestion des modèles par l'administrateur. Relit la liste après chaque
/// action, réussie ou refusée (le serveur est seul juge : variable inconnue,
/// doublon code + langue).
class ContractTemplateActions extends ActionNotifier {
  Future<bool> _act(Future<void> Function(ContractsRepository r) call) =>
      run(() async {
        try {
          await call(ref.read(contractsRepositoryProvider));
        } finally {
          ref
            ..invalidate(adminContractTemplatesProvider)
            ..invalidate(contractTemplatesProvider);
        }
      });

  void reset() => state = const ActionState();

  Future<bool> create(ContractTemplateRequest request) =>
      _act((r) => r.createTemplate(request));

  Future<bool> update(String id, ContractTemplateRequest request) =>
      _act((r) => r.updateTemplate(id, request));

  Future<bool> delete(String id) => _act((r) => r.deleteTemplate(id));
}

final NotifierProvider<ContractTemplateActions, ActionState>
contractTemplateActionsProvider =
    NotifierProvider.autoDispose<ContractTemplateActions, ActionState>(
      ContractTemplateActions.new,
    );

/// Actions sur les contrats. Après **chaque** action, réussie ou refusée, on
/// relit le serveur : c'est lui qui juge de l'état et de l'empreinte.
class ContractActions extends ActionNotifier {
  Future<bool> _act(Future<void> Function(ContractsRepository r) call) =>
      run(() async {
        try {
          await call(ref.read(contractsRepositoryProvider));
        } finally {
          ref
            ..invalidate(contractsProvider)
            ..invalidate(contractProvider);
        }
      });

  /// Remet l'état à zéro à l'ouverture d'un écran (état partagé).
  void reset() => state = const ActionState();

  Future<bool> create(String bookingId, ContractCreateRequest request) =>
      _act((r) => r.create(bookingId, request));

  Future<bool> update(
    String bookingId,
    String contractId,
    ContractTerms terms,
  ) => _act((r) => r.update(bookingId, contractId, terms));

  Future<bool> delete(String bookingId, String contractId) =>
      _act((r) => r.delete(bookingId, contractId));

  Future<bool> propose(String bookingId, String contractId, String name) =>
      _act((r) => r.propose(bookingId, contractId, name));

  Future<bool> withdraw(String bookingId, String contractId) =>
      _act((r) => r.withdraw(bookingId, contractId));

  Future<bool> sign(String bookingId, String contractId, String name) =>
      _act((r) => r.sign(bookingId, contractId, name));

  Future<bool> decline(String bookingId, String contractId, String reason) =>
      _act((r) => r.decline(bookingId, contractId, reason));

  /// Télécharge le PDF puis propose de l'enregistrer. `true` si enregistré,
  /// `false` si l'utilisateur annule (ni succès ni échec affiché).
  Future<bool> downloadPdf(String bookingId, String contractId) async {
    var saved = false;
    await run(() async {
      final bytes = await ref
          .read(contractsRepositoryProvider)
          .pdf(bookingId, contractId);
      saved = await ref
          .read(fileSaveServiceProvider)
          .save(
            fileName:
                'contrat-${contractId.length < 8 ? contractId : contractId.substring(0, 8)}.pdf',
            bytes: bytes,
            mimeType: 'application/pdf',
          );
    });
    return saved;
  }
}

final NotifierProvider<ContractActions, ActionState> contractActionsProvider =
    NotifierProvider.autoDispose<ContractActions, ActionState>(
      ContractActions.new,
    );
