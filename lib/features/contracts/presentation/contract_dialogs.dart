import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';

/// Signature d'un contrat : nom complet saisi et acceptation explicite. Rend le
/// nom, ou `null` si annulé. Le texte rappelle que c'est une acceptation
/// électronique simple.
Future<String?> showSignDialog(
  BuildContext context, {
  required String title,
  required String confirmLabel,
  String? body,
  String? suggestedName,
}) => showDialog<String>(
  context: context,
  builder: (_) => _SignDialog(
    title: title,
    confirmLabel: confirmLabel,
    body: body,
    suggestedName: suggestedName,
  ),
);

class _SignDialog extends StatefulWidget {
  const new({
    required this.title,
    required this.confirmLabel,
    this.body,
    this.suggestedName,
  });

  final String title;
  final String confirmLabel;
  final String? body;
  final String? suggestedName;

  @override
  State<_SignDialog> createState() => _SignDialogState();
}

class _SignDialogState extends State<_SignDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.suggestedName);
  bool _accepted = false;
  bool _showAcceptError = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _submit() {
    final valid = _formKey.currentState?.validate() ?? false;
    setState(() => _showAcceptError = !_accepted);
    if (valid && _accepted) Navigator.of(context).pop(_name.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(widget.title),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (widget.body != null) ...[
                Text(widget.body!),
                const SizedBox(height: AppSpacing.md),
              ],
              AppTextField(
                label: l10n.contractSignedNameField,
                controller: _name,
                autofocus: true,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.requiredText(v, maxLength: 160),
                ),
              ),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                value: _accepted,
                title: Text(l10n.contractAcceptCheckbox),
                onChanged: (v) => setState(() => _accepted = v ?? false),
              ),
              if (_showAcceptError && !_accepted)
                Text(
                  l10n.contractAcceptRequired,
                  style: context.text.bodySmall?.copyWith(
                    color: context.colors.error,
                  ),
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
        FilledButton(onPressed: _submit, child: Text(widget.confirmLabel)),
      ],
    );
  }
}
