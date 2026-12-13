import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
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

  /// Créateurs cochés pour une décision par lot (profils en attente seulement).
  final Set<String> _selected = {};

  /// Le serveur accepte 50 créateurs par lot au plus.
  static const _batchMax = 50;

  void _toggle(String id, {required bool on}) => setState(() {
    if (on) {
      if (_selected.length < _batchMax) _selected.add(id);
    } else {
      _selected.remove(id);
    }
  });

  Future<void> _decideBatch(
    List<AdminCreatorView> shown, {
    required bool approve,
  }) async {
    final l10n = AppLocalizations.of(context);
    final ids = _selected.toList();
    if (ids.isEmpty) return;
    String? reason;
    if (approve) {
      final ok = await showAdminConfirm(
        context,
        title: l10n.adminBatchApproveTitle(ids.length),
        body: l10n.adminBatchBody,
        confirmLabel: l10n.adminBatchApprove,
      );
      if (!ok) return;
    } else {
      reason = await showReasonDialog(
        context,
        title: l10n.adminBatchRejectTitle(ids.length),
        body: l10n.adminBatchBody,
        label: l10n.adminCreatorRejectReason,
        confirmLabel: l10n.adminBatchReject,
        requiredMessage: l10n.adminReasonRequired,
        destructive: true,
      );
      if (reason == null) return;
    }
    final result = await ref
        .read(adminActionsProvider.notifier)
        .verifyBatch(
          ids,
          decision: approve
              ? VerificationStatus.VERIFIED
              : VerificationStatus.REJECTED,
          reason: reason,
        );
    if (result == null || !mounted) return;
    final names = {
      for (final c in shown)
        if (c.id != null) c.id!: c.displayName ?? c.username ?? shortId(c.id),
    };
    setState(_selected.clear);
    await showDialog<void>(
      context: context,
      builder: (_) => _BatchResultDialog(result: result, names: names),
    );
  }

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
    final shown = list.value?.items ?? const <AdminCreatorView>[];
    final selectable = _status == VerificationStatus.PENDING;
    final busy = action.isSubmitting;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navCreators)),
      body: Column(
        children: [
          AdminFilterChips<VerificationStatus>(
            selected: _status,
            onSelected: (s) => setState(() {
              _status = s;
              _selected.clear();
            }),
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
          if (selectable && shown.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Wrap(
                  spacing: AppSpacing.sm,
                  children: [
                    ActionChip(
                      label: Text(l10n.adminBatchSelectAll),
                      onPressed: () => setState(() {
                        for (final c in shown) {
                          if (c.id != null && _selected.length < _batchMax) {
                            _selected.add(c.id!);
                          }
                        }
                      }),
                    ),
                    if (_selected.isNotEmpty)
                      ActionChip(
                        label: Text(l10n.adminBatchClear),
                        onPressed: () => setState(_selected.clear),
                      ),
                  ],
                ),
              ),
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
                final id = c.id;
                return AdminCard(
                  title: c.displayName ?? c.username ?? '',
                  selected: selectable && id != null
                      ? _selected.contains(id)
                      : null,
                  onSelected: busy || id == null
                      ? null
                      : (on) => _toggle(id, on: on),
                  selectLabel: l10n.adminBatchSelectOne(
                    c.displayName ?? c.username ?? '',
                  ),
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
          if (_selected.isNotEmpty)
            Material(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(l10n.adminBatchSelected(_selected.length)),
                    AppButton(
                      label: l10n.adminBatchApprove,
                      icon: Icons.verified_outlined,
                      onPressed: busy
                          ? null
                          : () => unawaited(_decideBatch(shown, approve: true)),
                    ),
                    AppButton(
                      label: l10n.adminBatchReject,
                      variant: AppButtonVariant.secondary,
                      onPressed: busy
                          ? null
                          : () =>
                                unawaited(_decideBatch(shown, approve: false)),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Résultat d'un lot : combien ont été traités et, pour chaque échec, le motif
/// donné par le serveur (les autres créateurs ont été traités quand même).
class _BatchResultDialog extends StatelessWidget {
  const new({required this.result, required this.names});

  final BatchVerifyCreatorsResult result;
  final Map<String, String> names;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final failures = (result.results ?? const <BatchVerifyOutcome>[])
        .where((r) => !(r.ok ?? false))
        .toList();
    return AlertDialog(
      title: Text(l10n.adminBatchResultTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.adminBatchResultSummary(
                result.succeeded ?? 0,
                result.failed ?? failures.length,
              ),
            ),
            for (final f in failures)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.sm),
                child: Text(
                  l10n.adminBatchResultFailureLine(
                    names[f.creatorId] ?? shortId(f.creatorId),
                    failureMessage(
                      l10n,
                      ApiFailure(
                        kind: FailureKind.server,
                        status: 422,
                        code: f.code,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
      actions: [
        AppButton(
          label: l10n.commonClose,
          variant: AppButtonVariant.text,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}
