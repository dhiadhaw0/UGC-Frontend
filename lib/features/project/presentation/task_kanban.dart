import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/project/application/project_providers.dart';
import 'package:yougc/features/project/presentation/project_board_page.dart';
import 'package:yougc/features/project/presentation/project_dialogs.dart';
import 'package:yougc/features/project/presentation/project_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Les tâches en trois colonnes (à faire, en cours, terminées). On glisse une
/// carte (appui long) d'une colonne à l'autre pour changer son état ; le menu
/// d'état de chaque carte reste l'équivalent sans glisser. Le serveur dit si
/// le changement est permis : un refus s'affiche et le tableau est relu.
class TaskKanban extends ConsumerWidget {
  const new({
    required this.bookingId,
    required this.tasks,
    required this.milestones,
    required this.assignees,
    required this.open,
    super.key,
  });

  final String bookingId;
  final List<ProjectTaskView> tasks;
  final List<MilestoneView> milestones;
  final List<TaskAssignee> assignees;
  final bool open;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final actions = ref.read(projectActionsProvider.notifier);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (open)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Text(
              l10n.projectBoardDropHint,
              style: context.text.bodySmall,
            ),
          ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final status in selectableTaskStatuses)
                _Column(
                  status: status,
                  tasks: [
                    for (final t in tasks)
                      if ((t.status ?? ProjectTaskStatus.TODO) == status) t,
                  ],
                  bookingId: bookingId,
                  milestones: milestones,
                  assignees: assignees,
                  open: open,
                  onDrop: (task) {
                    final id = task.id;
                    if (id == null || task.status == status) return;
                    unawaited(actions.setTaskStatus(bookingId, id, status));
                  },
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Column extends StatelessWidget {
  const new({
    required this.status,
    required this.tasks,
    required this.bookingId,
    required this.milestones,
    required this.assignees,
    required this.open,
    required this.onDrop,
  });

  final ProjectTaskStatus status;
  final List<ProjectTaskView> tasks;
  final String bookingId;
  final List<MilestoneView> milestones;
  final List<TaskAssignee> assignees;
  final bool open;
  final ValueChanged<ProjectTaskView> onDrop;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: AppSpacing.sm),
      child: SizedBox(
        width: AppBreakpoints.kanbanColumn,
        child: DragTarget<ProjectTaskView>(
          onWillAcceptWithDetails: (d) => open && d.data.status != status,
          onAcceptWithDetails: (d) => onDrop(d.data),
          builder: (context, candidates, _) => DecoratedBox(
            decoration: BoxDecoration(
              color: candidates.isEmpty
                  ? context.colors.surfaceContainerLow
                  : context.colors.primaryContainer,
              borderRadius: BorderRadius.circular(AppRadii.md),
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      '${taskStatusLabel(l10n, status)} · ${tasks.length}',
                      style: context.text.titleSmall,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  if (tasks.isEmpty)
                    Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Text(l10n.projectBoardColumnEmpty),
                    ),
                  for (final t in tasks)
                    _Card(
                      bookingId: bookingId,
                      task: t,
                      milestones: milestones,
                      assignees: assignees,
                      open: open,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const new({
    required this.bookingId,
    required this.task,
    required this.milestones,
    required this.assignees,
    required this.open,
  });

  final String bookingId;
  final ProjectTaskView task;
  final List<MilestoneView> milestones;
  final List<TaskAssignee> assignees;
  final bool open;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tile = TaskTile(
      bookingId: bookingId,
      task: task,
      milestones: milestones,
      assignees: assignees,
      open: open,
      compact: true,
    );
    if (!open || task.id == null) return tile;
    return Semantics(
      hint: l10n.projectTaskDragHandle(task.title ?? ''),
      child: LongPressDraggable<ProjectTaskView>(
        data: task,
        feedback: Material(
          color: Colors.transparent,
          child: SizedBox(
            width: AppBreakpoints.kanbanColumn - AppSpacing.lg,
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Text(task.title ?? ''),
              ),
            ),
          ),
        ),
        childWhenDragging: Opacity(opacity: 0.4, child: tile),
        child: tile,
      ),
    );
  }
}
