import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for ReviewDisputeApi
void main() {
  final instance = YougcApi().getReviewDisputeApi();

  group(ReviewDisputeApi, () {
    // Litiges de ce booking, du plus récent au plus ancien (marque, créateurs de l'équipe, admin)
    //
    //Future<List<DisputeView>> bookingDisputes(String bookingId) async
    test('test bookingDisputes', () async {
      // TODO
    });

    // Avis de ce booking écrits ou reçus par l'appelant (l'admin voit tout)
    //
    //Future<List<ReviewView>> bookingReviews(String bookingId) async
    test('test bookingReviews', () async {
      // TODO
    });

    // Ouvre un litige (depuis IN_PROGRESS ou DELIVERED) : le booking passe DISPUTED et les fonds sont gelés
    //
    //Future<DisputeView> openDispute(String bookingId, OpenDisputeRequest openDisputeRequest) async
    test('test openDispute', () async {
      // TODO
    });

    // Avis après COMPLETED : la marque note un créateur (creatorId), un créateur note la marque
    //
    //Future<ReviewView> review(String bookingId, ReviewRequest reviewRequest) async
    test('test review', () async {
      // TODO
    });

  });
}
