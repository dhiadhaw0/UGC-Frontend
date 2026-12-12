import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for PublicReviewsApi
void main() {
  final instance = YougcApi().getPublicReviewsApi();

  group(PublicReviewsApi, () {
    // Avis reçus par une marque (donnés par les créateurs), du plus récent au plus ancien, avec sa réponse
    //
    //Future<PageResponsePublicReviewView> brandReviews(String brandId, { int page, int size, List<String> sort }) async
    test('test brandReviews', () async {
      // TODO
    });

    // Avis reçus par un créateur (profil visible seulement), du plus récent au plus ancien, avec sa réponse
    //
    //Future<PageResponsePublicReviewView> creatorReviews(String creatorId, { int page, int size, List<String> sort }) async
    test('test creatorReviews', () async {
      // TODO
    });

    // Répond une fois à un avis reçu (créateur ou marque évalué ; 409 REVIEW_ALREADY_REPLIED ensuite)
    //
    //Future<PublicReviewView> replyToReview(String reviewId, ReviewReplyRequest reviewReplyRequest) async
    test('test replyToReview', () async {
      // TODO
    });

  });
}
