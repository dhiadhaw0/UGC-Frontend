import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc_api/yougc_api.dart';

/// Tableau de projet d'une réservation (`/bookings/{id}/project/…`). Le serveur
/// décide qui peut faire quoi et si le tableau est encore modifiable.
class ProjectRepository {
  new(this._api);

  final ProjectBoardApi _api;

  static const _invalid = ApiFailure(
    kind: FailureKind.unknown,
    code: 'INVALID_RESPONSE',
  );

  Future<ProjectBoardView> board(String bookingId) => guardApi(() async {
    final r = await _api.projectBoard(bookingId: bookingId);
    return r.data ?? (throw _invalid);
  });

  Future<List<MilestoneEventView>> events(
    String bookingId,
    String milestoneId,
  ) => guardApi(() async {
    final r = await _api.milestoneEvents(
      bookingId: bookingId,
      milestoneId: milestoneId,
    );
    return r.data ?? (throw _invalid);
  });

  Future<void> createMilestone(String bookingId, MilestoneRequest request) =>
      guardApi(
        () => _api.createMilestone(
          bookingId: bookingId,
          milestoneRequest: request,
        ),
      );

  Future<void> updateMilestone(
    String bookingId,
    String milestoneId,
    MilestoneRequest request,
  ) => guardApi(
    () => _api.updateMilestone(
      bookingId: bookingId,
      milestoneId: milestoneId,
      milestoneRequest: request,
    ),
  );

  Future<void> deleteMilestone(String bookingId, String milestoneId) =>
      guardApi(
        () => _api.deleteMilestone(
          bookingId: bookingId,
          milestoneId: milestoneId,
        ),
      );

  Future<void> startMilestone(String bookingId, String milestoneId) => guardApi(
    () => _api.startMilestone(bookingId: bookingId, milestoneId: milestoneId),
  );

  Future<void> submitMilestone(
    String bookingId,
    String milestoneId,
    String? message,
  ) => guardApi(
    () => _api.submitMilestone(
      bookingId: bookingId,
      milestoneId: milestoneId,
      milestoneNoteRequest: MilestoneNoteRequest(message: message),
    ),
  );

  Future<void> approveMilestone(
    String bookingId,
    String milestoneId,
    String? message,
  ) => guardApi(
    () => _api.approveMilestone(
      bookingId: bookingId,
      milestoneId: milestoneId,
      milestoneNoteRequest: MilestoneNoteRequest(message: message),
    ),
  );

  Future<void> requestChanges(
    String bookingId,
    String milestoneId,
    String message,
  ) => guardApi(
    () => _api.requestMilestoneChanges(
      bookingId: bookingId,
      milestoneId: milestoneId,
      milestoneRequiredNoteRequest: MilestoneRequiredNoteRequest(
        message: message,
      ),
    ),
  );

  Future<void> comment(String bookingId, String milestoneId, String message) =>
      guardApi(
        () => _api.commentMilestone(
          bookingId: bookingId,
          milestoneId: milestoneId,
          milestoneRequiredNoteRequest: MilestoneRequiredNoteRequest(
            message: message,
          ),
        ),
      );

  Future<void> createTask(String bookingId, ProjectTaskRequest request) =>
      guardApi(
        () => _api.createProjectTask(
          bookingId: bookingId,
          projectTaskRequest: request,
        ),
      );

  Future<void> updateTask(
    String bookingId,
    String taskId,
    ProjectTaskRequest request,
  ) => guardApi(
    () => _api.updateProjectTask(
      bookingId: bookingId,
      taskId: taskId,
      projectTaskRequest: request,
    ),
  );

  Future<void> setTaskStatus(
    String bookingId,
    String taskId,
    ProjectTaskStatus status,
  ) => guardApi(
    () => _api.setProjectTaskStatus(
      bookingId: bookingId,
      taskId: taskId,
      projectTaskStatusRequest: ProjectTaskStatusRequest(status: status),
    ),
  );

  Future<void> deleteTask(String bookingId, String taskId) => guardApi(
    () => _api.deleteProjectTask(bookingId: bookingId, taskId: taskId),
  );
}

final projectRepositoryProvider = Provider<ProjectRepository>(
  (ref) => ProjectRepository(ProjectBoardApi(ref.watch(dioProvider))),
);
