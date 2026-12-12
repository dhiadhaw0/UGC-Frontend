import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/project/presentation/project_dialogs.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Durées proposées, en minutes.
const List<int> meetingDurations = [15, 30, 45, 60, 90, 120];

/// Formulaire d'un rendez-vous (création ou modification). Rend la requête,
/// ou `null` si annulé. [team] : les créateurs acceptés qu'on peut inviter.
Future<MeetingRequest?> showMeetingDialog(
  BuildContext context, {
  required List<TaskAssignee> team,
  MeetingView? existing,
}) => showDialog<MeetingRequest>(
  context: context,
  builder: (_) => _MeetingDialog(team: team, existing: existing),
);

class _MeetingDialog extends StatefulWidget {
  const new({required this.team, this.existing});

  final List<TaskAssignee> team;
  final MeetingView? existing;

  @override
  State<_MeetingDialog> createState() => _MeetingDialogState();
}

class _MeetingDialogState extends State<_MeetingDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.existing?.title);
  late final _description = TextEditingController(
    text: widget.existing?.description,
  );
  late final _link = TextEditingController(text: widget.existing?.meetingUrl);
  late DateTime? _date = widget.existing?.startsAt?.toLocal();
  late TimeOfDay? _time = widget.existing?.startsAt == null
      ? null
      : TimeOfDay.fromDateTime(widget.existing!.startsAt!.toLocal());
  late int _duration = widget.existing?.durationMinutes ?? 30;
  late final Set<String> _guests = {};
  String? _whenIssue;

  @override
  void initState() {
    super.initState();
    // Les créateurs déjà invités (par nom) restent cochés à la modification.
    final invited = {
      for (final a
          in widget.existing?.attendees ?? const <MeetingAttendeeView>[])
        a.name,
    };
    for (final m in widget.team) {
      if (invited.contains(m.name)) _guests.add(m.id);
    }
  }

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _link.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final picked = await showDatePicker(
      context: context,
      firstDate: today,
      lastDate: today.add(const Duration(days: 365)),
      initialDate: _date != null && !_date!.isBefore(today) ? _date : today,
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _time ?? const TimeOfDay(hour: 10, minute: 0),
    );
    if (picked != null) setState(() => _time = picked);
  }

  void _submit() {
    final valid = _formKey.currentState?.validate() ?? false;
    final l10n = AppLocalizations.of(context);
    if (_date == null || _time == null) {
      setState(() => _whenIssue = l10n.fieldRequired);
      return;
    }
    setState(() => _whenIssue = null);
    if (!valid) return;
    final start = DateTime(
      _date!.year,
      _date!.month,
      _date!.day,
      _time!.hour,
      _time!.minute,
    );
    final description = _description.text.trim();
    final link = _link.text.trim();
    Navigator.of(context).pop(
      MeetingRequest(
        title: _title.text.trim(),
        description: description.isEmpty ? null : description,
        startsAt: start.toUtc(),
        durationMinutes: _duration,
        creatorIds: _guests.toList(),
        meetingUrl: link.isEmpty ? null : link,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    return AlertDialog(
      title: Text(
        widget.existing == null ? l10n.meetingAdd : l10n.meetingEditTitle,
      ),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppTextField(
                label: l10n.meetingFieldTitle,
                controller: _title,
                autofocus: true,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.requiredText(v, maxLength: 120),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                label: l10n.fieldOptional(l10n.meetingFieldDescription),
                controller: _description,
                maxLines: 2,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.optionalText(v, maxLength: 1000),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  AppButton(
                    label: _date == null
                        ? l10n.meetingPickDate
                        : DateFormat.yMMMd(locale).format(_date!),
                    icon: Icons.event_outlined,
                    variant: AppButtonVariant.secondary,
                    onPressed: _pickDate,
                  ),
                  AppButton(
                    label: _time == null
                        ? l10n.meetingPickTime
                        : _time!.format(context),
                    icon: Icons.schedule,
                    variant: AppButtonVariant.secondary,
                    onPressed: _pickTime,
                  ),
                ],
              ),
              if (_whenIssue != null)
                Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.xs),
                  child: Text(
                    _whenIssue!,
                    style: context.text.bodySmall?.copyWith(
                      color: context.colors.error,
                    ),
                  ),
                ),
              const SizedBox(height: AppSpacing.md),
              DropdownButtonFormField<int>(
                initialValue: _duration,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: l10n.meetingFieldDuration,
                ),
                items: [
                  for (final d in meetingDurations)
                    DropdownMenuItem(value: d, child: Text('$d')),
                ],
                onChanged: (v) {
                  if (v != null) setState(() => _duration = v);
                },
              ),
              const SizedBox(height: AppSpacing.md),
              Text(l10n.meetingFieldGuests, style: context.text.titleSmall),
              Text(
                l10n.meetingBrandAlwaysInvited,
                style: context.text.bodySmall,
              ),
              const SizedBox(height: AppSpacing.xs),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  for (final m in widget.team)
                    FilterChip(
                      label: Text(m.name),
                      selected: _guests.contains(m.id),
                      onSelected: (on) => setState(() {
                        on ? _guests.add(m.id) : _guests.remove(m.id);
                      }),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                label: l10n.meetingFieldLink,
                helperText: l10n.meetingLinkHelp,
                controller: _link,
                keyboardType: TextInputType.url,
                validator: (v) {
                  final text = (v ?? '').trim();
                  return text.isEmpty || text.startsWith('https://')
                      ? null
                      : l10n.fieldUrlInvalid;
                },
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
