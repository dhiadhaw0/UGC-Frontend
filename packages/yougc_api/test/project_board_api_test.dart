import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for ProjectBoardApi
void main() {
  final instance = YougcApi().getProjectBoardApi();

  group(ProjectBoardApi, () {
    // La marque approuve un jalon soumis : il est ensuite verrouillé
    //
    //Future<MilestoneView> approveMilestone(String bookingId, String milestoneId, { MilestoneNoteRequest milestoneNoteRequest }) async
    test('test approveMilestone', () async {
      // TODO
    });

    // Ajoute un commentaire au fil d'un jalon
    //
    //Future<MilestoneEventView> commentMilestone(String bookingId, String milestoneId, MilestoneRequiredNoteRequest milestoneRequiredNoteRequest) async
    test('test commentMilestone', () async {
      // TODO
    });

    // Crée un jalon (marque ; 30 au plus ; 409 PROJECT_CLOSED si la réservation est close)
    //
    //Future<MilestoneView> createMilestone(String bookingId, MilestoneRequest milestoneRequest) async
    test('test createMilestone', () async {
      // TODO
    });

    // Crée une tâche (la marque l'assigne à un membre de l'équipe ; un créateur ne crée que les siennes ; 200 au plus)
    //
    //Future<ProjectTaskView> createProjectTask(String bookingId, ProjectTaskRequest projectTaskRequest) async
    test('test createProjectTask', () async {
      // TODO
    });

    // Supprime un jalon non approuvé (ses tâches restent, détachées)
    //
    //Future deleteMilestone(String bookingId, String milestoneId) async
    test('test deleteMilestone', () async {
      // TODO
    });

    // Supprime une tâche (marque, ou créateur qui l'a créée)
    //
    //Future deleteProjectTask(String bookingId, String taskId) async
    test('test deleteProjectTask', () async {
      // TODO
    });

    // Fil de validation d'un jalon : soumissions, décisions et commentaires, dans l'ordre
    //
    //Future<List<MilestoneEventView>> milestoneEvents(String bookingId, String milestoneId) async
    test('test milestoneEvents', () async {
      // TODO
    });

    // Tableau de projet : jalons, tâches et si la réservation est encore modifiable (404 pour un tiers)
    //
    //Future<ProjectBoardView> projectBoard(String bookingId) async
    test('test projectBoard', () async {
      // TODO
    });

    // La marque demande des changements sur un jalon soumis (message obligatoire)
    //
    //Future<MilestoneView> requestMilestoneChanges(String bookingId, String milestoneId, MilestoneRequiredNoteRequest milestoneRequiredNoteRequest) async
    test('test requestMilestoneChanges', () async {
      // TODO
    });

    // Change l'état d'une tâche (marque, ou créateur à qui elle est assignée)
    //
    //Future<ProjectTaskView> setProjectTaskStatus(String bookingId, String taskId, ProjectTaskStatusRequest projectTaskStatusRequest) async
    test('test setProjectTaskStatus', () async {
      // TODO
    });

    // Démarre un jalon prévu (PLANNED → IN_PROGRESS)
    //
    //Future<MilestoneView> startMilestone(String bookingId, String milestoneId) async
    test('test startMilestone', () async {
      // TODO
    });

    // Un créateur de l'équipe soumet le jalon à la marque (message facultatif)
    //
    //Future<MilestoneView> submitMilestone(String bookingId, String milestoneId, { MilestoneNoteRequest milestoneNoteRequest }) async
    test('test submitMilestone', () async {
      // TODO
    });

    // Modifie un jalon (marque ; 409 MILESTONE_LOCKED une fois approuvé)
    //
    //Future<MilestoneView> updateMilestone(String bookingId, String milestoneId, MilestoneRequest milestoneRequest) async
    test('test updateMilestone', () async {
      // TODO
    });

    // Modifie une tâche (marque)
    //
    //Future<ProjectTaskView> updateProjectTask(String bookingId, String taskId, ProjectTaskRequest projectTaskRequest) async
    test('test updateProjectTask', () async {
      // TODO
    });

  });
}
