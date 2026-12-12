import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc_api/yougc_api.dart';

/// Seul accès aux engagements mensuels (`/retainers`). Statuts, mensualités et
/// réservations créées viennent du serveur.
class RetainerRepository {
  new(this._api);

  final RetainersApi _api;

  static const _invalid = ApiFailure(
    kind: FailureKind.unknown,
    code: 'INVALID_RESPONSE',
  );

  Future<PageChunk<RetainerView>> mine({
    RetainerStatus? status,
    int page = 0,
  }) => guardApi(() async {
    final body = (await _api.myRetainers(status: status, page: page)).data;
    return PageChunk(
      items: body?.content ?? const [],
      page: body?.page ?? page,
      totalPages: body?.totalPages ?? 0,
      totalElements: body?.totalElements ?? 0,
    );
  });

  Future<RetainerView> byId(String id) => guardApi(() async {
    final response = await _api.retainer(retainerId: id);
    return response.data ?? (throw _invalid);
  });

  Future<RetainerView> propose(RetainerProposeRequest body) => guardApi(
    () async {
      final response = await _api.proposeRetainer(retainerProposeRequest: body);
      return response.data ?? (throw _invalid);
    },
  );

  Future<RetainerView> accept(String id) => guardApi(() async {
    final response = await _api.acceptRetainer(retainerId: id);
    return response.data ?? (throw _invalid);
  });

  Future<RetainerView> decline(String id) => guardApi(() async {
    final response = await _api.declineRetainer(retainerId: id);
    return response.data ?? (throw _invalid);
  });

  Future<RetainerView> end(String id, {String? reason}) => guardApi(() async {
    final response = await _api.endRetainer(
      retainerId: id,
      retainerEndRequest: reason == null
          ? null
          : RetainerEndRequest(reason: reason),
    );
    return response.data ?? (throw _invalid);
  });
}

final retainerRepositoryProvider = Provider<RetainerRepository>(
  (ref) => RetainerRepository(RetainersApi(ref.watch(dioProvider))),
);
