import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc_api/yougc_api.dart';

/// Rendez-vous d'un projet et calendrier (`/bookings/{id}/project/meetings`,
/// `/bookings/{id}/project/calendar`, `/calendar`). Le serveur décide des
/// invités, des réponses et des rappels.
class MeetingsRepository {
  new(this._api, this._dio);

  final ProjectMeetingsApi _api;
  final Dio _dio;

  static const _invalid = ApiFailure(
    kind: FailureKind.unknown,
    code: 'INVALID_RESPONSE',
  );

  Future<List<MeetingView>> list(String bookingId) => guardApi(() async {
    final r = await _api.projectMeetings(bookingId: bookingId);
    return r.data ?? (throw _invalid);
  });

  Future<void> create(String bookingId, MeetingRequest request) => guardApi(
    () => _api.createProjectMeeting(
      bookingId: bookingId,
      meetingRequest: request,
    ),
  );

  Future<void> update(
    String bookingId,
    String meetingId,
    MeetingRequest request,
  ) => guardApi(
    () => _api.updateProjectMeeting(
      bookingId: bookingId,
      meetingId: meetingId,
      meetingRequest: request,
    ),
  );

  Future<void> cancel(String bookingId, String meetingId) => guardApi(
    () => _api.cancelProjectMeeting(bookingId: bookingId, meetingId: meetingId),
  );

  Future<void> respond(
    String bookingId,
    String meetingId, {
    required bool accept,
  }) => guardApi(
    () => _api.respondToProjectMeeting(
      bookingId: bookingId,
      meetingId: meetingId,
      meetingResponseRequest: MeetingResponseRequest(accept: accept),
    ),
  );

  /// Calendrier du projet (`bookingId` renseigné) ou de l'utilisateur, sur
  /// `[from, to[`.
  Future<List<CalendarItemView>> calendar({
    required DateTime from,
    required DateTime to,
    String? bookingId,
  }) => guardApi(() async {
    // Le serveur compte les jours en UTC : on lui donne le décalage de
    // l'appareil pour que « mardi » soit le mardi de l'utilisateur.
    final offset = from.timeZoneOffset.inMinutes;
    final r = bookingId == null
        ? await _api.myCalendar(from: from, to: to, tzOffsetMinutes: offset)
        : await _api.projectCalendar(
            bookingId: bookingId,
            from: from,
            to: to,
            tzOffsetMinutes: offset,
          );
    return r.data ?? (throw _invalid);
  });

  /// `GET …/ics` : octets du fichier d'agenda.
  ///
  /// Exception assumée au client généré (il décode en texte) : on lit les
  /// octets bruts pour garder l'encodage UTF-8 tel quel.
  Future<Uint8List> ics(String bookingId, String meetingId) =>
      guardApi(() async {
        final response = await _dio.get<List<int>>(
          '/api/v1/bookings/$bookingId/project/meetings/$meetingId/ics',
          options: Options(responseType: ResponseType.bytes),
        );
        return Uint8List.fromList(response.data ?? (throw _invalid));
      });
}

final meetingsRepositoryProvider = Provider<MeetingsRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return MeetingsRepository(ProjectMeetingsApi(dio), dio);
});
