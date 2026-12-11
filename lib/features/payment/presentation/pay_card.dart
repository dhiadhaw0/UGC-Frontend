import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/core/payments/payment_sheet_service.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/payment/application/pay_controller.dart';
import 'package:yougc/features/payment/data/payment_repository.dart';
import 'package:yougc/features/ugc/application/ugc_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Paiement en séquestre d'une réservation (marque).
///
/// Une action irréversible : récapitulatif + confirmation, bouton désactivé
/// pendant l'appel (pas de double paiement). Montants et frais viennent du
/// serveur, l'app ne calcule rien. Sert au paiement d'une réservation comme au
/// dépôt d'une campagne UGC ([target]).
class PayCard extends ConsumerWidget {
  const new({
    required this.target,
    this.total,
    this.fee,
    this.currency,
    super.key,
  });

  final PayTarget target;

  /// Total et frais fournis par le serveur (`null` : non communiqués).
  final num? total;
  final num? fee;
  final String? currency;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final pay = ref.watch(payControllerProvider(target));
    final supported = ref.watch(paymentSheetServiceProvider).isSupported;
    // Un PaymentIntent déjà créé (paiement interrompu) : on le reprend.
    final existing = switch (target.kind) {
      PayKind.booking =>
        ref.watch(bookingPaymentProvider(target.id)).value?.status,
      PayKind.campaign =>
        ref.watch(campaignPaymentProvider(target.id)).value?.status,
    };
    final resuming = existing == PaymentStatus.PENDING;

    String money(num v) => formatMoney(v, currency: currency, locale: locale);
    final totalLabel = total == null ? null : money(total!);

    Future<void> start() async {
      final ok = await _confirm(
        context,
        total: totalLabel,
        fee: fee == null ? null : money(fee!),
      );
      if (ok) await ref.read(payControllerProvider(target).notifier).pay();
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.payTitle, style: context.text.titleMedium),
            const SizedBox(height: AppSpacing.xs),
            Text(l10n.payEscrowExplain, style: context.text.bodyMedium),
            const SizedBox(height: AppSpacing.md),
            _Feedback(state: pay),
            if (pay.phase == PayPhase.confirming)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: Row(
                  children: [
                    const SizedBox.square(
                      dimension: AppSpacing.xl,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(child: Text(l10n.payConfirming)),
                  ],
                ),
              ),
            if (!supported)
              Text(
                l10n.payUnsupported,
                style: context.text.bodyMedium?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              )
            else if (pay.phase == PayPhase.timedOut)
              AppButton(
                label: l10n.payRecheck,
                expand: true,
                onPressed: () => unawaited(
                  ref.read(payControllerProvider(target).notifier).recheck(),
                ),
              )
            else
              AppButton(
                label: switch ((pay.phase, resuming, totalLabel)) {
                  (PayPhase.failed || PayPhase.canceled, _, _) =>
                    l10n.commonRetry,
                  (_, true, _) => l10n.payResume,
                  (_, _, final t?) => l10n.payAction(t),
                  _ => l10n.payActionNoAmount,
                },
                icon: Icons.lock_outline,
                expand: true,
                isLoading: pay.isBusy,
                onPressed: () => unawaited(start()),
              ),
          ],
        ),
      ),
    );
  }

  Future<bool> _confirm(
    BuildContext context, {
    required String? total,
    required String? fee,
  }) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.payConfirmTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (total != null)
              Text(
                l10n.payConfirmAmount(total),
                style: context.text.titleLarge,
              ),
            if (fee != null) Text(l10n.payConfirmFee(fee)),
            const SizedBox(height: AppSpacing.md),
            Text(l10n.payConfirmBody),
          ],
        ),
        actions: [
          AppButton(
            label: l10n.commonCancel,
            variant: AppButtonVariant.text,
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
          AppButton(
            label: l10n.payConfirmAction,
            onPressed: () => Navigator.of(dialogContext).pop(true),
          ),
        ],
      ),
    );
    return ok ?? false;
  }
}

class _Feedback extends StatelessWidget {
  const new({required this.state});

  final PayState state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = switch (state.phase) {
      PayPhase.canceled => l10n.payCanceled,
      PayPhase.timedOut => l10n.payTimedOut,
      PayPhase.failed when state.failure == null => l10n.payFailed,
      _ => null,
    };
    final failure = state.phase == PayPhase.failed ? state.failure : null;
    if (text == null && failure == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: text != null
          ? FailureBannerMessage(message: text)
          : FailureBannerMessage(
              message: failure!.code == 'PAYMENT_UNSUPPORTED'
                  ? l10n.payUnsupported
                  : failureMessage(l10n, failure),
            ),
    );
  }
}
