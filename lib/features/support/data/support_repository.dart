import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc_api/yougc_api.dart';

/// Support : tickets d'aide, médiation et fil de messages avec l'équipe
/// (`/support/tickets`, file de l'équipe `/admin/support/tickets`). L'état
/// d'un ticket (qui doit répondre, ouvert ou fermé) est celui du serveur.
class SupportRepository {
  new(this._api);

  final SupportApi _api;

  static const _invalid = ApiFailure(
    kind: FailureKind.unknown,
    code: 'INVALID_RESPONSE',
  );

  PageChunk<SupportTicketSummary> _chunk(
    PageResponseSupportTicketSummary? body,
    int page,
  ) {
    final b = body ?? (throw _invalid);
    return PageChunk(
      items: b.content ?? const [],
      page: b.page ?? page,
      totalPages: b.totalPages ?? 0,
      totalElements: b.totalElements ?? 0,
    );
  }

  Future<PageChunk<SupportTicketSummary>> mine(int page) => guardApi(() async {
    final r = await _api.mySupportTickets(page: page);
    return _chunk(r.data, page);
  });

  Future<PageChunk<SupportTicketSummary>> inbox(
    SupportStatus? status,
    int page,
  ) => guardApi(() async {
    final r = await _api.adminSupportTickets(status: status, page: page);
    return _chunk(r.data, page);
  });

  Future<SupportTicketDetail> ticket(String id) => guardApi(() async {
    final r = await _api.supportTicket(ticketId: id);
    return r.data ?? (throw _invalid);
  });

  Future<SupportTicketDetail> open(SupportTicketRequest request) =>
      guardApi(() async {
        final r = await _api.openSupportTicket(supportTicketRequest: request);
        return r.data ?? (throw _invalid);
      });

  Future<SupportTicketDetail> reply(String id, String body) =>
      guardApi(() async {
        final r = await _api.replyToSupportTicket(
          ticketId: id,
          supportReplyRequest: SupportReplyRequest(body: body),
        );
        return r.data ?? (throw _invalid);
      });

  Future<SupportTicketDetail> close(String id) => guardApi(() async {
    final r = await _api.closeSupportTicket(ticketId: id);
    return r.data ?? (throw _invalid);
  });

  Future<SupportTicketDetail> reopen(String id) => guardApi(() async {
    final r = await _api.reopenSupportTicket(ticketId: id);
    return r.data ?? (throw _invalid);
  });
}

final supportRepositoryProvider = Provider<SupportRepository>(
  (ref) => SupportRepository(SupportApi(ref.watch(dioProvider))),
);
