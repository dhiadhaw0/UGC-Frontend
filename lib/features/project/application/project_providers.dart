import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/async/action_state.dart';
import 'package:yougc/features/project/data/project_repository.dart';
import 'package:yougc_api/yougc_api.dart';

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore_for_file: specify_nonobvious_property_types

/// Tableau de projet d'une réservation (relu à chaque ouverture).
final projectBoardProvider = FutureProvider.autoDispose
    .family<ProjectBoardView, String>(
      (ref, bookingId) => ref.watch(projectRepositoryProvider).board(bookingId),
    );

/// Fil de validation d'un jalon.
final milestoneEventsProvider = FutureProvider.autoDispose
    .family<List<MilestoneEventView>, ({String bookingId, String milestoneId})>(
      (ref, key) => ref
          .watch(projectRepositoryProvider)
          .events(key.bookingId, key.milestoneId),
    );

/// Actions sur le tableau. Après **chaque** action, réussie ou refusée, on
/// relit le tableau et les fils : le serveur tranche.
class ProjectActions extends ActionNotifier {
  Future<bool> _act(Future<void> Function(ProjectRepository r) call) =>
      run(() async {
        try {
          await call(ref.read(projectRepositoryProvider));
        } finally {
          ref
            ..invalidate(projectBoardProvider)
            ..invalidate(milestoneEventsProvider);
        }
      });

  /// Remet l'état à zéro à l'ouverture d'un écran (état partagé).
  void reset() => state = const ActionState();

  Future<bool> createMilestone(String bookingId, MilestoneRequest request) =>
      _act((r) => r.createMilestone(bookingId, request));

  Future<bool> updateMilestone(
    String bookingId,
    String milestoneId,
    MilestoneRequest request,
  ) => _act((r) => r.updateMilestone(bookingId, milestoneId, request));

  Future<bool> deleteMilestone(String bookingId, String milestoneId) =>
      _act((r) => r.deleteMilestone(bookingId, milestoneId));

  Future<bool> start(String bookingId, String milestoneId) =>
      _act((r) => r.startMilestone(bookingId, milestoneId));

  Future<bool> submit(String bookingId, String milestoneId, String? message) =>
      _act((r) => r.submitMilestone(bookingId, milestoneId, message));

  Future<bool> approve(String bookingId, String milestoneId, String? message) =>
      _act((r) => r.approveMilestone(bookingId, milestoneId, message));

  Future<bool> requestChanges(
    String bookingId,
    String milestoneId,
    String message,
  ) => _act((r) => r.requestChanges(bookingId, milestoneId, message));

  Future<bool> comment(String bookingId, String milestoneId, String message) =>
      _act((r) => r.comment(bookingId, milestoneId, message));

  Future<bool> createTask(String bookingId, ProjectTaskRequest request) =>
      _act((r) => r.createTask(bookingId, request));

  Future<bool> updateTask(
    String bookingId,
    String taskId,
    ProjectTaskRequest request,
  ) => _act((r) => r.updateTask(bookingId, taskId, request));

  Future<bool> setTaskStatus(
    String bookingId,
    String taskId,
    ProjectTaskStatus status,
  ) => _act((r) => r.setTaskStatus(bookingId, taskId, status));

  Future<bool> deleteTask(String bookingId, String taskId) =>
      _act((r) => r.deleteTask(bookingId, taskId));
}

final NotifierProvider<ProjectActions, ActionState> projectActionsProvider =
    NotifierProvider.autoDispose<ProjectActions, ActionState>(
      ProjectActions.new,
    );
