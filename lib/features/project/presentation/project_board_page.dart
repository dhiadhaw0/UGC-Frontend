import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/confirm_dialog.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/auth/application/current_user.dart';
import 'package:yougc/features/booking/data/booking_repository.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/project/application/project_providers.dart';
import 'package:yougc/features/project/presentation/project_dialogs.dart';
import 'package:yougc/features/project/presentation/project_labels.dart';
import 'package:yougc/features/project/presentation/task_kanban.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Membres de l'équipe à qui on peut assigner une tâche (ceux qui ont accepté).
List<TaskAssignee> acceptedAssignees(BookingView? booking) => [
  for (final m in booking?.members ?? const <BookingMemberView>[])
    if (m.inviteStatus == MemberInviteStatus.ACCEPTED &&
        m.replacedByMemberId == null &&
        m.creatorId != null)
      (id: m.creatorId!, name: m.displayName ?? ''),
];

/// Tableau de projet d'une réservation : jalons (avec validation) et tâches.
class ProjectBoardPage extends ConsumerStatefulWidget {
  const new({required this.bookingId, super.key});

  final String bookingId;

  @override
  ConsumerState<ProjectBoardPage> createState() => _ProjectBoardPageState();
}

class _ProjectBoardPageState extends ConsumerState<ProjectBoardPage> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(projectActionsProvider.notifier).reset();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = projectBoardProvider(widget.bookingId);
    // Garde le contrôleur d'actions en vie tant que l'écran est ouvert.
    ref.watch(projectActionsProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.projectTitle)),
      body: AsyncValueView<ProjectBoardView>(
        value: ref.watch(provider),
        onRetry: () => ref.invalidate(provider),
        errorMessage: (e) =>
            isNotFoundFailure(e) ? l10n.errorNotFound : errorMessageOf(l10n, e),
        data: (board) => _Board(bookingId: widget.bookingId, board: board),
      ),
    );
  }
}

class _Board extends ConsumerWidget {
  const new({required this.bookingId, required this.board});

  final String bookingId;
  final ProjectBoardView board;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final role = ref.watch(currentRoleProvider);
    final isBrand = role == AppRole.brand;
    final open = board.open ?? false;
    final milestones = board.milestones ?? const <MilestoneView>[];
    final tasks = board.tasks ?? const <ProjectTaskView>[];
    final actions = ref.read(projectActionsProvider.notifier);
    final failure = ref.watch(projectActionsProvider).failure;
    final booking = ref.watch(bookingByIdProvider(bookingId)).value;
    final assignees = acceptedAssignees(booking);
    final approved = milestones
        .where((m) => m.status == MilestoneStatus.APPROVED)
        .length;

    Future<void> addMilestone() async {
      final request = await showMilestoneDialog(context);
      if (request != null) await actions.createMilestone(bookingId, request);
    }

    Future<void> addTask() async {
      final request = await showTaskDialog(
        context,
        milestones: milestones,
        assignees: assignees,
        canAssign: isBrand,
      );
      if (request != null) await actions.createTask(bookingId, request);
    }

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(projectBoardProvider(bookingId));
        await ref.read(projectBoardProvider(bookingId).future);
      },
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppBreakpoints.contentMax,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  FailureBanner(failure: failure),
                  if (!open)
                    FailureBannerMessage(message: l10n.projectClosedNotice),
                  if (milestones.isNotEmpty) ...[
                    Text(
                      l10n.projectApprovedCount(approved, milestones.length),
                      style: context.text.titleSmall,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    LinearProgressIndicator(
                      value: approved / milestones.length,
                      semanticsLabel: l10n.projectApprovedCount(
                        approved,
                        milestones.length,
                      ),
                    ),
                  ],
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.md),
                    child: AppButton(
                      label: l10n.projectFilesOpen,
                      icon: Icons.folder_open_outlined,
                      variant: AppButtonVariant.secondary,
                      expand: true,
                      onPressed: () => unawaited(
                        context.push(
                          isBrand
                              ? AppRoutes.brandProjectFiles(bookingId)
                              : AppRoutes.creatorProjectFiles(bookingId),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.sm),
                    child: AppButton(
                      label: l10n.contractsOpen,
                      icon: Icons.gavel_outlined,
                      variant: AppButtonVariant.secondary,
                      expand: true,
                      onPressed: () => unawaited(
                        context.push(
                          isBrand
                              ? AppRoutes.brandContracts(bookingId)
                              : AppRoutes.creatorContracts(bookingId),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.sm),
                    child: Row(
                      children: [
                        Expanded(
                          child: AppButton(
                            label: l10n.meetingsOpen,
                            icon: Icons.videocam_outlined,
                            variant: AppButtonVariant.secondary,
                            expand: true,
                            onPressed: () => unawaited(
                              context.push(
                                isBrand
                                    ? AppRoutes.brandMeetings(bookingId)
                                    : AppRoutes.creatorMeetings(bookingId),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: AppButton(
                            label: l10n.calendarOpen,
                            icon: Icons.calendar_month_outlined,
                            variant: AppButtonVariant.secondary,
                            expand: true,
                            onPressed: () => unawaited(
                              context.push(
                                isBrand
                                    ? AppRoutes.brandCalendar(bookingId)
                                    : AppRoutes.creatorCalendar(bookingId),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  MarketSectionTitle(l10n.projectMilestones),
                  if (milestones.isEmpty)
                    Text(
                      isBrand
                          ? l10n.projectMilestonesEmptyBrand
                          : l10n.projectMilestonesEmptyCreator,
                    ),
                  for (final m in milestones)
                    _MilestoneCard(bookingId: bookingId, milestone: m),
                  if (isBrand && open)
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: AppButton(
                        label: l10n.projectAddMilestone,
                        icon: Icons.add,
                        variant: AppButtonVariant.text,
                        onPressed: () => unawaited(addMilestone()),
                      ),
                    ),
                  MarketSectionTitle(l10n.projectTasks),
                  _TasksSection(
                    bookingId: bookingId,
                    tasks: tasks,
                    milestones: milestones,
                    assignees: assignees,
                    open: open,
                  ),
                  if (open)
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: AppButton(
                        label: l10n.projectAddTask,
                        icon: Icons.add,
                        variant: AppButtonVariant.text,
                        onPressed: () => unawaited(addTask()),
                      ),
                    ),
                  const SizedBox(height: AppSpacing.xl),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Les tâches, en liste ou en tableau (colonnes à faire / en cours / terminées).
class _TasksSection extends StatefulWidget {
  const new({
    required this.bookingId,
    required this.tasks,
    required this.milestones,
    required this.assignees,
    required this.open,
  });

  final String bookingId;
  final List<ProjectTaskView> tasks;
  final List<MilestoneView> milestones;
  final List<TaskAssignee> assignees;
  final bool open;

  @override
  State<_TasksSection> createState() => _TasksSectionState();
}

class _TasksSectionState extends State<_TasksSection> {
  bool _board = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (widget.tasks.isEmpty) return Text(l10n.projectTasksEmpty);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: SegmentedButton<bool>(
            showSelectedIcon: false,
            segments: [
              ButtonSegment(
                value: false,
                icon: const Icon(Icons.view_list_outlined),
                label: Text(l10n.projectViewList),
              ),
              ButtonSegment(
                value: true,
                icon: const Icon(Icons.view_kanban_outlined),
                label: Text(l10n.projectViewBoard),
              ),
            ],
            selected: {_board},
            onSelectionChanged: (s) => setState(() => _board = s.first),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        if (_board)
          TaskKanban(
            bookingId: widget.bookingId,
            tasks: widget.tasks,
            milestones: widget.milestones,
            assignees: widget.assignees,
            open: widget.open,
          )
        else
          for (final t in widget.tasks)
            TaskTile(
              bookingId: widget.bookingId,
              task: t,
              milestones: widget.milestones,
              assignees: widget.assignees,
              open: widget.open,
            ),
      ],
    );
  }
}

class _MilestoneCard extends ConsumerWidget {
  const new({required this.bookingId, required this.milestone});

  final String bookingId;
  final MilestoneView milestone;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final role = ref.watch(currentRoleProvider);
    final status = milestone.status ?? MilestoneStatus.unknownDefaultOpenApi;
    final due = milestone.dueDate;
    final overdue = isOverdue(due, done: status == MilestoneStatus.APPROVED);
    final total = milestone.taskCount ?? 0;
    final details = [
      if (due == null)
        l10n.projectNoDueDate
      else
        l10n.projectDueOn(shortDate(context, due)),
      if (overdue) l10n.projectOverdue,
      if (total > 0)
        l10n.projectTaskProgress(milestone.doneTaskCount ?? 0, total),
    ];
    final id = milestone.id;
    return MarketCard(
      title: milestone.title ?? '',
      badge: StatusBadge(
        label: milestoneStatusLabel(l10n, status),
        tone: milestoneStatusTone(status),
      ),
      details: details,
      onTap: id == null
          ? null
          : () => unawaited(
              context.push(
                role == AppRole.brand
                    ? AppRoutes.brandMilestone(bookingId, id)
                    : AppRoutes.creatorMilestone(bookingId, id),
              ),
            ),
    );
  }
}

/// Une tâche : état modifiable, responsable, échéance, modification et
/// suppression selon le rôle (le serveur reste juge).
class TaskTile extends ConsumerWidget {
  const new({
    required this.bookingId,
    required this.task,
    required this.milestones,
    required this.assignees,
    required this.open,
    this.compact = false,
    super.key,
  });

  final String bookingId;
  final ProjectTaskView task;
  final List<MilestoneView> milestones;
  final List<TaskAssignee> assignees;
  final bool open;

  /// Carte étroite (colonne du tableau) au lieu d'une ligne de liste.
  final bool compact;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final isBrand = ref.watch(currentRoleProvider) == AppRole.brand;
    final actions = ref.read(projectActionsProvider.notifier);
    final status = task.status ?? ProjectTaskStatus.unknownDefaultOpenApi;
    final id = task.id;
    final due = task.dueDate;
    final subtitle = [
      if (task.assigneeName == null)
        l10n.projectTaskUnassigned
      else
        l10n.projectTaskAssignedTo(task.assigneeName!),
      if (due != null) l10n.projectDueOn(shortDate(context, due)),
      if (isOverdue(due, done: status == ProjectTaskStatus.DONE))
        l10n.projectOverdue,
    ].join(' · ');

    Future<void> edit() async {
      final request = await showTaskDialog(
        context,
        milestones: milestones,
        assignees: assignees,
        canAssign: true,
        existing: task,
      );
      if (request != null && id != null) {
        await actions.updateTask(bookingId, id, request);
      }
    }

    Future<void> remove() async {
      final ok = await showConfirmDialog(
        context,
        title: l10n.projectDeleteTaskTitle,
        confirmLabel: l10n.commonDelete,
        destructive: true,
      );
      if (ok && id != null) await actions.deleteTask(bookingId, id);
    }

    final statusMenu = PopupMenuButton<ProjectTaskStatus>(
      tooltip: l10n.projectTaskStatus,
      enabled: open && id != null,
      initialValue: status,
      onSelected: (s) => unawaited(actions.setTaskStatus(bookingId, id!, s)),
      itemBuilder: (_) => [
        for (final s in selectableTaskStatuses)
          PopupMenuItem(value: s, child: Text(taskStatusLabel(l10n, s))),
      ],
      // Zone tactile d'au moins 48 px, même si la pastille est plus basse.
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: AppSpacing.minTapTarget),
        child: Center(
          widthFactor: 1,
          child: StatusBadge(
            label: taskStatusLabel(l10n, status),
            tone: switch (status) {
              ProjectTaskStatus.DONE => StatusTone.positive,
              ProjectTaskStatus.DOING => StatusTone.accent,
              _ => StatusTone.neutral,
            },
          ),
        ),
      ),
    );
    final moreMenu = open && (isBrand || (task.canDelete ?? false))
        ? PopupMenuButton<String>(
            tooltip: task.title,
            onSelected: (a) => unawaited(a == 'edit' ? edit() : remove()),
            itemBuilder: (_) => [
              if (isBrand)
                PopupMenuItem(value: 'edit', child: Text(l10n.commonEdit)),
              if (task.canDelete ?? false)
                PopupMenuItem(value: 'delete', child: Text(l10n.commonDelete)),
            ],
          )
        : null;

    if (compact) {
      // Carte étroite d'une colonne : le texte passe avant les menus.
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(task.title ?? '', style: context.text.titleSmall),
              const SizedBox(height: AppSpacing.xs),
              Text(subtitle, style: context.text.bodySmall),
              Row(
                children: [
                  Flexible(child: statusMenu),
                  const Spacer(),
                  ?moreMenu,
                ],
              ),
            ],
          ),
        ),
      );
    }

    return Card(
      child: ListTile(
        leading: statusMenu,
        title: Text(task.title ?? ''),
        subtitle: Text(subtitle),
        trailing: moreMenu,
      ),
    );
  }
}
