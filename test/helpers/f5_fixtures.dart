import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:yougc/core/payments/payment_sheet_service.dart';
import 'package:yougc/features/payment/application/pay_controller.dart';
import 'package:yougc/features/payment/presentation/payout_page.dart';

import 'f4_fixtures.dart';
import 'fakes.dart';

/// Feuille de paiement factice : le test choisit l'issue.
class FakePaymentSheet implements PaymentSheetService {
  @override
  bool isSupported = true;

  /// Issues successives (la dernière est répétée).
  final List<PaymentSheetOutcome> outcomes = [PaymentSheetOutcome.completed];
  final List<String> secrets = [];

  @override
  Future<PaymentSheetOutcome> present({required String clientSecret}) async {
    secrets.add(clientSecret);
    return outcomes.length > 1 ? outcomes.removeAt(0) : outcomes.first;
  }
}

class FakeLauncher implements ExternalLauncher {
  final List<Uri> opened = [];
  bool result = true;

  @override
  Future<bool> open(Uri url) async {
    opened.add(url);
    return result;
  }
}

/// Attente de confirmation très courte dans les tests.
const fastPolling = PayPolling(
  interval: Duration(milliseconds: 1),
  timeout: Duration(milliseconds: 400),
);

List<Override> f5Overrides(
  FakePaymentSheet sheet, [
  FakeLauncher? launcher,
]) => [
  paymentSheetServiceProvider.overrideWithValue(sheet),
  payPollingProvider.overrideWithValue(fastPolling),
  if (launcher != null) externalLauncherProvider.overrideWithValue(launcher),
];

Map<String, Object?> splitJson(
  String id, {
  String creatorId = 'c1',
  Object? amount = 720,
  String status = 'PENDING',
  String? releasedAt,
}) => {
  'id': id,
  'creatorId': creatorId,
  'bookingMemberId': 'm1',
  'amount': amount,
  'platformFee': 80,
  'status': status,
  'releasedAt': releasedAt,
};

Map<String, Object?> paymentJson(
  String status, {
  Object? amount = 2400,
  Object? fee = 240,
  Object? escrow = 2400,
  List<Map<String, Object?>>? splits,
  List<Map<String, Object?>> refunds = const [],
}) => {
  'id': 'pay1',
  'bookingId': 'bk1',
  'amount': amount,
  'platformFee': fee,
  'currency': 'EUR',
  'status': status,
  'paidAt': status == 'PENDING' ? null : '2026-12-02T10:00:00Z',
  'escrowBalance': escrow,
  'splits': splits ?? [splitJson('s1')],
  'refunds': refunds,
};

/// Paiement, compte de paiement et réservation d'un backend F4 : un seul
/// booking `bk1`.
class FakePaymentBackend {
  new(this.f4) {
    f4.server
      ..on('POST /api/v1/bookings/bk1/pay', _pay)
      ..on('GET /api/v1/bookings/bk1/payment', _payment)
      ..on('GET /api/v1/creators/me/payout-account', (_) {
        return jsonResponse(200, payout);
      })
      ..on('POST /api/v1/creators/me/payout-account', (_) {
        onboardings++;
        return jsonResponse(200, {
          'url': 'https://connect.test/onboarding',
          'expiresAt': '2026-12-08T12:00:00Z',
          'account': payout,
        });
      });
  }

  final FakeF4Backend f4;

  /// Réponses successives de `GET /payment` (la dernière est répétée) ;
  /// `null` = 404 (aucun paiement).
  final List<Map<String, Object?>?> paymentSeq = [null];

  /// Réponses successives de `POST /pay` (vide : intent `PENDING`).
  final List<FutureOr<ResponseBody> Function(RequestOptions)> payBehavior = [];

  final List<String> payKeys = [];
  int paymentReads = 0;
  int onboardings = 0;

  Map<String, Object?> payout = {
    'onboardingStatus': 'NOT_STARTED',
    'chargesEnabled': false,
    'payoutsEnabled': false,
    'detailsSubmitted': false,
  };

  FutureOr<ResponseBody> _pay(RequestOptions r) {
    payKeys.add(
      (r.headers['Idempotency-Key'] ?? r.headers['idempotency-key'] ?? '')
          as String,
    );
    if (payBehavior.isNotEmpty) return payBehavior.removeAt(0)(r);
    return jsonResponse(200, {
      'paymentId': 'pay1',
      'paymentIntentId': 'pi_1',
      'clientSecret': 'pi_1_secret_x',
      'amount': 2400,
      'currency': 'EUR',
      'status': 'PENDING',
    });
  }

  ResponseBody _payment(RequestOptions r) {
    paymentReads++;
    final current = paymentSeq.length > 1
        ? paymentSeq.removeAt(0)
        : paymentSeq.first;
    if (current == null) return problem(404, 'NO_PAYMENT');
    // Le webhook confirme la réservation en même temps que le séquestre.
    if (current['status'] == 'ESCROWED') {
      f4.bookings['bk1']?['status'] = 'CONFIRMED';
    }
    return jsonResponse(200, current);
  }
}
