import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/confirm_dialog.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/inline_async_view.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/admin/presentation/admin_dialogs.dart';
import 'package:yougc/features/auth/application/current_user.dart';
import 'package:yougc/features/booking/data/booking_repository.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/project/application/project_providers.dart';
import 'package:yougc/features/project/presentation/project_board_page.dart';
import 'package:yougc/features/project/presentation/project_dialogs.dart';
import 'package:yougc/features/project/presentation/project_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Un jalon : détail, actions de validation selon le rôle et l'état, tâches
/// rattachées et fil de validation (soumissions, décisions, commentaires).
class MilestonePage extends ConsumerStatefulWidget {
  const new({required this.bookingId, required this.milestoneId, super.key});

  final String bookingId;
  final String milestoneId;

  @override
  ConsumerState<MilestonePage> createState() => _MilestonePageState();
}

class _MilestonePageState extends ConsumerState<MilestonePage> {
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
    ref.watch(projectActionsProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.projectMilestones)),
      body: AsyncValueView<ProjectBoardView>(
        value: ref.watch(provider),
        onRetry: () => ref.invalidate(provider),
        errorMessage: (e) => errorMessageOf(l10n, e),
        isEmpty: (b) =>
            !(b.milestones ?? const []).any((m) => m.id == widget.milestoneId),
        empty: EmptyView(
          message: l10n.errorNotFound,
          icon: Icons.flag_outlined,
        ),
        data: (board) => _Detail(
          bookingId: widget.bookingId,
          board: board,
          milestone: board.milestones!.firstWhere(
            (m) => m.id == widget.milestoneId,
          ),
        ),
      ),
    );
  }
}

class _Detail extends ConsumerWidget {
  const new({
    required this.bookingId,
    required this.board,
    required this.milestone,
  });

  final String bookingId;
  final ProjectBoardView board;
  final MilestoneView milestone;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final role = ref.watch(currentRoleProvider);
    final isBrand = role == AppRole.brand;
    final open = board.open ?? false;
    final status = milestone.status ?? MilestoneStatus.unknownDefaultOpenApi;
    final id = milestone.id ?? '';
    final actions = ref.read(projectActionsProvider.notifier);
    final failure = ref.watch(projectActionsProvider).failure;
    final due = milestone.dueDate;
    final tasks = [
      for (final t in board.tasks ?? const <ProjectTaskView>[])
        if (t.milestoneId == id) t,
    ];
    final booking = ref.watch(bookingByIdProvider(bookingId)).value;
    final assignees = acceptedAssignees(booking);
    final locked = status == MilestoneStatus.APPROVED;

    Future<void> submit() async {
      final note = await showReasonDialog(
        context,
        title: l10n.projectSubmitTitle,
        label: l10n.projectNoteOptional,
        confirmLabel: l10n.projectSubmit,
      );
      if (note != null) {
        await actions.submit(bookingId, id, note.isEmpty ? null : note);
      }
    }

    Future<void> approve() async {
      final note = await showReasonDialog(
        context,
        title: l10n.projectApproveTitle,
        body: l10n.projectApproveBody,
        label: l10n.projectNoteOptional,
        confirmLabel: l10n.projectApprove,
      );
      if (note != null) {
        await actions.approve(bookingId, id, note.isEmpty ? null : note);
      }
    }

    Future<void> requestChanges() async {
      final note = await showReasonDialog(
        context,
        title: l10n.projectRequestChanges,
        label: l10n.projectChangesLabel,
        confirmLabel: l10n.projectRequestChanges,
        requiredMessage: l10n.projectChangesRequired,
      );
      if (note != null) await actions.requestChanges(bookingId, id, note);
    }

    Future<void> edit() async {
      final request = await showMilestoneDialog(context, existing: milestone);
      if (request != null) {
        await actions.updateMilestone(bookingId, id, request);
      }
    }

    Future<void> remove() async {
      final ok = await showConfirmDialog(
        context,
        title: l10n.projectDeleteMilestoneTitle,
        body: l10n.projectDeleteMilestoneBody,
        confirmLabel: l10n.commonDelete,
        destructive: true,
      );
      if (!ok) return;
      if (await actions.deleteMilestone(bookingId, id) && context.mounted) {
        context.pop();
      }
    }

    Future<void> addTask() async {
      final request = await showTaskDialog(
        context,
        milestones: board.milestones ?? const [],
        assignees: assignees,
        canAssign: isBrand,
        presetMilestoneId: id,
      );
      if (request != null) await actions.createTask(bookingId, request);
    }

    final canStart = open && status == MilestoneStatus.PLANNED;
    final canSubmit =
        open &&
        !isBrand &&
        (status == MilestoneStatus.PLANNED ||
            status == MilestoneStatus.IN_PROGRESS ||
            status == MilestoneStatus.CHANGES_REQUESTED);
    final canDecide = open && isBrand && status == MilestoneStatus.SUBMITTED;

    return ListView(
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
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        milestone.title ?? '',
                        style: context.text.titleLarge,
                      ),
                    ),
                    StatusBadge(
                      label: milestoneStatusLabel(l10n, status),
                      tone: milestoneStatusTone(status),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  due == null
                      ? l10n.projectNoDueDate
                      : l10n.projectDueOn(shortDate(context, due)),
                ),
                if ((milestone.description ?? '').isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Text(milestone.description!, style: context.text.bodyLarge),
                ],
                const SizedBox(height: AppSpacing.lg),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    if (canStart)
                      AppButton(
                        label: l10n.projectStart,
                        icon: Icons.play_arrow_outlined,
                        variant: AppButtonVariant.secondary,
                        onPressed: () =>
                            unawaited(actions.start(bookingId, id)),
                      ),
                    if (canSubmit)
                      AppButton(
                        label: l10n.projectSubmit,
                        icon: Icons.send_outlined,
                        onPressed: () => unawaited(submit()),
                      ),
                    if (canDecide) ...[
                      AppButton(
                        label: l10n.projectApprove,
                        icon: Icons.check_circle_outline,
                        onPressed: () => unawaited(approve()),
                      ),
                      AppButton(
                        label: l10n.projectRequestChanges,
                        icon: Icons.edit_note,
                        variant: AppButtonVariant.secondary,
                        onPressed: () => unawaited(requestChanges()),
                      ),
                    ],
                    if (open && isBrand && !locked) ...[
                      AppButton(
                        label: l10n.commonEdit,
                        icon: Icons.edit_outlined,
                        variant: AppButtonVariant.text,
                        onPressed: () => unawaited(edit()),
                      ),
                      AppButton(
                        label: l10n.commonDelete,
                        icon: Icons.delete_outline,
                        variant: AppButtonVariant.text,
                        onPressed: () => unawaited(remove()),
                      ),
                    ],
                  ],
                ),
                MarketSectionTitle(l10n.projectTasks),
                if (tasks.isEmpty) Text(l10n.projectTasksEmpty),
                for (final t in tasks)
                  TaskTile(
                    bookingId: bookingId,
                    task: t,
                    milestones: board.milestones ?? const [],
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
                MarketSectionTitle(l10n.projectThread),
                _Thread(bookingId: bookingId, milestoneId: id),
                if (open) _CommentBox(bookingId: bookingId, milestoneId: id),
                const SizedBox(height: AppSpacing.xl),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Thread extends ConsumerWidget {
  const new({required this.bookingId, required this.milestoneId});

  final String bookingId;
  final String milestoneId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final provider = milestoneEventsProvider((
      bookingId: bookingId,
      milestoneId: milestoneId,
    ));
    return InlineAsyncView<List<MilestoneEventView>>(
      value: ref.watch(provider),
      onRetry: () => ref.invalidate(provider),
      errorMessage: (e) => errorMessageOf(l10n, e),
      isEmpty: (events) => events.isEmpty,
      emptyMessage: l10n.projectThreadEmpty,
      data: (events) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [for (final e in events) _EventTile(event: e)],
      ),
    );
  }
}

class _EventTile extends StatelessWidget {
  const new({required this.event});

  final MilestoneEventView event;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final name = event.authorName ?? '';
    final headline = switch (event.kind) {
      MilestoneEventKind.SUBMITTED => l10n.projectEventSubmitted(name),
      MilestoneEventKind.APPROVED => l10n.projectEventApproved(name),
      MilestoneEventKind.CHANGES_REQUESTED => l10n.projectEventChanges(name),
      _ => l10n.projectEventComment(name),
    };
    final created = event.createdAt;
    final message = event.message;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(headline, style: context.text.titleSmall),
            if (created != null)
              Text(
                shortDate(context, created.toLocal()),
                style: context.text.bodySmall?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            if (message != null && message.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(message),
            ],
          ],
        ),
      ),
    );
  }
}

class _CommentBox extends ConsumerStatefulWidget {
  const new({required this.bookingId, required this.milestoneId});

  final String bookingId;
  final String milestoneId;

  @override
  ConsumerState<_CommentBox> createState() => _CommentBoxState();
}

class _CommentBoxState extends ConsumerState<_CommentBox> {
  final _text = TextEditingController();

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final message = _text.text.trim();
    if (message.isEmpty) return;
    final ok = await ref
        .read(projectActionsProvider.notifier)
        .comment(widget.bookingId, widget.milestoneId, message);
    if (ok && mounted) _text.clear();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final busy = ref.watch(projectActionsProvider).isSubmitting;
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppTextField(
            label: l10n.projectCommentLabel,
            controller: _text,
            maxLines: 3,
            maxLength: 1000,
          ),
          AppButton(
            label: l10n.projectCommentSend,
            icon: Icons.send_outlined,
            isLoading: busy,
            onPressed: () => unawaited(_send()),
          ),
        ],
      ),
    );
  }
}
