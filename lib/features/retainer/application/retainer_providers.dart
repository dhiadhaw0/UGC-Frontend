import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/async/action_state.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/core/pagination/paged_notifier.dart';
import 'package:yougc/features/booking/application/booking_list_controller.dart';
import 'package:yougc/features/retainer/data/retainer_repository.dart';
import 'package:yougc_api/yougc_api.dart';

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore_for_file: specify_nonobvious_property_types

/// Mes engagements (ceux de ma marque, ou ceux qui me concernent), filtrés par
/// statut (`null` = tous).
class MyRetainersController extends PagedNotifier<RetainerView> {
  new(this.status);

  final RetainerStatus? status;

  @override
  Future<PageChunk<RetainerView>> load(int page) =>
      ref.read(retainerRepositoryProvider).mine(status: status, page: page);

  @override
  String? idOf(RetainerView item) => item.id;
}

final myRetainersProvider = AsyncNotifierProvider.autoDispose
    .family<MyRetainersController, Paged<RetainerView>, RetainerStatus?>(
      MyRetainersController.new,
    );

final retainerByIdProvider = FutureProvider.autoDispose
    .family<RetainerView, String>(
      (ref, id) => ref.watch(retainerRepositoryProvider).byId(id),
    );

/// Actions sur les engagements. Un seul contrôleur ; après **chaque** action,
/// réussie ou refusée, on relit (le serveur est seul juge des statuts). Accepter
/// crée la réservation du premier mois : les réservations sont relues aussi.
class RetainerActions extends ActionNotifier {
  RetainerRepository get _repo => ref.read(retainerRepositoryProvider);

  /// Remet l'état à zéro à l'ouverture d'un écran.
  void reset() => state = const ActionState();

  void _refresh([String? id]) {
    for (final status in [null, ...RetainerStatus.values]) {
      ref.invalidate(myRetainersProvider(status));
    }
    ref.invalidate(bookingListProvider);
    if (id != null) ref.invalidate(retainerByIdProvider(id));
  }

  Future<T?> _act<T>(Future<T> Function() call, {String? id}) async {
    T? result;
    try {
      final ok = await run(() async {
        result = await call();
      });
      return ok ? result : null;
    } finally {
      if (ref.mounted) _refresh(id);
    }
  }

  Future<RetainerView?> propose(RetainerProposeRequest body) =>
      _act(() => _repo.propose(body));

  Future<bool> accept(String id) async =>
      await _act(() => _repo.accept(id), id: id) != null;

  Future<bool> decline(String id) async =>
      await _act(() => _repo.decline(id), id: id) != null;

  Future<bool> end(String id, {String? reason}) async =>
      await _act(() => _repo.end(id, reason: reason), id: id) != null;
}

final NotifierProvider<RetainerActions, ActionState> retainerActionsProvider =
    NotifierProvider.autoDispose<RetainerActions, ActionState>(
      RetainerActions.new,
    );
