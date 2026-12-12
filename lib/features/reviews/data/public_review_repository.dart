import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc_api/yougc_api.dart';

/// Avis publics d'un créateur ou d'une marque, et réponse de la personne
/// évaluée (`/creators/{id}/reviews`, `/brands/{id}/reviews`,
/// `/reviews/{id}/reply`). Le serveur décide qui peut répondre (`canReply`).
class PublicReviewRepository {
  new(this._api);

  final PublicReviewsApi _api;

  static const _invalid = ApiFailure(
    kind: FailureKind.unknown,
    code: 'INVALID_RESPONSE',
  );

  PageChunk<PublicReviewView> _chunk(
    PageResponsePublicReviewView b,
    int page,
  ) => PageChunk(
    items: b.content ?? const [],
    page: b.page ?? page,
    totalPages: b.totalPages ?? 0,
    totalElements: b.totalElements ?? 0,
  );

  Future<PageChunk<PublicReviewView>> ofCreator(String creatorId, int page) =>
      guardApi(() async {
        final r = await _api.creatorReviews(creatorId: creatorId, page: page);
        return _chunk(r.data ?? (throw _invalid), page);
      });

  Future<PageChunk<PublicReviewView>> ofBrand(String brandId, int page) =>
      guardApi(() async {
        final r = await _api.brandReviews(brandId: brandId, page: page);
        return _chunk(r.data ?? (throw _invalid), page);
      });

  Future<void> reply(String reviewId, String text) => guardApi(
    () => _api.replyToReview(
      reviewId: reviewId,
      reviewReplyRequest: ReviewReplyRequest(reply: text),
    ),
  );
}

final publicReviewRepositoryProvider = Provider<PublicReviewRepository>(
  (ref) => PublicReviewRepository(PublicReviewsApi(ref.watch(dioProvider))),
);
