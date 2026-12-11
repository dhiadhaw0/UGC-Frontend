import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/admin/application/admin_actions.dart';
import 'package:yougc/features/admin/application/admin_providers.dart';
import 'package:yougc/features/admin/presentation/admin_dialogs.dart';
import 'package:yougc/features/admin/presentation/admin_widgets.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/payment/domain/payment_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Paiements de la plateforme et remboursements (admin).
///
/// Le remboursement passe par `Idempotency-Key` (une clé par intention, gardée
/// tant que le résultat est inconnu) : un double appui ou une coupure ne
/// rembourse jamais deux fois. Le serveur vérifie le solde.
class AdminPaymentsPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<AdminPaymentsPage> createState() => _AdminPaymentsPageState();
}

class _AdminPaymentsPageState extends ConsumerState<AdminPaymentsPage> {
  PaymentStatus? _status;

  Future<void> _refund(AdminPaymentView p) async {
    final id = p.bookingId;
    if (id == null) return;
    final input = await showRefundDialog(context);
    if (input == null || !mounted) return;
    final result = await ref
        .read(adminActionsProvider.notifier)
        .refundBooking(id, amount: input.amount, reason: input.reason);
    if (result == null || !mounted) return;
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          l10n.adminRefundResult(
            refundStatusLabel(
              l10n,
              result.status ?? RefundStatus.unknownDefaultOpenApi,
            ),
            formatMoney(
              result.amount ?? 0,
              currency: result.currency,
              locale: locale,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final list = ref.watch(adminPaymentsProvider(_status));
    final action = ref.watch(adminActionsProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navAdminPayments)),
      body: Column(
        children: [
          AdminFilterChips<PaymentStatus?>(
            selected: _status,
            onSelected: (s) => setState(() => _status = s),
            options: [
              (null, l10n.adminFilterAll),
              for (final s in const [
                PaymentStatus.PENDING,
                PaymentStatus.ESCROWED,
                PaymentStatus.PARTIALLY_RELEASED,
                PaymentStatus.RELEASED,
                PaymentStatus.REFUNDED,
                PaymentStatus.FAILED,
              ])
                (s, paymentStatusLabel(l10n, s)),
            ],
          ),
          if (action.failure != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: FailureBanner(failure: action.failure),
            ),
          Expanded(
            child: AdminPagedList<AdminPaymentView>(
              value: list,
              onRetry: () => ref.invalidate(adminPaymentsProvider(_status)),
              onLoadMore: () => unawaited(
                ref.read(adminPaymentsProvider(_status).notifier).fetchMore(),
              ),
              emptyMessage: l10n.adminPaymentsEmpty,
              emptyIcon: Icons.payments_outlined,
              itemBuilder: (context, p) {
                final status = p.status ?? PaymentStatus.unknownDefaultOpenApi;
                String money(num? v) => v == null
                    ? '–'
                    : formatMoney(v, currency: p.currency, locale: locale);
                final refundable =
                    (p.escrowBalance ?? 0) > 0 &&
                    (status == PaymentStatus.ESCROWED ||
                        status == PaymentStatus.PARTIALLY_RELEASED);
                return AdminCard(
                  title: l10n.adminPaymentBooking(shortId(p.bookingId)),
                  badge: StatusBadge(
                    label: paymentStatusLabel(l10n, status),
                    tone: paymentStatusTone(status),
                  ),
                  details: [
                    '${l10n.adminPaymentAmount} : ${money(p.amount)}',
                    '${l10n.adminPaymentFee} : ${money(p.platformFee)}',
                    '${l10n.adminPaymentBalance} : ${money(p.escrowBalance)}',
                    if (p.paidAt != null)
                      l10n.adminPaymentPaidOn(
                        shortDate(context, p.paidAt!.toLocal()),
                      ),
                  ],
                  actions: [
                    if (refundable)
                      AppButton(
                        label: l10n.adminRefundAction,
                        icon: Icons.undo,
                        variant: AppButtonVariant.secondary,
                        onPressed: action.isSubmitting
                            ? null
                            : () => unawaited(_refund(p)),
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
