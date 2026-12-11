import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc_api/yougc_api.dart';

/// Briefs de production de la marque connectée (`/briefs`).
class BriefRepository {
  new(this._api);

  final BriefApi _api;

  BriefView _need(BriefView? view) =>
      view ??
      (throw const ApiFailure(
        kind: FailureKind.unknown,
        code: 'INVALID_RESPONSE',
      ));

  /// `POST /briefs` : crée un brouillon (réponses partielles acceptées).
  Future<BriefView> create(BriefRequest request) => guardApi(
    () async => _need((await _api.create1(briefRequest: request)).data),
  );

  /// `PUT /briefs/{id}` : les champs fournis remplacent les anciens, **les
  /// champs absents sont conservés** (on ne peut donc pas « vider » une
  /// réponse). Seulement tant que le brief est un brouillon.
  Future<BriefView> update(String id, BriefRequest request) => guardApi(
    () async => _need((await _api.update3(id: id, briefRequest: request)).data),
  );

  /// `POST /briefs/{id}/submit` : valide, soumet, et le matching s'exécute
  /// dans la même transaction (le brief revient `MATCHED` si des propositions
  /// existent).
  Future<BriefView> submit(String id) =>
      guardApi(() async => _need((await _api.submit1(id: id)).data));

  Future<BriefView> get(String id) =>
      guardApi(() async => _need((await _api.get1(id: id)).data));

  /// `GET /briefs` (plus récents d'abord).
  Future<PageChunk<BriefView>> list({int page = 0, int size = 20}) =>
      guardApi(() async {
        final response = await _api.list1(page: page, size: size);
        final body = response.data;
        if (body == null) {
          throw const ApiFailure(
            kind: FailureKind.unknown,
            code: 'INVALID_RESPONSE',
          );
        }
        return PageChunk(
          items: body.content ?? const [],
          page: body.page ?? page,
          totalPages: body.totalPages ?? 0,
          totalElements: body.totalElements ?? 0,
        );
      });
}

final briefRepositoryProvider = Provider<BriefRepository>(
  (ref) => BriefRepository(BriefApi(ref.watch(dioProvider))),
);
