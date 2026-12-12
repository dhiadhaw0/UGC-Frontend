import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for ProjectMeetingsApi
void main() {
  final instance = YougcApi().getProjectMeetingsApi();

  group(ProjectMeetingsApi, () {
    // Annule un rendez-vous (organisateur ou marque) ; les invités sont prévenus
    //
    //Future<MeetingView> cancelProjectMeeting(String bookingId, String meetingId) async
    test('test cancelProjectMeeting', () async {
      // TODO
    });

    // Planifie un rendez-vous (la marque est toujours invitée) ; sans lien fourni, une salle de visio est générée
    //
    //Future<MeetingView> createProjectMeeting(String bookingId, MeetingRequest meetingRequest) async
    test('test createProjectMeeting', () async {
      // TODO
    });

    // Mon agenda sur [from, to[ (62 jours au plus), tous projets confondus
    //
    //Future<List<CalendarItemView>> myCalendar(DateTime from, DateTime to, { int tzOffsetMinutes }) async
    test('test myCalendar', () async {
      // TODO
    });

    // Calendrier du projet sur [from, to[ (62 jours au plus) : rendez-vous, échéances de jalons et de tâches, tournage ; tzOffsetMinutes = décalage du fuseau de l'utilisateur par rapport à UTC
    //
    //Future<List<CalendarItemView>> projectCalendar(String bookingId, DateTime from, DateTime to, { int tzOffsetMinutes }) async
    test('test projectCalendar', () async {
      // TODO
    });

    // Le rendez-vous au format iCalendar (.ics), à ajouter à l'agenda du téléphone
    //
    //Future<String> projectMeetingIcs(String bookingId, String meetingId) async
    test('test projectMeetingIcs', () async {
      // TODO
    });

    // Rendez-vous du projet, par date (un créateur ne voit que ceux où il est invité)
    //
    //Future<List<MeetingView>> projectMeetings(String bookingId) async
    test('test projectMeetings', () async {
      // TODO
    });

    // Accepte ou refuse un rendez-vous auquel on est invité
    //
    //Future<MeetingView> respondToProjectMeeting(String bookingId, String meetingId, MeetingResponseRequest meetingResponseRequest) async
    test('test respondToProjectMeeting', () async {
      // TODO
    });

    // Modifie un rendez-vous (organisateur ou marque) ; un nouvel horaire redemande la réponse de chacun
    //
    //Future<MeetingView> updateProjectMeeting(String bookingId, String meetingId, MeetingRequest meetingRequest) async
    test('test updateProjectMeeting', () async {
      // TODO
    });

  });
}
