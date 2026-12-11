import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for BookingApi
void main() {
  final instance = YougcApi().getBookingApi();

  group(BookingApi, () {
    // Le créateur invité accepte son invitation
    //
    //Future<BookingView> accept1(String id, String memberId) async
    test('test accept1', () async {
      // TODO
    });

    // Annule le booking (depuis PENDING ou CONFIRMED)
    //
    //Future<BookingView> cancel1(String id, { CancelBookingRequest cancelBookingRequest }) async
    test('test cancel1', () async {
      // TODO
    });

    // Crée le booking d'une équipe ou d'une proposition de campagne choisie (en-tête Idempotency-Key obligatoire)
    //
    //Future<BookingView> create2(CreateBookingRequest createBookingRequest, { String idempotencyKey }) async
    test('test create2', () async {
      // TODO
    });

    // Le créateur invité refuse : un remplaçant (même rôle, même palier) est cherché
    //
    //Future<BookingView> decline1(String id, String memberId) async
    test('test decline1', () async {
      // TODO
    });

    // Détail d'un booking (le créateur ne voit que son propre tarif)
    //
    //Future<BookingView> get2(String id) async
    test('test get2', () async {
      // TODO
    });

    // Historique des changements de statut
    //
    //Future<List<StatusHistoryView>> history2(String id) async
    test('test history2', () async {
      // TODO
    });

    // Mes bookings (marque : les siens ; créateur : ceux où il est membre ; admin : tous) — paginés
    //
    //Future<PageResponseBookingSummaryView> list2({ BookingStatus status, int page, int size, List<String> sort }) async
    test('test list2', () async {
      // TODO
    });

  });
}
