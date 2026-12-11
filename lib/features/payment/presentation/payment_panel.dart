import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/payment/data/payment_repository.dart';
import 'package:yougc/features/payment/domain/payment_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// État du paiement d'une réservation : statut, argent en séquestre, parts
/// des créateurs et remboursements. Tout vient du serveur : un créateur ne
/// reçoit que sa propre part, jamais le total.
class PaymentPanel extends ConsumerWidget {
  const new({
    required this.bookingId,
    required this.role,
    required this.members,
    required this.currency,
    super.key,
  });

  final String bookingId;
  final AppRole role;
  final List<BookingMemberView> members;
  final String? currency;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final payment = ref.watch(bookingPaymentProvider(bookingId));

    return payment.when(
      loading: () => const SizedBox.shrink(),
      error: (error, _) => ErrorView(
        message: error is ApiFailure
            ? failureMessage(l10n, error)
            : l10n.errorUnexpected,
        onRetry: () => ref.invalidate(bookingPaymentProvider(bookingId)),
      ),
      data: (view) => view == null
          ? const SizedBox.shrink()
          : _Content(
              payment: view,
              role: role,
              members: members,
              currency: view.currency ?? currency,
            ),
    );
  }
}

class _Content extends StatelessWidget {
  const new({
    required this.payment,
    required this.role,
    required this.members,
    required this.currency,
  });

  final PaymentView payment;
  final AppRole role;
  final List<BookingMemberView> members;
  final String? currency;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final status = payment.status ?? PaymentStatus.unknownDefaultOpenApi;
    final isCreator = role == AppRole.creator;
    String money(num v) => formatMoney(v, currency: currency, locale: locale);

    String nameOf(String? creatorId) {
      for (final m in members) {
        if (m.creatorId == creatorId) return m.displayName ?? '';
      }
      return '';
    }

    final splits = payment.splits ?? const <SplitView>[];
    final refunds = payment.refunds ?? const <RefundView>[];

    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(l10n.paymentTitle, style: context.text.titleMedium),
              ),
              StatusBadge(
                label: paymentStatusLabel(l10n, status),
                tone: paymentStatusTone(status),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          // Un créateur ne reçoit ni montant total ni solde (`null`).
          if (payment.amount != null)
            _Line(l10n.paymentAmount, money(payment.amount!)),
          if (payment.platformFee != null)
            _Line(l10n.paymentFee, money(payment.platformFee!)),
          if (payment.escrowBalance != null)
            _Line(l10n.paymentEscrowBalance, money(payment.escrowBalance!)),
          if (payment.paidAt != null)
            _Line(
              l10n.paymentPaidOn,
              shortDate(context, payment.paidAt!.toLocal()),
            ),
          if (splits.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            Text(
              isCreator ? l10n.paymentYourShare : l10n.paymentShares,
              style: context.text.titleSmall,
            ),
            for (final s in splits)
              Card(
                margin: const EdgeInsets.only(top: AppSpacing.sm),
                child: ListTile(
                  title: Text(
                    s.amount == null ? '—' : money(s.amount!),
                    style: context.text.titleSmall,
                  ),
                  subtitle: Text(
                    [
                      if (!isCreator && nameOf(s.creatorId).isNotEmpty)
                        nameOf(s.creatorId),
                      if (s.status == SplitStatus.RELEASED &&
                          s.releasedAt != null)
                        l10n.paymentReleasedOn(
                          shortDate(context, s.releasedAt!.toLocal()),
                        ),
                    ].join(' · '),
                  ),
                  trailing: StatusBadge(
                    label: splitStatusLabel(
                      l10n,
                      s.status ?? SplitStatus.unknownDefaultOpenApi,
                    ),
                    tone: splitStatusTone(
                      s.status ?? SplitStatus.unknownDefaultOpenApi,
                    ),
                  ),
                ),
              ),
          ],
          if (refunds.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            Text(l10n.paymentRefunds, style: context.text.titleSmall),
            for (final r in refunds)
              ListTile(
                dense: true,
                title: Text(r.amount == null ? '—' : money(r.amount!)),
                subtitle: Text(
                  [
                    if (r.createdAt != null)
                      shortDate(context, r.createdAt!.toLocal()),
                    if ((r.reason ?? '').trim().isNotEmpty) r.reason!,
                  ].join(' · '),
                ),
                trailing: Text(
                  refundStatusLabel(
                    l10n,
                    r.status ?? RefundStatus.unknownDefaultOpenApi,
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const new(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          Expanded(child: Text(label, style: context.text.bodyMedium)),
          Text(value, style: context.text.titleSmall),
        ],
      ),
    );
  }
}
