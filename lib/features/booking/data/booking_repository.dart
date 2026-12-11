import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc_api/yougc_api.dart';

/// Réservations (`/bookings`) : création (F3), liste, lecture, historique,
/// réponse aux invitations et annulation (F4). Le paiement est en F5.
class BookingRepository {
  new(this._api);

  final BookingApi _api;

  /// `POST /bookings` : crée le booking d'une équipe **ou** d'une proposition
  /// de campagne déjà choisie. Exige l'en-tête `Idempotency-Key` ; rejouer la
  /// même clé avec la même requête renvoie le même booking.
  Future<BookingView> create({
    required String briefId,
    required String idempotencyKey,
    String? teamId,
    String? campaignProposalId,
  }) => guardApi(() async {
    final response = await _api.create2(
      createBookingRequest: CreateBookingRequest(
        briefId: briefId,
        teamId: teamId,
        campaignProposalId: campaignProposalId,
      ),
      idempotencyKey: idempotencyKey,
    );
    return response.data ??
        (throw const ApiFailure(
          kind: FailureKind.unknown,
          code: 'INVALID_RESPONSE',
        ));
  });

  /// `GET /bookings/{id}` (le client généré le nomme `get2`).
  Future<BookingView> get(String id) => guardApi(() async {
    final response = await _api.get2(id: id);
    return response.data ??
        (throw const ApiFailure(
          kind: FailureKind.unknown,
          code: 'INVALID_RESPONSE',
        ));
  });

  /// `GET /bookings` : mes réservations (marque : les siennes ; créateur :
  /// celles où il est membre), les plus récentes d'abord. Le client généré le
  /// nomme `list2`.
  Future<PageChunk<BookingSummaryView>> list({
    BookingStatus? status,
    int page = 0,
    int size = 20,
  }) => guardApi(() async {
    final response = await _api.list2(status: status, page: page, size: size);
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

  /// `GET /bookings/{id}/history` : changements de statut, du plus ancien au
  /// plus récent.
  Future<List<StatusHistoryView>> history(String id) => guardApi(() async {
    final response = await _api.history2(id: id);
    return response.data ?? const [];
  });

  /// `POST /bookings/{id}/members/{memberId}/accept` (créateur invité).
  Future<BookingView> accept(String bookingId, String memberId) =>
      guardApi(() async {
        final response = await _api.accept1(id: bookingId, memberId: memberId);
        return response.data ??
            (throw const ApiFailure(
              kind: FailureKind.unknown,
              code: 'INVALID_RESPONSE',
            ));
      });

  /// `POST /bookings/{id}/members/{memberId}/decline` : le serveur cherche un
  /// remplaçant (même rôle, même palier).
  Future<BookingView> decline(String bookingId, String memberId) =>
      guardApi(() async {
        final response = await _api.decline1(id: bookingId, memberId: memberId);
        return response.data ??
            (throw const ApiFailure(
              kind: FailureKind.unknown,
              code: 'INVALID_RESPONSE',
            ));
      });

  /// `POST /bookings/{id}/cancel` (marque, depuis PENDING ou CONFIRMED).
  Future<BookingView> cancel(String bookingId, {String? reason}) =>
      guardApi(() async {
        final response = await _api.cancel1(
          id: bookingId,
          cancelBookingRequest: CancelBookingRequest(reason: reason),
        );
        return response.data ??
            (throw const ApiFailure(
              kind: FailureKind.unknown,
              code: 'INVALID_RESPONSE',
            ));
      });
}

final bookingRepositoryProvider = Provider<BookingRepository>(
  (ref) => BookingRepository(BookingApi(ref.watch(dioProvider))),
);

// Le type d'un provider `family` n'est pas exporté : on le laisse inféré.
// ignore: specify_nonobvious_property_types
final bookingByIdProvider = FutureProvider.autoDispose
    .family<BookingView, String>(
      (ref, id) => ref.watch(bookingRepositoryProvider).get(id),
    );

// Le type d'un provider `family` n'est pas exporté : on le laisse inféré.
// ignore: specify_nonobvious_property_types
final bookingHistoryProvider = FutureProvider.autoDispose
    .family<List<StatusHistoryView>, String>(
      (ref, id) => ref.watch(bookingRepositoryProvider).history(id),
    );
