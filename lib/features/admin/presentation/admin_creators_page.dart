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
import 'package:yougc/features/profile/domain/creative_role_label.dart';
import 'package:yougc/features/profile/domain/profile_enum_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Vérification des créateurs : valider ou refuser (avec motif) les profils
/// en attente.
class AdminCreatorsPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<AdminCreatorsPage> createState() => _AdminCreatorsPageState();
}

class _AdminCreatorsPageState extends ConsumerState<AdminCreatorsPage> {
  VerificationStatus _status = VerificationStatus.PENDING;

  Future<void> _approve(AdminCreatorView c) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showAdminConfirm(
      context,
      title: l10n.adminCreatorApproveTitle,
      body: l10n.adminCreatorApproveBody,
      confirmLabel: l10n.adminCreatorApprove,
    );
    if (!ok || c.id == null) return;
    await ref.read(adminActionsProvider.notifier).approveCreator(c.id!);
  }

  Future<void> _reject(AdminCreatorView c) async {
    final l10n = AppLocalizations.of(context);
    final reason = await showReasonDialog(
      context,
      title: l10n.adminCreatorRejectTitle,
      label: l10n.adminCreatorRejectReason,
      confirmLabel: l10n.adminCreatorReject,
      requiredMessage: l10n.adminReasonRequired,
      destructive: true,
    );
    if (reason == null || c.id == null) return;
    await ref.read(adminActionsProvider.notifier).rejectCreator(c.id!, reason);
  }

  Future<void> _toggleExemption(AdminCreatorView c) async {
    final l10n = AppLocalizations.of(context);
    final id = c.id;
    if (id == null) return;
    final exempt = c.withholdingExempt ?? false;
    final ok = await showAdminConfirm(
      context,
      title: exempt
          ? l10n.adminCreatorUnexemptTitle
          : l10n.adminCreatorExemptTitle,
      body: exempt
          ? l10n.adminCreatorUnexemptBody
          : l10n.adminCreatorExemptBody,
      confirmLabel: exempt
          ? l10n.adminCreatorUnexempt
          : l10n.adminCreatorExempt,
    );
    if (!ok) return;
    await ref
        .read(adminActionsProvider.notifier)
        .setWithholdingExempt(id, exempt: !exempt);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final list = ref.watch(adminCreatorsProvider(_status));
    final action = ref.watch(adminActionsProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navCreators)),
      body: Column(
        children: [
          AdminFilterChips<VerificationStatus>(
            selected: _status,
            onSelected: (s) => setState(() => _status = s),
            options: [
              for (final s in const [
                VerificationStatus.PENDING,
                VerificationStatus.VERIFIED,
                VerificationStatus.REJECTED,
              ])
                (s, verificationLabel(l10n, s)),
            ],
          ),
          if (action.failure != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: FailureBanner(failure: action.failure),
            ),
          Expanded(
            child: AdminPagedList<AdminCreatorView>(
              value: list,
              onRetry: () => ref.invalidate(adminCreatorsProvider(_status)),
              onLoadMore: () => unawaited(
                ref.read(adminCreatorsProvider(_status).notifier).fetchMore(),
              ),
              emptyMessage: l10n.adminCreatorsEmpty,
              emptyIcon: Icons.people_outline,
              itemBuilder: (context, c) {
                final status =
                    c.verificationStatus ??
                    VerificationStatus.unknownDefaultOpenApi;
                final range = formatMoneyRange(
                  c.rateMin,
                  c.rateMax,
                  currency: c.currency,
                  locale: locale,
                );
                final busy = action.isSubmitting;
                return AdminCard(
                  title: c.displayName ?? c.username ?? '',
                  subtitle: l10n.adminCreatorSubtitle(
                    c.username ?? '',
                    creativeRoleLabel(
                      l10n,
                      c.primaryRole ?? CreativeRole.unknownDefaultOpenApi,
                    ),
                  ),
                  badge: StatusBadge(
                    label: verificationLabel(l10n, status),
                    tone: verificationTone(status),
                  ),
                  details: [
                    if ((c.country ?? '').isNotEmpty) c.country!,
                    if (c.budgetTier != null)
                      budgetTierLabel(l10n, c.budgetTier!),
                    ?range,
                    if (c.withholdingExempt ?? false)
                      l10n.adminCreatorExemptBadge,
                  ],
                  actions: [
                    if (status != VerificationStatus.VERIFIED)
                      AppButton(
                        label: l10n.adminCreatorApprove,
                        icon: Icons.verified_outlined,
                        onPressed: busy ? null : () => unawaited(_approve(c)),
                      ),
                    if (status != VerificationStatus.REJECTED)
                      AppButton(
                        label: l10n.adminCreatorReject,
                        variant: AppButtonVariant.secondary,
                        onPressed: busy ? null : () => unawaited(_reject(c)),
                      ),
                    if (status == VerificationStatus.VERIFIED)
                      AppButton(
                        label: (c.withholdingExempt ?? false)
                            ? l10n.adminCreatorUnexempt
                            : l10n.adminCreatorExempt,
                        variant: AppButtonVariant.text,
                        onPressed: busy
                            ? null
                            : () => unawaited(_toggleExemption(c)),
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
