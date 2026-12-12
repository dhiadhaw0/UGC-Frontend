import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/async/action_state.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/core/pagination/paged_notifier.dart';
import 'package:yougc/features/support/data/support_repository.dart';
import 'package:yougc_api/yougc_api.dart';

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore_for_file: specify_nonobvious_property_types

/// Mes demandes, du plus récemment actif au plus ancien (`autoDispose` :
/// propres à l'utilisateur, elles disparaissent à la déconnexion).
class MySupportTicketsController extends PagedNotifier<SupportTicketSummary> {
  @override
  Future<PageChunk<SupportTicketSummary>> load(int page) =>
      ref.read(supportRepositoryProvider).mine(page);

  @override
  String? idOf(SupportTicketSummary item) => item.id;
}

final mySupportTicketsProvider =
    AsyncNotifierProvider.autoDispose<
      MySupportTicketsController,
      Paged<SupportTicketSummary>
    >(MySupportTicketsController.new);

/// File de l'équipe, filtrée par état (`null` = tous).
class AdminSupportTicketsController
    extends PagedNotifier<SupportTicketSummary> {
  new(this.status);

  final SupportStatus? status;

  @override
  Future<PageChunk<SupportTicketSummary>> load(int page) =>
      ref.read(supportRepositoryProvider).inbox(status, page);

  @override
  String? idOf(SupportTicketSummary item) => item.id;
}

final adminSupportTicketsProvider = AsyncNotifierProvider.autoDispose
    .family<
      AdminSupportTicketsController,
      Paged<SupportTicketSummary>,
      SupportStatus?
    >(AdminSupportTicketsController.new);

/// Un ticket et son fil de messages.
final supportTicketProvider = FutureProvider.autoDispose
    .family<SupportTicketDetail, String>(
      (ref, id) => ref.watch(supportRepositoryProvider).ticket(id),
    );

/// Actions sur les tickets. Un seul contrôleur ; après **chaque** action,
/// réussie ou refusée, on relit (le serveur dit si le ticket est fermé, plein…).
class SupportActions extends ActionNotifier {
  SupportRepository get _repo => ref.read(supportRepositoryProvider);

  /// Identifiant du ticket créé par la dernière ouverture réussie.
  String? openedId;

  void reset() {
    openedId = null;
    state = const ActionState();
  }

  void _refresh() {
    ref
      ..invalidate(mySupportTicketsProvider)
      ..invalidate(supportTicketProvider);
    for (final status in [null, ...SupportStatus.values]) {
      ref.invalidate(adminSupportTicketsProvider(status));
    }
  }

  Future<bool> _act(Future<void> Function() call) async {
    try {
      return await run(call);
    } finally {
      if (ref.mounted) _refresh();
    }
  }

  Future<bool> open(SupportTicketRequest request) => _act(() async {
    final detail = await _repo.open(request);
    openedId = detail.ticket?.id;
  });

  Future<bool> reply(String ticketId, String body) => _act(() async {
    await _repo.reply(ticketId, body);
  });

  Future<bool> close(String ticketId) => _act(() async {
    await _repo.close(ticketId);
  });

  Future<bool> reopen(String ticketId) => _act(() async {
    await _repo.reopen(ticketId);
  });
}

final NotifierProvider<SupportActions, ActionState> supportActionsProvider =
    NotifierProvider.autoDispose<SupportActions, ActionState>(
      SupportActions.new,
    );
