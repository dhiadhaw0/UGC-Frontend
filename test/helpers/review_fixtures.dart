import 'package:dio/dio.dart';

import 'agency_fixtures.dart';
import 'f2_fixtures.dart';
import 'fakes.dart';
import 'pump_yougc.dart';

/// Un avis public tel que le serveur le renvoie.
Map<String, Object?> publicReview({
  required String id,
  int rating = 5,
  String comment = 'Très pro',
  String reviewer = 'Marque Atlas',
  String? reply,
  bool canReply = false,
}) => {
  'id': id,
  'rating': rating,
  'comment': comment,
  'reviewerName': reviewer,
  'createdAt': '2026-11-02T10:00:00Z',
  'reply': ?reply,
  if (reply != null) 'repliedAt': '2026-11-03T10:00:00Z',
  'canReply': canReply,
};

/// Backend des avis publics : lecture paginée et réponse unique.
class FakeReviewBackend {
  new(this.server, {required this.reviews}) {
    server.on(
      'GET /api/v1/creators/c1/reviews',
      (r) => reviewsFailure ?? jsonResponse(200, _page(r)),
    );
    for (final review in reviews) {
      final id = review['id']! as String;
      server.on('POST /api/v1/reviews/$id/reply', (r) {
        final text = server.bodyOf(r)['reply']! as String;
        replies.add((id, text));
        if (replyFailure != null) return replyFailure!;
        final i = reviews.indexWhere((e) => e['id'] == id);
        reviews[i] = {
          ...reviews[i],
          'reply': text,
          'repliedAt': '2026-11-04T10:00:00Z',
          'canReply': false,
        };
        return jsonResponse(200, reviews[i]);
      });
    }
  }

  final FakeServer server;
  final List<Map<String, Object?>> reviews;
  final replies = <(String, String)>[];
  ResponseBody? reviewsFailure;
  ResponseBody? replyFailure;

  Map<String, Object?> _page(RequestOptions r) {
    final page = int.parse(r.uri.queryParameters['page'] ?? '0');
    const size = 2;
    final from = page * size;
    final end = (from + size).clamp(0, reviews.length);
    return pageJson(
      from >= reviews.length ? [] : reviews.sublist(from, end),
      page: page,
      total: reviews.length,
      size: size,
    );
  }
}

/// Une marque qui consulte le profil du créateur `c1`.
(FakeServer, FakeReviewBackend) brandReviews(List<Map<String, Object?>> list) {
  final (server, _) = brandAgency();
  return (server, FakeReviewBackend(server, reviews: list));
}
