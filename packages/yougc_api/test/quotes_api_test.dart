import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for QuotesApi
void main() {
  final instance = YougcApi().getQuotesApi();

  group(QuotesApi, () {
    // La marque accepte l'offre : crée la réservation directe (en-tête Idempotency-Key obligatoire)
    //
    //Future<QuoteView> acceptQuote(String id, { String idempotencyKey }) async
    test('test acceptQuote', () async {
      // TODO
    });

    // Le créateur décline la demande ou l'offre ; la marque décline l'offre reçue
    //
    //Future<QuoteView> declineQuote(String id) async
    test('test declineQuote', () async {
      // TODO
    });

    // Détail d'un devis (la marque et le créateur concernés)
    //
    //Future<QuoteView> getQuote(String id) async
    test('test getQuote', () async {
      // TODO
    });

    // Mes devis (marque : ceux que j'ai demandés ; créateur : ceux que j'ai reçus)
    //
    //Future<PageResponseQuoteView> listQuotes({ QuoteStatus status, int page, int size, List<String> sort }) async
    test('test listQuotes', () async {
      // TODO
    });

    // Le créateur chiffre sa réponse (prix, délai, validité), ou la révise après discussion
    //
    //Future<QuoteView> offerQuote(String id, QuoteOfferRequest quoteOfferRequest) async
    test('test offerQuote', () async {
      // TODO
    });

    // Demande un devis à un créateur vérifié : une conversation s'ouvre pour négocier
    //
    //Future<QuoteView> requestQuote(QuoteRequest quoteRequest) async
    test('test requestQuote', () async {
      // TODO
    });

    // La marque retire sa demande
    //
    //Future<QuoteView> withdrawQuote(String id) async
    test('test withdrawQuote', () async {
      // TODO
    });

  });
}
