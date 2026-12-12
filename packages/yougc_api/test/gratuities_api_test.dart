import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for GratuitiesApi
void main() {
  final instance = YougcApi().getGratuitiesApi();

  group(GratuitiesApi, () {
    // Les pourboires et bonus d'une réservation (la marque les voit tous, un créateur seulement les siens)
    //
    //Future<List<GratuityView>> bookingGratuities(String bookingId) async
    test('test bookingGratuities', () async {
      // TODO
    });

    // Un pourboire ou un bonus : statut du paiement (PAID quand il est versé) ; 404 pour un tiers
    //
    //Future<GratuityView> gratuity(String gratuityId) async
    test('test gratuity', () async {
      // TODO
    });

    // Crée un pourboire ou un bonus pour un créateur d'une réservation terminée et renvoie le client_secret — Idempotency-Key obligatoire
    //
    //Future<GratuityPayView> payGratuity(String bookingId, GratuityCreateRequest gratuityCreateRequest, { String idempotencyKey }) async
    test('test payGratuity', () async {
      // TODO
    });

  });
}
