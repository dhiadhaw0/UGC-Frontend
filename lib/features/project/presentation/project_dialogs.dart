import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Formulaire d'un jalon (création ou modification). Rend `null` si annulé.
Future<MilestoneRequest?> showMilestoneDialog(
  BuildContext context, {
  MilestoneView? existing,
}) => showDialog<MilestoneRequest>(
  context: context,
  builder: (_) => _MilestoneDialog(existing: existing),
);

class _MilestoneDialog extends StatefulWidget {
  const new({this.existing});

  final MilestoneView? existing;

  @override
  State<_MilestoneDialog> createState() => _MilestoneDialogState();
}

class _MilestoneDialogState extends State<_MilestoneDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.existing?.title);
  late final _description = TextEditingController(
    text: widget.existing?.description,
  );
  late DateTime? _due = widget.existing?.dueDate;

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final description = _description.text.trim();
    Navigator.of(context).pop(
      MilestoneRequest(
        title: _title.text.trim(),
        description: description.isEmpty ? null : description,
        dueDate: _due,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(
        widget.existing == null
            ? l10n.projectAddMilestone
            : l10n.projectEditMilestone,
      ),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppTextField(
                label: l10n.projectMilestoneTitleField,
                controller: _title,
                autofocus: true,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.requiredText(v, maxLength: 120),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                label: l10n.fieldOptional(l10n.projectDescriptionField),
                controller: _description,
                maxLines: 3,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.optionalText(v, maxLength: 1000),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              OptionalDateField(
                label: l10n.projectDueDateField,
                value: _due,
                onChanged: (d) => setState(() => _due = d),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.commonCancel),
        ),
        FilledButton(onPressed: _submit, child: Text(l10n.commonSave)),
      ],
    );
  }
}

/// Un membre assignable d'une tâche.
typedef TaskAssignee = ({String id, String name});

/// Formulaire d'une tâche. [assignees] vide ou [canAssign] faux : pas de choix
/// de responsable (un créateur ne crée que ses propres tâches).
Future<ProjectTaskRequest?> showTaskDialog(
  BuildContext context, {
  required List<MilestoneView> milestones,
  required List<TaskAssignee> assignees,
  required bool canAssign,
  ProjectTaskView? existing,
  String? presetMilestoneId,
}) => showDialog<ProjectTaskRequest>(
  context: context,
  builder: (_) => _TaskDialog(
    milestones: milestones,
    assignees: assignees,
    canAssign: canAssign,
    existing: existing,
    presetMilestoneId: presetMilestoneId,
  ),
);

class _TaskDialog extends StatefulWidget {
  const new({
    required this.milestones,
    required this.assignees,
    required this.canAssign,
    this.existing,
    this.presetMilestoneId,
  });

  final List<MilestoneView> milestones;
  final List<TaskAssignee> assignees;
  final bool canAssign;
  final ProjectTaskView? existing;
  final String? presetMilestoneId;

  @override
  State<_TaskDialog> createState() => _TaskDialogState();
}

class _TaskDialogState extends State<_TaskDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.existing?.title);
  late final _description = TextEditingController(
    text: widget.existing?.description,
  );
  late DateTime? _due = widget.existing?.dueDate;
  late String? _milestoneId =
      widget.existing?.milestoneId ?? widget.presetMilestoneId;
  late String? _assigneeId = widget.existing?.assigneeCreatorId;

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final description = _description.text.trim();
    Navigator.of(context).pop(
      ProjectTaskRequest(
        title: _title.text.trim(),
        description: description.isEmpty ? null : description,
        milestoneId: _milestoneId,
        assigneeCreatorId: widget.canAssign ? _assigneeId : null,
        dueDate: _due,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(
        widget.existing == null ? l10n.projectAddTask : l10n.projectEditTask,
      ),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppTextField(
                label: l10n.projectTaskTitleField,
                controller: _title,
                autofocus: true,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.requiredText(v, maxLength: 120),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                label: l10n.fieldOptional(l10n.projectDescriptionField),
                controller: _description,
                maxLines: 2,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.optionalText(v, maxLength: 1000),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              DropdownButtonFormField<String?>(
                initialValue: _milestoneId,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: l10n.projectTaskMilestone,
                ),
                items: [
                  DropdownMenuItem<String?>(
                    child: Text(l10n.projectTaskNoMilestone),
                  ),
                  for (final m in widget.milestones)
                    DropdownMenuItem<String?>(
                      value: m.id,
                      child: Text(
                        m.title ?? '',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
                onChanged: (v) => setState(() => _milestoneId = v),
              ),
              if (widget.canAssign) ...[
                const SizedBox(height: AppSpacing.md),
                DropdownButtonFormField<String?>(
                  initialValue: _assigneeId,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.projectTaskAssignee,
                  ),
                  items: [
                    DropdownMenuItem<String?>(
                      child: Text(l10n.projectTaskNobody),
                    ),
                    for (final a in widget.assignees)
                      DropdownMenuItem<String?>(
                        value: a.id,
                        child: Text(a.name, overflow: TextOverflow.ellipsis),
                      ),
                  ],
                  onChanged: (v) => setState(() => _assigneeId = v),
                ),
              ],
              const SizedBox(height: AppSpacing.md),
              OptionalDateField(
                label: l10n.projectDueDateField,
                value: _due,
                onChanged: (d) => setState(() => _due = d),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.commonCancel),
        ),
        FilledButton(onPressed: _submit, child: Text(l10n.commonSave)),
      ],
    );
  }
}
