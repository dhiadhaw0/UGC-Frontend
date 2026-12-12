import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc_api/yougc_api.dart';

/// Seul accès aux pourboires et bonus (`/bookings/{id}/gratuities`,
/// `/gratuities/{id}`). Statuts et montants viennent du serveur : un pourboire
/// n'est « versé » que quand il dit `PAID`.
class GratuityRepository {
  new(this._api);

  final GratuitiesApi _api;

  static const _invalid = ApiFailure(
    kind: FailureKind.unknown,
    code: 'INVALID_RESPONSE',
  );

  /// `POST /bookings/{id}/gratuities` : crée le pourboire et son paiement,
  /// renvoie le `clientSecret`. [idempotencyKey] est **obligatoire** : même clé,
  /// même pourboire, jamais deux paiements.
  Future<GratuityPayView> start(
    String bookingId,
    GratuityCreateRequest body, {
    required String idempotencyKey,
  }) => guardApi(() async {
    final response = await _api.payGratuity(
      bookingId: bookingId,
      gratuityCreateRequest: body,
      idempotencyKey: idempotencyKey,
    );
    return response.data ?? (throw _invalid);
  });

  Future<GratuityView> byId(String id) => guardApi(() async {
    final response = await _api.gratuity(gratuityId: id);
    return response.data ?? (throw _invalid);
  });

  Future<List<GratuityView>> ofBooking(String bookingId) => guardApi(() async {
    final response = await _api.bookingGratuities(bookingId: bookingId);
    return response.data ?? const [];
  });
}

final gratuityRepositoryProvider = Provider<GratuityRepository>(
  (ref) => GratuityRepository(GratuitiesApi(ref.watch(dioProvider))),
);
