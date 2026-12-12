import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/async/action_state.dart';
import 'package:yougc/core/storage/file_save_service.dart';
import 'package:yougc/features/meetings/data/meetings_repository.dart';
import 'package:yougc_api/yougc_api.dart';

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore_for_file: specify_nonobvious_property_types

/// Rendez-vous d'un projet (un créateur ne voit que ceux où il est invité).
final meetingsProvider = FutureProvider.autoDispose
    .family<List<MeetingView>, String>(
      (ref, bookingId) => ref.watch(meetingsRepositoryProvider).list(bookingId),
    );

/// Fenêtre d'un calendrier : un projet (`bookingId`) ou tous (`null`).
typedef CalendarWindow = ({String? bookingId, DateTime from, DateTime to});

final calendarProvider = FutureProvider.autoDispose
    .family<List<CalendarItemView>, CalendarWindow>(
      (ref, w) => ref
          .watch(meetingsRepositoryProvider)
          .calendar(from: w.from, to: w.to, bookingId: w.bookingId),
    );

/// Actions sur les rendez-vous. Après **chaque** action, réussie ou refusée, on
/// relit le serveur : il tranche (horaires, invités, rappels).
class MeetingActions extends ActionNotifier {
  Future<bool> _act(Future<void> Function(MeetingsRepository r) call) =>
      run(() async {
        try {
          await call(ref.read(meetingsRepositoryProvider));
        } finally {
          ref
            ..invalidate(meetingsProvider)
            ..invalidate(calendarProvider);
        }
      });

  /// Remet l'état à zéro à l'ouverture d'un écran (état partagé).
  void reset() => state = const ActionState();

  Future<bool> create(String bookingId, MeetingRequest request) =>
      _act((r) => r.create(bookingId, request));

  Future<bool> update(
    String bookingId,
    String meetingId,
    MeetingRequest request,
  ) => _act((r) => r.update(bookingId, meetingId, request));

  Future<bool> cancel(String bookingId, String meetingId) =>
      _act((r) => r.cancel(bookingId, meetingId));

  Future<bool> respond(
    String bookingId,
    String meetingId, {
    required bool accept,
  }) => _act((r) => r.respond(bookingId, meetingId, accept: accept));

  /// Télécharge le fichier d'agenda puis propose de l'enregistrer. `true` si
  /// enregistré, `false` si l'utilisateur annule (ni succès ni échec affiché).
  Future<bool> saveIcs(String bookingId, String meetingId) async {
    var saved = false;
    await run(() async {
      final bytes = await ref
          .read(meetingsRepositoryProvider)
          .ics(bookingId, meetingId);
      saved = await ref
          .read(fileSaveServiceProvider)
          .save(
            fileName: 'rendez-vous.ics',
            bytes: bytes,
            mimeType: 'text/calendar',
          );
    });
    return saved;
  }
}

final NotifierProvider<MeetingActions, ActionState> meetingActionsProvider =
    NotifierProvider.autoDispose<MeetingActions, ActionState>(
      MeetingActions.new,
    );
