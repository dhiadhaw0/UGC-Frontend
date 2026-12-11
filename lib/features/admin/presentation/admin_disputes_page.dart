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
import 'package:yougc/features/admin/domain/admin_labels.dart';
import 'package:yougc/features/admin/presentation/admin_dialogs.dart';
import 'package:yougc/features/admin/presentation/admin_widgets.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/payment/domain/payment_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Litiges : prise en charge puis décision (marque, créateur ou partage).
///
/// L'app envoie la décision et le pourcentage saisis ; **le serveur** applique
/// le remboursement ou la libération des fonds.
class AdminDisputesPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<AdminDisputesPage> createState() => _AdminDisputesPageState();
}

class _AdminDisputesPageState extends ConsumerState<AdminDisputesPage> {
  DisputeFilter _filter = DisputeFilter.open;

  AdminActions get _actions => ref.read(adminActionsProvider.notifier);

  Future<void> _resolve(DisputeView d) async {
    final id = d.id;
    if (id == null) return;
    final input = await showResolveDisputeDialog(context);
    if (input == null) return;
    await _actions.resolveDispute(
      id,
      decision: input.decision,
      resolution: input.resolution,
      brandSharePercent: input.brandSharePercent,
    );
  }

  Future<void> _remove(DisputeView d) async {
    final id = d.campaignCreatorId;
    if (id == null) return;
    final l10n = AppLocalizations.of(context);
    final reason = await showReasonDialog(
      context,
      title: l10n.adminRemoveTitle,
      body: l10n.adminRemoveBody,
      label: l10n.adminRemoveReason,
      confirmLabel: l10n.adminRemoveConfirm,
      requiredMessage: l10n.adminReasonRequired,
      destructive: true,
    );
    if (reason == null || !mounted) return;
    final result = await _actions.removeUgcCreator(id, reason);
    if (result == null || !mounted) return;
    final locale = Localizations.localeOf(context).toString();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          l10n.adminRemoveResult(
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
    final list = ref.watch(adminDisputesProvider(_filter));
    final action = ref.watch(adminActionsProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navAdminDisputes)),
      body: Column(
        children: [
          AdminFilterChips<DisputeFilter>(
            selected: _filter,
            onSelected: (f) => setState(() => _filter = f),
            options: [
              (DisputeFilter.open, l10n.adminDisputeFilterOpen),
              (DisputeFilter.resolved, l10n.adminDisputeFilterResolved),
              (DisputeFilter.all, l10n.adminFilterAll),
            ],
          ),
          if (action.failure != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: FailureBanner(failure: action.failure),
            ),
          Expanded(
            child: AdminPagedList<DisputeView>(
              value: list,
              onRetry: () => ref.invalidate(adminDisputesProvider(_filter)),
              onLoadMore: () => unawaited(
                ref.read(adminDisputesProvider(_filter).notifier).fetchMore(),
              ),
              emptyMessage: l10n.adminDisputesEmpty,
              emptyIcon: Icons.gavel_outlined,
              itemBuilder: (context, d) {
                final status = d.status ?? DisputeStatus.unknownDefaultOpenApi;
                final resolved = isDisputeResolved(status);
                final busy = action.isSubmitting;
                final resolution = (d.resolution ?? '').trim();
                return AdminCard(
                  title: d.bookingId != null
                      ? l10n.adminPaymentBooking(shortId(d.bookingId))
                      : l10n.adminDisputeTargetCampaign,
                  subtitle: d.createdAt == null
                      ? null
                      : shortDate(context, d.createdAt!.toLocal()),
                  badge: StatusBadge(
                    label: disputeStatusLabel(l10n, status),
                    tone: disputeStatusTone(status),
                  ),
                  details: [
                    if ((d.reason ?? '').isNotEmpty)
                      l10n.adminDisputeReasonLine(d.reason!),
                    if (resolution.isNotEmpty)
                      l10n.adminDisputeResolutionLine(resolution),
                  ],
                  actions: [
                    if (status == DisputeStatus.OPEN)
                      AppButton(
                        label: l10n.adminDisputeTake,
                        variant: AppButtonVariant.secondary,
                        onPressed: busy || d.id == null
                            ? null
                            : () => unawaited(_actions.takeDispute(d.id!)),
                      ),
                    if (!resolved)
                      AppButton(
                        label: l10n.adminDisputeResolve,
                        icon: Icons.gavel_outlined,
                        onPressed: busy ? null : () => unawaited(_resolve(d)),
                      ),
                    if (!resolved && d.campaignCreatorId != null)
                      AppButton(
                        label: l10n.adminRemoveCreator,
                        variant: AppButtonVariant.destructive,
                        onPressed: busy ? null : () => unawaited(_remove(d)),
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
