import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/features/booking/data/booking_repository.dart';
import 'package:yougc/features/profile/application/profile_providers.dart';
import 'package:yougc_api/yougc_api.dart';

/// Une invitation en attente de ma réponse : la réservation et ma ligne
/// d'équipe.
class InvitationEntry {
  const new({required this.booking, required this.member});

  final BookingView booking;
  final BookingMemberView member;
}

/// Mes invitations en attente (créateur).
///
/// Le contrat n'a pas d'endpoint « invitations » : on lit les réservations
/// `PENDING` (`GET /bookings?status=PENDING`, celles où je suis membre) puis
/// le détail de chacune pour retrouver **ma** ligne `INVITED` (le résumé ne
/// porte pas les membres). Au plus 5 pages de 20 : au-delà, les plus
/// anciennes ne sont pas listées ici mais restent dans « Missions ».
final FutureProvider<List<InvitationEntry>> pendingInvitationsProvider =
    FutureProvider.autoDispose<List<InvitationEntry>>((ref) async {
      const maxPages = 5;
      final repository = ref.watch(bookingRepositoryProvider);
      final me = (await ref.watch(ownCreatorProfileProvider.future)).id;

      final ids = <String>[];
      for (var page = 0; page < maxPages; page++) {
        final chunk = await repository.list(
          status: BookingStatus.PENDING,
          page: page,
        );
        ids.addAll([
          for (final b in chunk.items)
            if (b.id != null) b.id!,
        ]);
        if (page + 1 >= chunk.totalPages) break;
      }

      final details = await Future.wait(ids.map(repository.get));
      final entries = <InvitationEntry>[];
      for (final booking in details) {
        for (final member in booking.members ?? const <BookingMemberView>[]) {
          if (member.creatorId == me &&
              member.inviteStatus == MemberInviteStatus.INVITED &&
              member.replacedByMemberId == null) {
            entries.add(InvitationEntry(booking: booking, member: member));
          }
        }
      }
      // Les plus urgentes d'abord (échéance de réponse).
      entries.sort((a, b) {
        final x = a.member.expiresAt;
        final y = b.member.expiresAt;
        if (x == null || y == null) return x == null ? (y == null ? 0 : 1) : -1;
        return x.compareTo(y);
      });
      return entries;
    });
