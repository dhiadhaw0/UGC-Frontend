import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/async/action_state.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/inline_async_view.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/admin/domain/admin_labels.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/review/application/review_controllers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// « Signaler un problème » : ouvre un litige (booking `DISPUTED`, fonds
/// gelés). Action lourde : explication, motif obligatoire, confirmation.
///
/// Sert aux réservations (`openDisputeProvider(bookingId)`) et à la part d'un
/// créateur de campagne (`openCampaignDisputeProvider(campaignCreatorId)`).
///
/// Montre aussi les litiges déjà ouverts ([history], lu auprès du serveur) et
/// leur décision ; tant qu'un litige est en cours le bouton disparaît (le
/// serveur refuse un second litige : `DISPUTE_ALREADY_OPEN`).
class DisputeSection extends ConsumerWidget {
  const new({
    required this.provider,
    required this.history,
    this.canOpen = true,
    this.campaign = false,
    super.key,
  });

  final NotifierProvider<DisputeOpener, ActionState> provider;

  /// Litiges de cette réservation / de cette part, le plus récent d'abord.
  final FutureProvider<List<DisputeView>> history;

  /// Le bouton « Signaler un problème » est proposé (aide : le serveur tranche).
  final bool canOpen;

  /// Litige sur la part d'un créateur de campagne (texte d'explication adapté).
  final bool campaign;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(provider);
    final disputes = ref.watch(history);
    final all = disputes.value ?? const <DisputeView>[];
    final inProgress = all.any(
      (d) =>
          d.status == DisputeStatus.OPEN ||
          d.status == DisputeStatus.UNDER_REVIEW,
    );

    Future<void> start() async {
      final reason = await showDialog<String>(
        context: context,
        builder: (_) => _DisputeDialog(campaign: campaign),
      );
      if (reason == null) return;
      await ref.read(provider.notifier).open(reason);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InlineAsyncView<List<DisputeView>>(
          value: disputes,
          onRetry: () => ref.invalidate(history),
          errorMessage: (e) => errorMessageOf(l10n, e),
          data: (list) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (list.isNotEmpty)
                Text(l10n.disputeHistoryTitle, style: context.text.titleMedium),
              for (final dispute in list) _DisputeCard(dispute: dispute),
            ],
          ),
        ),
        FailureBanner(failure: state.failure),
        if (state.succeeded) SuccessBanner(message: l10n.disputeOpened),
        if (inProgress)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Text(l10n.disputeInProgress),
          )
        else if (canOpen)
          AppButton(
            label: l10n.disputeOpenAction,
            icon: Icons.report_problem_outlined,
            variant: AppButtonVariant.destructive,
            expand: true,
            isLoading: state.isSubmitting,
            onPressed: () => unawaited(start()),
          ),
      ],
    );
  }
}

/// Un litige : état, motif, date et, une fois tranché, la décision de l'équipe.
class _DisputeCard extends StatelessWidget {
  const new({required this.dispute});

  final DisputeView dispute;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final status = dispute.status ?? DisputeStatus.unknownDefaultOpenApi;
    final created = dispute.createdAt;
    final resolution = dispute.resolution;
    return Card(
      margin: const EdgeInsets.only(top: AppSpacing.sm, bottom: AppSpacing.sm),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    created == null
                        ? l10n.disputeTitle
                        : l10n.disputeOpenedOn(
                            shortDate(context, created.toLocal()),
                          ),
                    style: context.text.titleSmall,
                  ),
                ),
                StatusBadge(
                  label: disputeStatusLabel(l10n, status),
                  tone: disputeStatusTone(status),
                ),
              ],
            ),
            if ((dispute.reason ?? '').isNotEmpty) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(dispute.reason!),
            ],
            if (resolution != null && resolution.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(l10n.disputeDecision(resolution)),
            ],
          ],
        ),
      ),
    );
  }
}

class _DisputeDialog extends StatefulWidget {
  const new({required this.campaign});

  final bool campaign;

  @override
  State<_DisputeDialog> createState() => _DisputeDialogState();
}

class _DisputeDialogState extends State<_DisputeDialog> {
  final _reason = TextEditingController();
  bool _missing = false;

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  void _send() {
    final text = _reason.text.trim();
    if (text.isEmpty) {
      setState(() => _missing = true);
      return;
    }
    Navigator.of(context).pop(text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.disputeTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(widget.campaign ? l10n.disputeCampaignBody : l10n.disputeBody),
            const SizedBox(height: AppSpacing.lg),
            AppTextField(
              label: l10n.disputeReason,
              controller: _reason,
              maxLines: 4,
              maxLength: 4000,
              errorText: _missing ? l10n.disputeReasonRequired : null,
            ),
          ],
        ),
      ),
      actions: [
        AppButton(
          label: l10n.disputeBack,
          variant: AppButtonVariant.text,
          onPressed: () => Navigator.of(context).pop(),
        ),
        AppButton(
          label: l10n.disputeSubmit,
          variant: AppButtonVariant.destructive,
          onPressed: _send,
        ),
      ],
    );
  }
}
