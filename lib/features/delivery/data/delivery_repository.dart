import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc_api/yougc_api.dart';

/// Livraisons d'un booking (`/bookings/{id}/deliveries`, `/deliveries/{id}/…`).
///
/// Chaque créateur accepté a une livraison. Le créateur envoie ses fichiers
/// puis la soumet ; la marque approuve (la part du créateur est libérée **par
/// le serveur**) ou demande une révision.
class DeliveryRepository {
  new(this._api);

  final DeliveryApi _api;

  /// `GET /bookings/{id}/deliveries` : un créateur ne voit que la sienne ; les
  /// fichiers RAW restent cachés à la marque tant que la part n'est pas libérée.
  Future<List<DeliveryView>> list(String bookingId) => guardApi(() async {
    final response = await _api.list3(bookingId: bookingId);
    return response.data ?? const <DeliveryView>[];
  });

  /// `POST /bookings/{id}/uploads/presign` (créateur).
  Future<PresignedUpload> presign(
    String bookingId,
    String contentType,
    int sizeBytes,
  ) => guardApi(() async {
    final response = await _api.presign3(
      bookingId: bookingId,
      presignRequest: PresignRequest(
        contentType: contentType,
        sizeBytes: sizeBytes,
      ),
    );
    return response.data ?? (throw _invalid);
  });

  /// `POST /bookings/{id}/deliveries` : enregistre les fichiers déjà envoyés
  /// (clé de stockage + type) et soumet la livraison à la marque.
  Future<DeliveryView> submit(
    String bookingId,
    List<({String storageKey, DeliverableType type})> files,
  ) => guardApi(() async {
    final response = await _api.submit2(
      bookingId: bookingId,
      submitDeliveryRequest: SubmitDeliveryRequest(
        files: [
          for (final f in files)
            DeliveryFileRequest(storageKey: f.storageKey, fileType: f.type),
        ],
      ),
    );
    return response.data ?? (throw _invalid);
  });

  /// `POST /deliveries/{id}/approve` (marque).
  Future<DeliveryView> approve(String deliveryId) => guardApi(() async {
    final response = await _api.approve1(id: deliveryId);
    return response.data ?? (throw _invalid);
  });

  /// `POST /deliveries/{id}/request-revision` (marque) ; `comment` obligatoire.
  Future<DeliveryView> requestRevision(String deliveryId, String comment) =>
      guardApi(() async {
        final response = await _api.requestRevision1(
          id: deliveryId,
          revisionRequest: RevisionRequest(comment: comment),
        );
        return response.data ?? (throw _invalid);
      });

  static const _invalid = ApiFailure(
    kind: FailureKind.unknown,
    code: 'INVALID_RESPONSE',
  );
}

final deliveryRepositoryProvider = Provider<DeliveryRepository>(
  (ref) => DeliveryRepository(DeliveryApi(ref.watch(dioProvider))),
);

/// Livraisons d'un booking. Relues après chaque action ; oubliées à la
/// déconnexion.
// Le type d'un provider `family` n'est pas exporté : on le laisse inféré.
// ignore: specify_nonobvious_property_types
final bookingDeliveriesProvider = FutureProvider.autoDispose
    .family<List<DeliveryView>, String>(
      (ref, bookingId) => ref.watch(deliveryRepositoryProvider).list(bookingId),
    );
