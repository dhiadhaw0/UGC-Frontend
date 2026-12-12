import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Demande confirmation avant une action sans saisie.
Future<bool> showAdminConfirm(
  BuildContext context, {
  required String title,
  required String confirmLabel,
  String? body,
  bool destructive = false,
}) async {
  final l10n = AppLocalizations.of(context);
  final ok = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(title),
      content: body == null ? null : Text(body),
      actions: [
        AppButton(
          label: l10n.commonCancel,
          variant: AppButtonVariant.text,
          onPressed: () => Navigator.of(dialogContext).pop(false),
        ),
        AppButton(
          label: confirmLabel,
          variant: destructive
              ? AppButtonVariant.destructive
              : AppButtonVariant.primary,
          onPressed: () => Navigator.of(dialogContext).pop(true),
        ),
      ],
    ),
  );
  return ok ?? false;
}

/// Demande un motif (texte). `null` : annulé ; sinon le texte saisi (peut être
/// vide quand [required] est faux).
Future<String?> showReasonDialog(
  BuildContext context, {
  required String title,
  required String label,
  required String confirmLabel,
  String? body,
  String? requiredMessage,
  String? initialValue,
  bool destructive = false,
}) => showDialog<String>(
  context: context,
  builder: (_) => _ReasonDialog(
    title: title,
    label: label,
    confirmLabel: confirmLabel,
    body: body,
    requiredMessage: requiredMessage,
    initialValue: initialValue,
    destructive: destructive,
  ),
);

class _ReasonDialog extends StatefulWidget {
  const new({
    required this.title,
    required this.label,
    required this.confirmLabel,
    required this.destructive,
    this.body,
    this.requiredMessage,
    this.initialValue,
  });

  final String title;
  final String label;
  final String confirmLabel;
  final String? body;

  /// Non nul : le motif est obligatoire, avec ce message sinon.
  final String? requiredMessage;
  final bool destructive;

  /// Texte déjà saisi à l'ouverture (ex. le nom actuel d'une liste à renommer).
  final String? initialValue;

  @override
  State<_ReasonDialog> createState() => _ReasonDialogState();
}

class _ReasonDialogState extends State<_ReasonDialog> {
  late final TextEditingController _text = TextEditingController(
    text: widget.initialValue,
  );
  String? _error;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _submit() {
    final value = _text.text.trim();
    if (widget.requiredMessage != null && value.isEmpty) {
      setState(() => _error = widget.requiredMessage);
      return;
    }
    Navigator.of(context).pop(value);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(widget.title),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (widget.body != null) ...[
              Text(widget.body!),
              const SizedBox(height: AppSpacing.md),
            ],
            AppTextField(
              label: widget.label,
              controller: _text,
              errorText: _error,
              maxLines: 3,
              autofocus: true,
            ),
          ],
        ),
      ),
      actions: [
        AppButton(
          label: l10n.commonCancel,
          variant: AppButtonVariant.text,
          onPressed: () => Navigator.of(context).pop(),
        ),
        AppButton(
          label: widget.confirmLabel,
          variant: widget.destructive
              ? AppButtonVariant.destructive
              : AppButtonVariant.primary,
          onPressed: _submit,
        ),
      ],
    );
  }
}

/// Saisie d'un remboursement : montant facultatif (vide = tout ce qui reste en
/// séquestre) et motif facultatif.
typedef RefundInput = ({num? amount, String? reason});

Future<RefundInput?> showRefundDialog(BuildContext context) =>
    showDialog<RefundInput>(
      context: context,
      builder: (_) => const _RefundDialog(),
    );

class _RefundDialog extends StatefulWidget {
  const new();

  @override
  State<_RefundDialog> createState() => _RefundDialogState();
}

class _RefundDialogState extends State<_RefundDialog> {
  final TextEditingController _amount = TextEditingController();
  final TextEditingController _reason = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _amount.dispose();
    _reason.dispose();
    super.dispose();
  }

  void _submit() {
    final l10n = AppLocalizations.of(context);
    final text = _amount.text.trim();
    num? amount;
    if (text.isNotEmpty) {
      amount = FormValidators.parseMoney(text);
      if (amount == null || amount <= 0) {
        setState(() => _error = l10n.adminRefundAmountInvalid);
        return;
      }
    }
    final reason = _reason.text.trim();
    Navigator.of(context)
        .pop((amount: amount, reason: reason.isEmpty ? null : reason));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.adminRefundTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.adminRefundBody),
            const SizedBox(height: AppSpacing.md),
            AppTextField(
              label: l10n.adminRefundAmount,
              controller: _amount,
              errorText: _error,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            AppTextField(
              label: l10n.adminRefundReason,
              controller: _reason,
              maxLines: 2,
              maxLength: 500,
            ),
          ],
        ),
      ),
      actions: [
        AppButton(
          label: l10n.commonCancel,
          variant: AppButtonVariant.text,
          onPressed: () => Navigator.of(context).pop(),
        ),
        AppButton(
          label: l10n.adminRefundConfirm,
          variant: AppButtonVariant.destructive,
          onPressed: _submit,
        ),
      ],
    );
  }
}

/// Décision d'un litige : camp gagnant (ou partage en %) et motivation.
typedef DisputeInput = ({
  DisputeDecision decision,
  String resolution,
  num? brandSharePercent,
});

Future<DisputeInput?> showResolveDisputeDialog(BuildContext context) =>
    showDialog<DisputeInput>(
      context: context,
      builder: (_) => const _ResolveDisputeDialog(),
    );

class _ResolveDisputeDialog extends StatefulWidget {
  const new();

  @override
  State<_ResolveDisputeDialog> createState() => _ResolveDisputeDialogState();
}

class _ResolveDisputeDialogState extends State<_ResolveDisputeDialog> {
  DisputeDecision? _decision;
  final TextEditingController _share = TextEditingController();
  final TextEditingController _resolution = TextEditingController();
  String? _decisionError;
  String? _shareError;
  String? _resolutionError;

  @override
  void dispose() {
    _share.dispose();
    _resolution.dispose();
    super.dispose();
  }

  void _submit() {
    final l10n = AppLocalizations.of(context);
    final decision = _decision;
    final resolution = _resolution.text.trim();
    num? share;
    var valid = true;
    String? decisionError;
    String? shareError;
    String? resolutionError;
    if (decision == null) {
      decisionError = l10n.adminReasonRequired;
      valid = false;
    }
    if (decision == DisputeDecision.SPLIT) {
      share = FormValidators.parseMoney(_share.text);
      if (share == null || share < 0.01 || share > 99.99) {
        shareError = l10n.adminDisputeShareInvalid;
        valid = false;
      }
    }
    if (resolution.isEmpty) {
      resolutionError = l10n.adminReasonRequired;
      valid = false;
    }
    setState(() {
      _decisionError = decisionError;
      _shareError = shareError;
      _resolutionError = resolutionError;
    });
    if (!valid) return;
    Navigator.of(context).pop((
      decision: decision!,
      resolution: resolution,
      brandSharePercent: share,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final options = <(DisputeDecision, String)>[
      (DisputeDecision.BRAND, l10n.adminDisputeDecisionBrand),
      (DisputeDecision.CREATOR, l10n.adminDisputeDecisionCreator),
      (DisputeDecision.SPLIT, l10n.adminDisputeDecisionSplit),
    ];
    return AlertDialog(
      title: Text(l10n.adminDisputeResolveTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                for (final (value, label) in options)
                  ChoiceChip(
                    label: Text(label),
                    selected: _decision == value,
                    onSelected: (_) => setState(() => _decision = value),
                  ),
              ],
            ),
            if (_decisionError != null)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.xs),
                child: Text(
                  _decisionError!,
                  style: context.text.bodySmall?.copyWith(
                    color: context.colors.error,
                  ),
                ),
              ),
            if (_decision == DisputeDecision.SPLIT) ...[
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                label: l10n.adminDisputeShare,
                helperText: l10n.adminDisputeShareHint,
                controller: _share,
                errorText: _shareError,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
            ],
            const SizedBox(height: AppSpacing.md),
            AppTextField(
              label: l10n.adminDisputeResolution,
              controller: _resolution,
              errorText: _resolutionError,
              maxLines: 3,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(l10n.adminDisputeWarning, style: context.text.bodySmall),
          ],
        ),
      ),
      actions: [
        AppButton(
          label: l10n.commonCancel,
          variant: AppButtonVariant.text,
          onPressed: () => Navigator.of(context).pop(),
        ),
        AppButton(
          label: l10n.adminDisputeConfirm,
          variant: AppButtonVariant.destructive,
          onPressed: _submit,
        ),
      ],
    );
  }
}
