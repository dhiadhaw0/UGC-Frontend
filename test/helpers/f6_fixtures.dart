import 'dart:async';

import 'package:dio/dio.dart';

import 'f4_fixtures.dart';
import 'fakes.dart';

/// Identifiant du profil créateur de la session de test (cf. `serverFor`).
const myCreatorId = 'c1';

Map<String, Object?> fileJson(
  String id, {
  String type = 'FINAL',
  String media = 'IMAGE',
  String scan = 'CLEAN',
  bool withUrl = true,
}) => {
  'id': id,
  'fileUrl': scan == 'CLEAN' && withUrl ? 'https://files.test/$id' : null,
  'fileType': type,
  'mediaType': media,
  'sizeBytes': 2048,
  'uploadedAt': '2026-12-04T10:00:00Z',
  'scanStatus': scan,
};

Map<String, Object?> deliveryJson(
  String id, {
  String creatorId = 'c1',
  String status = 'UNDER_REVIEW',
  int revisions = 0,
  int max = 2,
  String? comment,
  List<Map<String, Object?>>? files,
}) => {
  'id': id,
  'bookingId': 'bk1',
  'creatorId': creatorId,
  'status': status,
  'submittedAt': status == 'PENDING' ? null : '2026-12-04T10:00:00Z',
  'reviewComment': comment,
  'revisionCount': revisions,
  'maxRevisions': max,
  'files': files ?? (status == 'PENDING' ? <Object?>[] : [fileJson('f$id')]),
};

/// Livraison, avis et litige d'un booking `bk1` (par-dessus [FakeF4Backend]).
class FakeDeliveryBackend {
  new(this.f4, this.deliveries) {
    f4.server
      ..on('GET /api/v1/bookings/bk1/deliveries', (_) {
        return jsonResponse(200, deliveries);
      })
      ..on('POST /api/v1/bookings/bk1/uploads/presign', (r) {
        presigns++;
        presignBodies.add(f4.server.bodyOf(r));
        final key = 'bookings/bk1/$myCreatorId/file$presigns.png';
        return jsonResponse(200, {
          'uploadUrl': 'https://storage.test/yougc/$key?sig=$presigns',
          'method': 'PUT',
          'headers': {'Content-Type': 'image/png'},
          'storageKey': key,
          'expiresAt': '2026-12-04T11:00:00Z',
        });
      })
      ..on('PUT https://storage.test/yougc/bookings/bk1/*', (r) {
        puts.add(r);
        return putFailure ?? jsonResponse(200, null);
      })
      ..on('POST /api/v1/bookings/bk1/deliveries', _submit)
      ..on('POST /api/v1/bookings/bk1/reviews', (r) {
        reviews.add(f4.server.bodyOf(r));
        if (reviewFailure != null) return reviewFailure!;
        return jsonResponse(201, {
          'id': 'rv${reviews.length}',
          'bookingId': 'bk1',
          'rating': f4.server.bodyOf(r)['rating'],
        });
      })
      ..on('POST /api/v1/bookings/bk1/disputes', (r) {
        disputes.add(f4.server.bodyOf(r));
        if (disputeFailure != null) return disputeFailure!;
        f4.bookings['bk1']!['status'] = 'DISPUTED';
        final dispute = {
          'id': 'dp1',
          'bookingId': 'bk1',
          'status': 'OPEN',
          'reason': f4.server.bodyOf(r)['reason'],
          'createdAt': '2026-12-05T09:00:00Z',
        };
        disputeViews.insert(0, dispute);
        return jsonResponse(201, dispute);
      })
      ..on('GET /api/v1/bookings/bk1/reviews', (_) {
        reviewReads++;
        return jsonResponse(200, reviewViews);
      })
      ..on('GET /api/v1/bookings/bk1/disputes', (_) {
        disputeReads++;
        return jsonResponse(200, disputeViews);
      });
    for (final d in deliveries) {
      final id = d['id']! as String;
      f4.server
        ..on('POST /api/v1/deliveries/$id/approve', (_) => _approve(d))
        ..on('POST /api/v1/deliveries/$id/request-revision', (r) {
          return _revise(d, f4.server.bodyOf(r));
        });
    }
  }

  final FakeF4Backend f4;
  final List<Map<String, Object?>> deliveries;

  int presigns = 0;
  final List<Map<String, dynamic>> presignBodies = [];
  final List<RequestOptions> puts = [];
  final List<Map<String, dynamic>> submits = [];
  final List<String> approvals = [];
  final List<Map<String, dynamic>> revisions = [];
  final List<Map<String, dynamic>> reviews = [];

  /// Avis relus par `GET /bookings/bk1/reviews` (écrits ou reçus par l'appelant).
  final List<Map<String, Object?>> reviewViews = [];
  int reviewReads = 0;

  /// Litiges relus par `GET /bookings/bk1/disputes` (le plus récent d'abord).
  final List<Map<String, Object?>> disputeViews = [];
  int disputeReads = 0;
  final List<Map<String, dynamic>> disputes = [];

  // ----- pannes à injecter
  ResponseBody? putFailure;
  ResponseBody? approveFailure;
  ResponseBody? submitFailure;
  ResponseBody? reviewFailure;
  ResponseBody? disputeFailure;

  Map<String, Object?> get booking => f4.bookings['bk1']!;

  FutureOr<ResponseBody> _submit(RequestOptions r) {
    final body = f4.server.bodyOf(r);
    submits.add(body);
    final failure = submitFailure;
    if (failure != null) return failure;
    final mine = deliveries.firstWhere((d) => d['creatorId'] == myCreatorId);
    mine['status'] = 'UNDER_REVIEW';
    mine['submittedAt'] = '2026-12-04T10:00:00Z';
    mine['files'] = [
      for (final f in (body['files'] as List).cast<Map<String, dynamic>>())
        fileJson(
          'sub${f['storageKey']}',
          type: f['fileType'] as String,
          scan: 'PENDING',
        ),
    ];
    booking['status'] = deliveries.every((d) => d['status'] != 'PENDING')
        ? 'DELIVERED'
        : 'IN_PROGRESS';
    return jsonResponse(201, mine);
  }

  ResponseBody _approve(Map<String, Object?> d) {
    approvals.add(d['id']! as String);
    final failure = approveFailure;
    if (failure != null) return failure;
    d['status'] = 'APPROVED';
    if (deliveries.every((x) => x['status'] == 'APPROVED')) {
      booking['status'] = 'COMPLETED';
    }
    return jsonResponse(200, d);
  }

  ResponseBody _revise(Map<String, Object?> d, Map<String, dynamic> body) {
    revisions.add({'id': d['id'], ...body});
    final used = d['revisionCount']! as int;
    if (used >= (d['maxRevisions']! as int)) {
      return problem(422, 'REVISION_LIMIT_REACHED');
    }
    d['status'] = 'REVISION_REQUESTED';
    d['revisionCount'] = used + 1;
    d['reviewComment'] = body['comment'];
    return jsonResponse(200, d);
  }
}
