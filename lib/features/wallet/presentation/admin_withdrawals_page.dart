import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/features/admin/presentation/admin_dialogs.dart';
import 'package:yougc/features/admin/presentation/admin_widgets.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/wallet/application/wallet_providers.dart';
import 'package:yougc/features/wallet/presentation/wallet_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Retraits à traiter (admin). L'admin vire à la main hors plateforme, puis
/// marque « payé » avec la référence du virement, ou refuse (le solde est rendu
/// au créateur par le serveur). Le numéro de compte complet n'est donné que
/// sur cet écran.
class AdminWithdrawalsPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<AdminWithdrawalsPage> createState() =>
      _AdminWithdrawalsPageState();
}

class _AdminWithdrawalsPageState extends ConsumerState<AdminWithdrawalsPage> {
  WithdrawalStatus? _status = WithdrawalStatus.REQUESTED;

  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(walletActionsProvider.notifier).reset();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final provider = adminWithdrawalsProvider(_status);
    final actions = ref.watch(walletActionsProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.adminWithdrawalsTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.download_rounded),
            tooltip: l10n.adminWithdrawalsExport,
            onPressed: actions.isSubmitting
                ? null
                : () => unawaited(_export(context)),
          ),
        ],
      ),
      body: Column(
        children: [
          FailureBanner(failure: actions.failure),
          AdminFilterChips<WithdrawalStatus?>(
            selected: _status,
            onSelected: (s) => setState(() => _status = s),
            options: [
              (WithdrawalStatus.REQUESTED, l10n.withdrawalStatusRequested),
              (WithdrawalStatus.PAID, l10n.withdrawalStatusPaid),
              (WithdrawalStatus.REJECTED, l10n.withdrawalStatusRejected),
              (WithdrawalStatus.CANCELLED, l10n.withdrawalStatusCancelled),
              (null, l10n.retainersFilterAll),
            ],
          ),
          Expanded(
            child: AdminPagedList<WithdrawalView>(
              value: ref.watch(provider),
              onRetry: () => ref.invalidate(provider),
              onLoadMore: () =>
                  unawaited(ref.read(provider.notifier).fetchMore()),
              emptyMessage: l10n.adminWithdrawalsEmpty,
              emptyIcon: Icons.south_west_rounded,
              itemBuilder: (context, w) {
                final id = w.id;
                final open = w.status == WithdrawalStatus.REQUESTED;
                final busy = actions.isSubmitting;
                return AdminCard(
                  title: formatMoney(
                    w.amount ?? 0,
                    currency: w.currency,
                    locale: locale,
                  ),
                  subtitle: w.creatorName,
                  badge: StatusBadge(
                    label: withdrawalStatusLabel(l10n, w.status),
                    tone: withdrawalStatusTone(w.status),
                  ),
                  details: [
                    l10n.adminWithdrawalHolder(w.holderName ?? ''),
                    if ((w.bankName ?? '').isNotEmpty)
                      l10n.adminWithdrawalBank(w.bankName!),
                    l10n.adminWithdrawalAccount(
                      w.accountNumber ?? w.accountLast4 ?? '',
                    ),
                    if (w.createdAt != null) shortDate(context, w.createdAt!),
                    if ((w.reference ?? '').isNotEmpty)
                      l10n.withdrawalReference(w.reference!),
                    if ((w.adminNote ?? '').isNotEmpty)
                      l10n.withdrawalNote(w.adminNote!),
                  ],
                  actions: [
                    if (open && id != null) ...[
                      AppButton(
                        label: l10n.adminWithdrawalMarkPaid,
                        onPressed: busy
                            ? null
                            : () => unawaited(_paid(context, id)),
                      ),
                      AppButton(
                        label: l10n.adminWithdrawalReject,
                        variant: AppButtonVariant.destructive,
                        onPressed: busy
                            ? null
                            : () => unawaited(_reject(context, id)),
                      ),
                    ],
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _export(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final saved = await ref
        .read(walletActionsProvider.notifier)
        .exportWithdrawals(status: _status);
    if (saved && context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.adminWithdrawalsExportSaved)));
    }
  }

  Future<void> _paid(BuildContext context, String id) async {
    final l10n = AppLocalizations.of(context);
    final reference = await showReasonDialog(
      context,
      title: l10n.adminWithdrawalPaidTitle,
      label: l10n.adminWithdrawalPaidReference,
      body: l10n.adminWithdrawalPaidBody,
      confirmLabel: l10n.adminWithdrawalMarkPaid,
      requiredMessage: l10n.adminWithdrawalPaidRequired,
    );
    if (reference == null) return;
    await ref
        .read(walletActionsProvider.notifier)
        .markPaid(id, reference: reference);
  }

  Future<void> _reject(BuildContext context, String id) async {
    final l10n = AppLocalizations.of(context);
    final reason = await showReasonDialog(
      context,
      title: l10n.adminWithdrawalRejectTitle,
      label: l10n.adminWithdrawalRejectReason,
      body: l10n.adminWithdrawalRejectBody,
      confirmLabel: l10n.adminWithdrawalReject,
      requiredMessage: l10n.adminWithdrawalRejectRequired,
      destructive: true,
    );
    if (reason == null) return;
    await ref.read(walletActionsProvider.notifier).reject(id, reason: reason);
  }
}
