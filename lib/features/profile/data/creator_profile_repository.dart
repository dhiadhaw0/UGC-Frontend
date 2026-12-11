import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc_api/yougc_api.dart';

/// Profil créateur : le sien (`/creators/me`) et celui d'un autre
/// (`/creators/{id}`), portfolio et disponibilités.
class CreatorProfileRepository {
  new(this._api);

  final CreatorProfileApi _api;

  CreatorView _need(CreatorView? view) =>
      view ??
      (throw const ApiFailure(
        kind: FailureKind.unknown,
        code: 'INVALID_RESPONSE',
      ));

  /// `GET /creators/me` (`me1`).
  Future<CreatorView> me() =>
      guardApi(() async => _need((await _api.me1()).data));

  /// `PUT /creators/me` (`update2`).
  Future<CreatorView> update(CreatorUpdate update) => guardApi(
    () async => _need((await _api.update2(creatorUpdate: update)).data),
  );

  /// `GET /creators/{id}` : visible s'il est vérifié (ou pour son propriétaire
  /// et l'admin) ; sinon `404`.
  Future<CreatorView> byId(String id) =>
      guardApi(() async => _need((await _api.byId(id: id)).data));

  /// `POST /creators/me/portfolio/presign`.
  Future<PresignedUpload> presignPortfolio(String contentType, int sizeBytes) =>
      guardApi(() async {
        final response = await _api.presign1(
          presignRequest: PresignRequest(
            contentType: contentType,
            sizeBytes: sizeBytes,
          ),
        );
        return response.data ??
            (throw const ApiFailure(
              kind: FailureKind.unknown,
              code: 'INVALID_RESPONSE',
            ));
      });

  /// `POST /creators/me/portfolio` : enregistre un fichier déjà envoyé.
  Future<PortfolioItemView> addPortfolioItem(
    String storageKey, {
    String? title,
  }) => guardApi(() async {
    final response = await _api.addPortfolioItem(
      portfolioItemCreate: PortfolioItemCreate(
        storageKey: storageKey,
        title: title,
      ),
    );
    return response.data ??
        (throw const ApiFailure(
          kind: FailureKind.unknown,
          code: 'INVALID_RESPONSE',
        ));
  });

  /// `DELETE /creators/me/portfolio/{id}`.
  Future<void> deletePortfolioItem(String itemId) => guardApi(() async {
    await _api.deletePortfolioItem(itemId: itemId);
  });

  /// `PUT /creators/me/availability` : **remplace** tout le calendrier.
  Future<List<AvailabilityView>> replaceAvailability(
    List<AvailabilityEntry> entries,
  ) => guardApi(() async {
    final response = await _api.replaceAvailability(
      availabilityUpdate: AvailabilityUpdate(entries: entries),
    );
    return response.data ?? const <AvailabilityView>[];
  });
}

final creatorProfileRepositoryProvider = Provider<CreatorProfileRepository>(
  (ref) => CreatorProfileRepository(CreatorProfileApi(ref.watch(dioProvider))),
);
