import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for PaymentApi
void main() {
  final instance = YougcApi().getPaymentApi();

  group(PaymentApi, () {
    // Crée le PaymentIntent Stripe (une fois tous les membres acceptés) et renvoie le client_secret — Idempotency-Key obligatoire
    //
    //Future<PayIntentView> pay1(String bookingId, { String idempotencyKey }) async
    test('test pay1', () async {
      // TODO
    });

    // Paiement du booking : statut, séquestre restant, parts (un créateur ne voit que la sienne)
    //
    //Future<PaymentView> payment1(String bookingId) async
    test('test payment1', () async {
      // TODO
    });

    // Remboursement total (sans montant) ou partiel de ce qui reste en séquestre — Idempotency-Key obligatoire
    //
    //Future<RefundView> refund(String bookingId, { String idempotencyKey, RefundRequest refundRequest }) async
    test('test refund', () async {
      // TODO
    });

  });
}
