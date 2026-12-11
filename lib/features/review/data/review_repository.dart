import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc_api/yougc_api.dart';

/// Avis croisés après `COMPLETED` et litiges (`/bookings/{id}/reviews|disputes`).
///
/// Lectures : `GET /bookings/{id}/reviews` (les avis que j'ai écrits ou reçus)
/// et `GET /bookings/{id}/disputes`. Le serveur garde le dernier mot : un avis
/// ou un litige en double reste refusé (`REVIEW_ALREADY_POSTED`,
/// `DISPUTE_ALREADY_OPEN`).
class ReviewRepository {
  new(this._api);

  final ReviewDisputeApi _api;

  /// `POST /bookings/{id}/reviews` : la marque note un créateur (`creatorId`),
  /// un créateur note la marque (sans `creatorId`).
  Future<ReviewView> post(
    String bookingId, {
    required int rating,
    String? comment,
    String? creatorId,
  }) => guardApi(() async {
    final response = await _api.review(
      bookingId: bookingId,
      reviewRequest: ReviewRequest(
        rating: rating,
        comment: (comment ?? '').trim().isEmpty ? null : comment!.trim(),
        creatorId: creatorId,
      ),
    );
    return response.data ?? (throw _invalid);
  });

  /// `POST /bookings/{id}/disputes` : le booking passe `DISPUTED`, les fonds
  /// sont gelés jusqu'à la décision de l'admin.
  Future<DisputeView> openDispute(String bookingId, String reason) =>
      guardApi(() async {
        final response = await _api.openDispute(
          bookingId: bookingId,
          openDisputeRequest: OpenDisputeRequest(reason: reason.trim()),
        );
        return response.data ?? (throw _invalid);
      });

  /// `GET /bookings/{id}/reviews` : les avis que j'ai écrits ou reçus sur cette
  /// réservation (jamais ceux des autres sur un tiers).
  Future<List<ReviewView>> reviews(String bookingId) => guardApi(() async {
    final response = await _api.bookingReviews(bookingId: bookingId);
    return response.data ?? const [];
  });

  /// `GET /bookings/{id}/disputes` : litiges de la réservation, le plus récent
  /// d'abord.
  Future<List<DisputeView>> disputes(String bookingId) => guardApi(() async {
    final response = await _api.bookingDisputes(bookingId: bookingId);
    return response.data ?? const [];
  });

  static const _invalid = ApiFailure(
    kind: FailureKind.unknown,
    code: 'INVALID_RESPONSE',
  );
}

final reviewRepositoryProvider = Provider<ReviewRepository>(
  (ref) => ReviewRepository(ReviewDisputeApi(ref.watch(dioProvider))),
);
