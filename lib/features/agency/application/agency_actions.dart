import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/async/action_state.dart';
import 'package:yougc/features/agency/application/agency_providers.dart';
import 'package:yougc/features/agency/data/agency_repository.dart';
import 'package:yougc_api/yougc_api.dart';

/// Actions du mode agence. Un seul appel à la fois : les boutons se
/// désactivent pendant l'appel. Le serveur est seul juge (parts, membres,
/// invitations) : après chaque action, réussie **ou refusée**, on relit tout.
class AgencyActions extends ActionNotifier {
  AgencyRepository get _repo => ref.read(agencyRepositoryProvider);

  /// Remet l'état à zéro à l'ouverture d'un écran ou d'une boîte de dialogue.
  void reset() => state = const ActionState();

  void _refresh() {
    ref
      ..invalidate(myAgencyProvider)
      ..invalidate(agencyInvitationsProvider)
      ..invalidate(creatorAgencyProvider)
      ..invalidate(agencyPayoutsProvider);
  }

  Future<bool> _act(Future<void> Function() call) async {
    try {
      return await run(call);
    } finally {
      if (ref.mounted) _refresh();
    }
  }

  Future<bool> create({required String name, String? description}) => _act(
    () => _repo.create(
      AgencyCreateRequest(name: name, description: description),
    ),
  );

  Future<bool> update({
    required String name,
    String? description,
    String? accountManagerCreatorId,
  }) => _act(
    () => _repo.update(
      AgencyUpdateRequest(
        name: name,
        description: description,
        accountManagerCreatorId: accountManagerCreatorId,
      ),
    ),
  );

  Future<bool> invite(String creatorId) => _act(() => _repo.invite(creatorId));

  Future<bool> remove(String creatorId) => _act(() => _repo.remove(creatorId));

  /// Remplace toutes les parts (points de base) : le serveur vérifie la somme.
  Future<bool> setShares(Map<String, int> shareBpsByCreator) => _act(
    () => _repo.setShares([
      for (final e in shareBpsByCreator.entries)
        AgencyShareRequest(creatorId: e.key, shareBps: e.value),
    ]),
  );

  Future<bool> leave() => _act(_repo.leave);

  Future<bool> accept(String invitationId) =>
      _act(() => _repo.accept(invitationId));

  Future<bool> decline(String invitationId) =>
      _act(() => _repo.decline(invitationId));
}

final NotifierProvider<AgencyActions, ActionState> agencyActionsProvider =
    NotifierProvider.autoDispose<AgencyActions, ActionState>(
      AgencyActions.new,
    );
