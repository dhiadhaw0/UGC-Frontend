import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/profile/application/profile_actions.dart';
import 'package:yougc/features/profile/domain/profile_enum_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Demande un motif puis signale un élément de portfolio (`POST /reports`).
/// Un signalement n'a aucun effet immédiat : la décision revient à la modération.
Future<void> showReportPortfolioDialog(
  BuildContext context, {
  required String itemId,
}) {
  return showDialog<void>(
    context: context,
    builder: (_) => _ReportDialog(
      targetType: ReportTargetType.PORTFOLIO_ITEM,
      targetId: itemId,
    ),
  );
}

/// Même dialogue pour un message d'une conversation.
Future<void> showReportMessageDialog(
  BuildContext context, {
  required String messageId,
}) {
  return showDialog<void>(
    context: context,
    builder: (_) => _ReportDialog(
      targetType: ReportTargetType.MESSAGE,
      targetId: messageId,
    ),
  );
}

class _ReportDialog extends ConsumerStatefulWidget {
  const new({required this.targetType, required this.targetId});

  final ReportTargetType targetType;
  final String targetId;

  @override
  ConsumerState<_ReportDialog> createState() => _ReportDialogState();
}

class _ReportDialogState extends ConsumerState<_ReportDialog> {
  ReportReason _reason = selectableReportReasons.first;
  final _details = TextEditingController();

  @override
  void dispose() {
    _details.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final details = _details.text.trim();
    final ok = await ref
        .read(reportContentControllerProvider.notifier)
        .submit(
          targetType: widget.targetType,
          targetId: widget.targetId,
          reason: _reason,
          details: details.isEmpty ? null : details,
        );
    if (!ok || !mounted) return;
    final l10n = AppLocalizations.of(context);
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(l10n.reportSent)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(reportContentControllerProvider);

    return AlertDialog(
      title: Text(l10n.reportTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<ReportReason>(
              initialValue: _reason,
              isExpanded: true,
              decoration: InputDecoration(labelText: l10n.reportReason),
              items: [
                for (final r in selectableReportReasons)
                  DropdownMenuItem(
                    value: r,
                    child: Text(reportReasonLabel(l10n, r)),
                  ),
              ],
              onChanged: (v) {
                if (v != null) setState(() => _reason = v);
              },
            ),
            const SizedBox(height: AppSpacing.lg),
            AppTextField(
              label: l10n.reportDetails,
              controller: _details,
              maxLines: 3,
              maxLength: 1000,
            ),
            FailureBanner(failure: state.failure),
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
          label: l10n.reportSend,
          isLoading: state.isSubmitting,
          onPressed: () => unawaited(_send()),
        ),
      ],
    );
  }
}
