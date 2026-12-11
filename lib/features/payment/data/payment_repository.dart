import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc_api/yougc_api.dart';

/// Paiement d'une réservation (`/bookings/{id}/pay`, `/payment`) et compte de
/// paiement du créateur (`/creators/me/payout-account`).
///
/// L'app ne calcule rien : montants, frais, séquestre et parts viennent du
/// serveur.
class PaymentRepository {
  new(this._payments, this._payouts);

  final PaymentApi _payments;
  final PayoutAccountApi _payouts;

  /// `POST /bookings/{id}/pay` : crée (ou retrouve) le PaymentIntent et renvoie
  /// son `clientSecret`. [idempotencyKey] est **obligatoire** : même clé, même
  /// réponse rejouée. Sur un paiement encore `PENDING`, le serveur renvoie le
  /// même `clientSecret` (reprise sûre).
  Future<PayIntentView> startPayment(
    String bookingId, {
    required String idempotencyKey,
  }) => guardApi(() async {
    final response = await _payments.pay1(
      bookingId: bookingId,
      idempotencyKey: idempotencyKey,
    );
    return response.data ?? (throw _invalid);
  });

  /// `GET /bookings/{id}/payment` ; `null` s'il n'existe pas encore de
  /// paiement (404). Un créateur ne reçoit que sa propre part.
  Future<PaymentView?> payment(String bookingId) async {
    try {
      return await guardApi(() async {
        final response = await _payments.payment1(bookingId: bookingId);
        return response.data;
      });
    } on ApiFailure catch (failure) {
      if (failure.status == 404) return null;
      rethrow;
    }
  }

  /// `GET /creators/me/payout-account` (état rafraîchi depuis Stripe).
  Future<PayoutAccountView> payoutStatus() => guardApi(() async {
    final response = await _payouts.status();
    return response.data ?? (throw _invalid);
  });

  /// `POST /creators/me/payout-account` : lien d'onboarding Stripe Connect.
  Future<OnboardingLinkView> startOnboarding() => guardApi(() async {
    final response = await _payouts.startOnboarding();
    return response.data ?? (throw _invalid);
  });

  static const _invalid = ApiFailure(
    kind: FailureKind.unknown,
    code: 'INVALID_RESPONSE',
  );
}

final paymentRepositoryProvider = Provider<PaymentRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return PaymentRepository(PaymentApi(dio), PayoutAccountApi(dio));
});

/// Paiement d'une réservation (`null` : aucun paiement). Relu après chaque
/// action ; oublié à la déconnexion.
// Le type d'un provider `family` n'est pas exporté : on le laisse inféré.
// ignore: specify_nonobvious_property_types
final bookingPaymentProvider = FutureProvider.autoDispose
    .family<PaymentView?, String>(
      (ref, bookingId) =>
          ref.watch(paymentRepositoryProvider).payment(bookingId),
    );

/// Compte de paiement du créateur connecté.
final FutureProvider<PayoutAccountView> payoutAccountProvider =
    FutureProvider.autoDispose<PayoutAccountView>(
      (ref) => ref.watch(paymentRepositoryProvider).payoutStatus(),
    );
