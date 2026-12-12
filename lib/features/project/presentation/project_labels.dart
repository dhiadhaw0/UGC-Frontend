import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

String milestoneStatusLabel(AppLocalizations l10n, MilestoneStatus s) =>
    switch (s) {
      MilestoneStatus.PLANNED => l10n.projectStatusPlanned,
      MilestoneStatus.IN_PROGRESS => l10n.projectStatusInProgress,
      MilestoneStatus.SUBMITTED => l10n.projectStatusSubmitted,
      MilestoneStatus.CHANGES_REQUESTED => l10n.projectStatusChangesRequested,
      MilestoneStatus.APPROVED => l10n.projectStatusApproved,
      MilestoneStatus.unknownDefaultOpenApi => l10n.projectStatusPlanned,
    };

StatusTone milestoneStatusTone(MilestoneStatus s) => switch (s) {
  MilestoneStatus.PLANNED => StatusTone.neutral,
  MilestoneStatus.IN_PROGRESS => StatusTone.accent,
  MilestoneStatus.SUBMITTED => StatusTone.attention,
  MilestoneStatus.CHANGES_REQUESTED => StatusTone.critical,
  MilestoneStatus.APPROVED => StatusTone.positive,
  MilestoneStatus.unknownDefaultOpenApi => StatusTone.neutral,
};

String taskStatusLabel(AppLocalizations l10n, ProjectTaskStatus s) =>
    switch (s) {
      ProjectTaskStatus.TODO => l10n.projectTaskTodo,
      ProjectTaskStatus.DOING => l10n.projectTaskDoing,
      ProjectTaskStatus.DONE => l10n.projectTaskDone,
      ProjectTaskStatus.unknownDefaultOpenApi => l10n.projectTaskTodo,
    };

/// Les états de tâche proposés (le contrat, sans la valeur de repli).
const List<ProjectTaskStatus> selectableTaskStatuses = [
  ProjectTaskStatus.TODO,
  ProjectTaskStatus.DOING,
  ProjectTaskStatus.DONE,
];

/// Un jalon est en retard si son échéance est passée et qu'il n'est pas approuvé.
bool isOverdue(DateTime? due, {required bool done}) {
  if (due == null || done) return false;
  final now = DateTime.now();
  return DateTime(
    due.year,
    due.month,
    due.day,
  ).isBefore(DateTime(now.year, now.month, now.day));
}
