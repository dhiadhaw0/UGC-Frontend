import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/confirm_dialog.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/admin/presentation/admin_dialogs.dart';
import 'package:yougc/features/auth/application/current_user.dart';
import 'package:yougc/features/contracts/application/contracts_providers.dart';
import 'package:yougc/features/contracts/presentation/contract_dialogs.dart';
import 'package:yougc/features/contracts/presentation/contract_labels.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Un contrat : conditions, texte, signatures et empreinte ; la marque le
/// prépare, le propose en le signant, puis le créateur le signe ou le refuse.
class ContractPage extends ConsumerStatefulWidget {
  const new({required this.bookingId, required this.contractId, super.key});

  final String bookingId;
  final String contractId;

  @override
  ConsumerState<ContractPage> createState() => _ContractPageState();
}

class _ContractPageState extends ConsumerState<ContractPage> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(contractActionsProvider.notifier).reset();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = contractProvider((
      bookingId: widget.bookingId,
      contractId: widget.contractId,
    ));
    ref.watch(contractActionsProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.contractsTitle)),
      body: AsyncValueView<ContractView>(
        value: ref.watch(provider),
        onRetry: () => ref.invalidate(provider),
        errorMessage: (e) =>
            isNotFoundFailure(e) ? l10n.errorNotFound : errorMessageOf(l10n, e),
        data: (c) => _Detail(bookingId: widget.bookingId, contract: c),
      ),
    );
  }
}

class _Detail extends ConsumerWidget {
  const new({required this.bookingId, required this.contract});

  final String bookingId;
  final ContractView contract;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final isBrand = ref.watch(currentRoleProvider) == AppRole.brand;
    final actions = ref.read(contractActionsProvider.notifier);
    final state = ref.watch(contractActionsProvider);
    final status = contract.status ?? ContractStatus.unknownDefaultOpenApi;
    final id = contract.id ?? '';
    final fee = contract.fee;
    final months = contract.usageMonths;
    final codes = contract.territoryCodes ?? const <String>[];
    final scopes = [
      for (final s in contract.usageScopes ?? const <UsageScope>[])
        usageScopeLabel(l10n, s),
    ];

    Future<void> editDraft() async {
      await context.push(AppRoutes.brandContractEdit(bookingId, id));
    }

    Future<void> remove() async {
      final ok = await showConfirmDialog(
        context,
        title: l10n.contractDeleteTitle,
        confirmLabel: l10n.commonDelete,
        destructive: true,
      );
      if (ok && await actions.delete(bookingId, id) && context.mounted) {
        // Ouvert par un lien : rien à dépiler, on retourne à la liste.
        if (context.canPop()) {
          context.pop();
        } else {
          context.go(AppRoutes.brandContracts(bookingId));
        }
      }
    }

    Future<void> propose() async {
      final name = await showSignDialog(
        context,
        title: l10n.contractProposeTitle,
        body: '${l10n.contractProposeBody}\n\n${l10n.contractSignBody}',
        confirmLabel: l10n.contractSignAndPropose,
      );
      if (name != null) await actions.propose(bookingId, id, name);
    }

    Future<void> withdraw() async {
      final ok = await showConfirmDialog(
        context,
        title: l10n.contractWithdrawTitle,
        body: l10n.contractWithdrawBody,
        confirmLabel: l10n.contractWithdraw,
        destructive: true,
      );
      if (ok) await actions.withdraw(bookingId, id);
    }

    Future<void> sign() async {
      final name = await showSignDialog(
        context,
        title: l10n.contractSignTitle,
        body: l10n.contractSignBody,
        confirmLabel: l10n.contractSign,
      );
      if (name != null) await actions.sign(bookingId, id, name);
    }

    Future<void> decline() async {
      final reason = await showReasonDialog(
        context,
        title: l10n.contractDeclineTitle,
        label: l10n.contractDeclineReason,
        confirmLabel: l10n.contractDecline,
        requiredMessage: l10n.contractDeclineRequired,
        destructive: true,
      );
      if (reason != null) await actions.decline(bookingId, id, reason);
    }

    Future<void> pdf() async {
      final saved = await actions.downloadPdf(bookingId, id);
      if (saved && context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.contractPdfSaved)));
      }
    }

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppBreakpoints.contentMax,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FailureBanner(failure: state.failure),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        contract.title ?? '',
                        style: context.text.titleLarge,
                      ),
                    ),
                    StatusBadge(
                      label: contractStatusLabel(l10n, status),
                      tone: contractStatusTone(status),
                    ),
                  ],
                ),
                Text(
                  '${contract.creatorName ?? ''} · '
                  '${l10n.contractVersion(contract.version ?? 1)}',
                  style: context.text.bodyMedium,
                ),
                if (status == ContractStatus.DECLINED &&
                    (contract.declineReason ?? '').isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.sm),
                  FailureBannerMessage(
                    message: l10n.contractDeclinedReason(
                      contract.declineReason!,
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    if (isBrand && status == ContractStatus.DRAFT) ...[
                      AppButton(
                        label: l10n.contractSignAndPropose,
                        icon: Icons.draw_outlined,
                        isLoading: state.isSubmitting,
                        onPressed: () => unawaited(propose()),
                      ),
                      AppButton(
                        label: l10n.contractEdit,
                        icon: Icons.edit_outlined,
                        variant: AppButtonVariant.secondary,
                        onPressed: () => unawaited(editDraft()),
                      ),
                      AppButton(
                        label: l10n.contractDelete,
                        icon: Icons.delete_outline,
                        variant: AppButtonVariant.text,
                        onPressed: () => unawaited(remove()),
                      ),
                    ],
                    if (isBrand && status == ContractStatus.PROPOSED)
                      AppButton(
                        label: l10n.contractWithdraw,
                        icon: Icons.undo,
                        variant: AppButtonVariant.secondary,
                        onPressed: () => unawaited(withdraw()),
                      ),
                    if (!isBrand && status == ContractStatus.PROPOSED) ...[
                      AppButton(
                        label: l10n.contractSign,
                        icon: Icons.draw_outlined,
                        isLoading: state.isSubmitting,
                        onPressed: () => unawaited(sign()),
                      ),
                      AppButton(
                        label: l10n.contractDecline,
                        icon: Icons.close,
                        variant: AppButtonVariant.secondary,
                        onPressed: () => unawaited(decline()),
                      ),
                    ],
                    AppButton(
                      label: l10n.contractPdf,
                      icon: Icons.picture_as_pdf_outlined,
                      variant: AppButtonVariant.text,
                      onPressed: () => unawaited(pdf()),
                    ),
                  ],
                ),
                MarketSectionTitle(l10n.contractTerms),
                _Line(l10n.contractScopes, scopes.join(', ')),
                _Line(
                  l10n.contractTerritory,
                  codes.isEmpty ? l10n.contractWorldwide : codes.join(', '),
                ),
                _Line(
                  l10n.contractDuration,
                  (contract.perpetual ?? false) || months == null
                      ? l10n.contractPerpetual
                      : l10n.contractMonths(months),
                ),
                _Line(
                  l10n.contractExclusivity,
                  (contract.exclusivityMonths ?? 0) == 0
                      ? l10n.contractNoExclusivity
                      : [
                          l10n.contractMonths(contract.exclusivityMonths!),
                          if ((contract.exclusivityNote ?? '').isNotEmpty)
                            contract.exclusivityNote!,
                        ].join(' · '),
                ),
                if (fee != null)
                  _Line(
                    l10n.contractFee,
                    formatMoney(
                      fee,
                      currency: contract.currency,
                      locale: locale,
                    ),
                  ),
                MarketSectionTitle(l10n.contractText),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: SelectableText(
                      contract.body ?? '',
                      style: context.text.bodyMedium,
                    ),
                  ),
                ),
                MarketSectionTitle(l10n.contractSignaturesTitle),
                if ((contract.signatures ?? const []).isEmpty)
                  Text(l10n.contractNoSignature),
                for (final s
                    in contract.signatures ?? const <ContractSignatureView>[])
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                    child: Text(
                      l10n.contractSignatureLine(
                        s.role == 'BRAND'
                            ? l10n.contractRoleBrand
                            : l10n.contractRoleCreator,
                        s.signedName ?? '',
                        s.signedAt == null
                            ? ''
                            : shortDate(context, s.signedAt!.toLocal()),
                      ),
                    ),
                  ),
                if ((contract.contentHash ?? '').isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    l10n.contractFingerprint,
                    style: context.text.labelLarge,
                  ),
                  SelectableText(
                    contract.contentHash!,
                    style: context.text.bodySmall,
                  ),
                  Text(
                    l10n.contractFingerprintHelp,
                    style: context.text.bodySmall?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.xl),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Line extends StatelessWidget {
  const new(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.xs),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 2, child: Text(label, style: context.text.labelLarge)),
        Expanded(flex: 3, child: Text(value)),
      ],
    ),
  );
}
