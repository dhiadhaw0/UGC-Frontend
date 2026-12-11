import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc_api/yougc_api.dart';

/// Mode agence : profil, membres, parts de revenus, invitations et versements
/// reçus (`/agencies`, `/agency-invitations`, `/creators/…/agency…`).
///
/// L'app n'y calcule rien : les parts (en points de base, 10 000 = 100 %), les
/// montants versés et la commission viennent du serveur.
class AgencyRepository {
  new(this._api);

  final AgenciesApi _api;

  static const _invalid = ApiFailure(
    kind: FailureKind.unknown,
    code: 'INVALID_RESPONSE',
  );

  Future<T> _data<T>(Future<Response<T>> call) async =>
      (await call).data ?? (throw _invalid);

  /// Mon agence ; `null` si je n'en ai pas (404).
  Future<AgencyView?> mine() async {
    try {
      return await guardApi(() => _data(_api.myAgency()));
    } on ApiFailure catch (failure) {
      if (failure.status == 404) return null;
      rethrow;
    }
  }

  /// Agence dont ce créateur est propriétaire ; `null` s'il n'en a pas (404).
  Future<AgencyPublicView?> ofCreator(String creatorId) async {
    try {
      return await guardApi(
        () => _data(_api.creatorAgency(creatorId: creatorId)),
      );
    } on ApiFailure catch (failure) {
      if (failure.status == 404) return null;
      rethrow;
    }
  }

  Future<AgencyView> create(AgencyCreateRequest request) => guardApi(
    () => _data(_api.createAgency(agencyCreateRequest: request)),
  );

  Future<AgencyView> update(AgencyUpdateRequest request) => guardApi(
    () => _data(_api.updateMyAgency(agencyUpdateRequest: request)),
  );

  Future<AgencyView> invite(String creatorId) => guardApi(
    () => _data(
      _api.inviteAgencyMember(
        agencyInviteRequest: AgencyInviteRequest(creatorId: creatorId),
      ),
    ),
  );

  Future<AgencyView> remove(String creatorId) =>
      guardApi(() => _data(_api.removeAgencyMember(creatorId: creatorId)));

  Future<AgencyView> setShares(List<AgencyShareRequest> shares) => guardApi(
    () => _data(
      _api.setAgencyShares(
        agencySharesRequest: AgencySharesRequest(shares: shares),
      ),
    ),
  );

  Future<void> leave() => guardApi(_api.leaveAgency);

  Future<List<AgencyInvitationView>> invitations() =>
      guardApi(() => _data(_api.agencyInvitations()));

  Future<AgencyView> accept(String invitationId) =>
      guardApi(() => _data(_api.acceptAgencyInvitation(id: invitationId)));

  Future<void> decline(String invitationId) =>
      guardApi(() => _api.declineAgencyInvitation(id: invitationId));

  Future<PageChunk<AgencyPayoutView>> payouts({int page = 0}) =>
      guardApi(() async {
        final b = await _data(_api.myAgencyPayouts(page: page));
        return PageChunk(
          items: b.content ?? const [],
          page: b.page ?? page,
          totalPages: b.totalPages ?? 0,
          totalElements: b.totalElements ?? 0,
        );
      });
}

final agencyRepositoryProvider = Provider<AgencyRepository>(
  (ref) => AgencyRepository(AgenciesApi(ref.watch(dioProvider))),
);
