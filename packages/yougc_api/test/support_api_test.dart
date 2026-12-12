import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for SupportApi
void main() {
  final instance = YougcApi().getSupportApi();

  group(SupportApi, () {
    // File de l'équipe : les tickets en attente de réponse d'abord (filtrables par état et sujet)
    //
    //Future<PageResponseSupportTicketSummary> adminSupportTickets({ SupportStatus status, SupportCategory category, int page, int size, List<String> sort }) async
    test('test adminSupportTickets', () async {
      // TODO
    });

    // Ferme le ticket (le demandeur ou l'équipe)
    //
    //Future<SupportTicketDetail> closeSupportTicket(String ticketId) async
    test('test closeSupportTicket', () async {
      // TODO
    });

    // Mes tickets, du plus récemment actif au plus ancien
    //
    //Future<PageResponseSupportTicketSummary> mySupportTickets({ SupportStatus status, int page, int size, List<String> sort }) async
    test('test mySupportTickets', () async {
      // TODO
    });

    // Ouvre un ticket (une médiation exige une réservation dont on est participant ; 5 tickets ouverts au plus)
    //
    //Future<SupportTicketDetail> openSupportTicket(SupportTicketRequest supportTicketRequest) async
    test('test openSupportTicket', () async {
      // TODO
    });

    // Rouvre mon ticket fermé
    //
    //Future<SupportTicketDetail> reopenSupportTicket(String ticketId) async
    test('test reopenSupportTicket', () async {
      // TODO
    });

    // Écrit dans le ticket (un message de l'équipe notifie le demandeur ; 409 SUPPORT_TICKET_CLOSED si fermé)
    //
    //Future<SupportTicketDetail> replyToSupportTicket(String ticketId, SupportReplyRequest supportReplyRequest) async
    test('test replyToSupportTicket', () async {
      // TODO
    });

    // Un ticket et son fil de messages (le mien, ou n'importe lequel pour l'équipe)
    //
    //Future<SupportTicketDetail> supportTicket(String ticketId) async
    test('test supportTicket', () async {
      // TODO
    });

  });
}
