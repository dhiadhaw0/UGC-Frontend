import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/confirm_dialog.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_effects.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/wallet/application/wallet_providers.dart';
import 'package:yougc/features/wallet/presentation/wallet_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Mon portefeuille (créateur) : comment je suis payé, mon solde, mon compte
/// bancaire et mes retraits. Tous les montants et statuts sont ceux du serveur ;
/// l'écran n'additionne ni ne décide rien (un retrait trop grand est refusé par
/// le serveur, qui renvoie son message).
class WalletPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<WalletPage> createState() => _WalletPageState();
}

class _WalletPageState extends ConsumerState<WalletPage> {
  @override
  void initState() {
    super.initState();
    // L'état des actions est partagé : on repart d'un écran propre.
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(walletActionsProvider.notifier).reset();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.walletTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.history_rounded),
            tooltip: l10n.walletHistory,
            onPressed: () =>
                unawaited(context.push(AppRoutes.creatorWalletHistory)),
          ),
        ],
      ),
      body: AsyncValueView<WalletView>(
        value: ref.watch(walletProvider),
        onRetry: () => ref.invalidate(walletProvider),
        errorMessage: (e) => errorMessageOf(l10n, e),
        data: (wallet) => _WalletBody(wallet: wallet),
      ),
    );
  }
}

class _WalletBody extends ConsumerWidget {
  const new({required this.wallet});

  final WalletView wallet;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final actions = ref.watch(walletActionsProvider);
    final busy = actions.isSubmitting;
    final mode = wallet.payoutMode ?? PayoutMode.STRIPE;
    final balances = wallet.balances ?? const <WalletBalance>[];
    final bank = wallet.bankAccount;
    final open = wallet.openWithdrawal;
    final min = wallet.minWithdrawal ?? 0;

    String money(num v, String? currency) =>
        formatMoney(v, currency: currency, locale: locale);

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
                FailureBanner(failure: actions.failure),
                Text(l10n.walletIntro, style: context.text.bodyMedium),
                const SizedBox(height: AppSpacing.lg),
                // ---------------------------------------------------- solde
                _BalanceCard(
                  title: l10n.walletBalanceTitle,
                  empty: balances.isEmpty ? l10n.walletNoBalance : null,
                  lines: [
                    for (final b in balances)
                      (
                        money(b.available ?? 0, b.currency),
                        (b.pending ?? 0) > 0
                            ? l10n.walletPending(money(b.pending!, b.currency))
                            : null,
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                // ---------------------------------------------------- mode
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.walletModeTitle,
                          style: context.text.titleMedium,
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Wrap(
                          spacing: AppSpacing.sm,
                          children: [
                            ChoiceChip(
                              label: Text(l10n.walletModeStripe),
                              selected: mode == PayoutMode.STRIPE,
                              // Une puce sélectionnée reste active (rien à faire) :
                              // désactivée, le framework l'affiche en grisé.
                              onSelected: busy
                                  ? null
                                  : (_) {
                                      if (mode == PayoutMode.STRIPE) return;
                                      unawaited(
                                        ref
                                            .read(
                                              walletActionsProvider.notifier,
                                            )
                                            .setMode(PayoutMode.STRIPE),
                                      );
                                    },
                            ),
                            ChoiceChip(
                              label: Text(l10n.walletModeWallet),
                              selected: mode == PayoutMode.WALLET,
                              onSelected: busy
                                  ? null
                                  : (_) {
                                      if (mode == PayoutMode.WALLET) return;
                                      unawaited(
                                        ref
                                            .read(
                                              walletActionsProvider.notifier,
                                            )
                                            .setMode(PayoutMode.WALLET),
                                      );
                                    },
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          mode == PayoutMode.WALLET
                              ? l10n.walletModeWalletHint
                              : l10n.walletModeStripeHint,
                          style: context.text.bodyMedium,
                        ),
                        if (mode == PayoutMode.WALLET &&
                            !(wallet.stripeReady ?? false)) ...[
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            l10n.walletStripeNotReady,
                            style: context.text.bodySmall,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                // ---------------------------------------------------- compte
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          l10n.walletBankTitle,
                          style: context.text.titleMedium,
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        if (bank == null)
                          Text(l10n.walletBankNone)
                        else ...[
                          Text(bank.holderName ?? ''),
                          if ((bank.bankName ?? '').isNotEmpty)
                            Text(bank.bankName!),
                          Text(l10n.walletBankLast4(bank.accountLast4 ?? '')),
                        ],
                        const SizedBox(height: AppSpacing.md),
                        AppButton(
                          label: bank == null
                              ? l10n.walletBankAdd
                              : l10n.walletBankEdit,
                          icon: Icons.account_balance_outlined,
                          variant: AppButtonVariant.secondary,
                          onPressed: busy
                              ? null
                              : () => unawaited(_editBank(context, ref, bank)),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                // ---------------------------------------------------- retrait
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          l10n.walletWithdrawTitle,
                          style: context.text.titleMedium,
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        if (open != null) ...[
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  l10n.walletOpenBody(
                                    money(open.amount ?? 0, open.currency),
                                  ),
                                ),
                              ),
                              StatusBadge(
                                label: withdrawalStatusLabel(l10n, open.status),
                                tone: withdrawalStatusTone(open.status),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.md),
                          AppButton(
                            label: l10n.walletCancel,
                            variant: AppButtonVariant.destructive,
                            isLoading: busy,
                            onPressed: busy || open.id == null
                                ? null
                                : () => unawaited(
                                    _cancel(context, ref, open.id!),
                                  ),
                          ),
                        ] else ...[
                          Text(l10n.walletWithdrawHelp),
                          if (min > 0)
                            Padding(
                              padding: const EdgeInsets.only(
                                top: AppSpacing.xs,
                              ),
                              child: Text(
                                l10n.walletWithdrawMin(
                                  money(
                                    min,
                                    balances.isEmpty
                                        ? null
                                        : balances.first.currency,
                                  ),
                                ),
                              ),
                            ),
                          if (bank == null)
                            Padding(
                              padding: const EdgeInsets.only(
                                top: AppSpacing.xs,
                              ),
                              child: Text(l10n.walletWithdrawNeedsBank),
                            ),
                          const SizedBox(height: AppSpacing.md),
                          AppButton(
                            label: l10n.walletWithdrawAction,
                            icon: Icons.south_west_rounded,
                            isLoading: busy,
                            onPressed:
                                busy ||
                                    bank == null ||
                                    !balances.any((b) => (b.available ?? 0) > 0)
                                ? null
                                : () => unawaited(
                                    _withdraw(context, ref, balances),
                                  ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _editBank(
    BuildContext context,
    WidgetRef ref,
    WalletBankAccountView? current,
  ) async {
    final request = await showDialog<WalletBankAccountRequest>(
      context: context,
      builder: (_) => _BankDialog(current: current),
    );
    if (request == null) return;
    final ok = await ref
        .read(walletActionsProvider.notifier)
        .saveBankAccount(request);
    if (ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).commonSaved)),
      );
    }
  }

  Future<void> _withdraw(
    BuildContext context,
    WidgetRef ref,
    List<WalletBalance> balances,
  ) async {
    final result = await showDialog<({num amount, String currency})>(
      context: context,
      builder: (_) => _WithdrawDialog(balances: balances),
    );
    if (result == null) return;
    final ok = await ref
        .read(walletActionsProvider.notifier)
        .withdraw(amount: result.amount, currency: result.currency);
    if (ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).walletWithdrawSent),
        ),
      );
    }
  }

  Future<void> _cancel(BuildContext context, WidgetRef ref, String id) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showConfirmDialog(
      context,
      title: l10n.walletCancelTitle,
      body: l10n.walletCancelBody,
      confirmLabel: l10n.walletCancel,
      destructive: true,
    );
    if (ok) await ref.read(walletActionsProvider.notifier).cancel(id);
  }
}

class _BankDialog extends StatefulWidget {
  const new({required this.current});

  final WalletBankAccountView? current;

  @override
  State<_BankDialog> createState() => _BankDialogState();
}

class _BankDialogState extends State<_BankDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _holder = TextEditingController(text: widget.current?.holderName);
  late final _bank = TextEditingController(text: widget.current?.bankName);
  final _number = TextEditingController();

  @override
  void dispose() {
    _holder.dispose();
    _bank.dispose();
    _number.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.walletBankTitle),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppTextField(
                label: l10n.walletBankHolder,
                controller: _holder,
                maxLength: 120,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.requiredText(v, maxLength: 120),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              AppTextField(
                label: l10n.fieldOptional(l10n.walletBankName),
                controller: _bank,
                maxLength: 120,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.optionalText(v, maxLength: 120),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              AppTextField(
                label: l10n.walletBankNumber,
                helperText: l10n.walletBankNumberHelp,
                controller: _number,
                maxLength: 40,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.requiredText(v, maxLength: 40),
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        AppButton(
          label: l10n.commonCancel,
          variant: AppButtonVariant.text,
          onPressed: () => Navigator.of(context).pop(),
        ),
        AppButton(
          label: l10n.commonSave,
          onPressed: () {
            if (!(_formKey.currentState?.validate() ?? false)) return;
            final bank = _bank.text.trim();
            Navigator.of(context).pop(
              WalletBankAccountRequest(
                holderName: _holder.text.trim(),
                bankName: bank.isEmpty ? null : bank,
                accountNumber: _number.text.trim(),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _WithdrawDialog extends StatefulWidget {
  const new({required this.balances});

  final List<WalletBalance> balances;

  @override
  State<_WithdrawDialog> createState() => _WithdrawDialogState();
}

class _WithdrawDialogState extends State<_WithdrawDialog> {
  final _formKey = GlobalKey<FormState>();
  final _amount = TextEditingController();
  late String _currency = _withFunds.first.currency ?? 'EUR';

  List<WalletBalance> get _withFunds => [
    for (final b in widget.balances)
      if ((b.available ?? 0) > 0) b,
  ];

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final funds = _withFunds;
    final available = funds
        .where((b) => b.currency == _currency)
        .map((b) => b.available ?? 0)
        .firstOrNull;
    return AlertDialog(
      title: Text(l10n.walletWithdrawAction),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (funds.length > 1)
                Wrap(
                  spacing: AppSpacing.sm,
                  children: [
                    for (final b in funds)
                      ChoiceChip(
                        label: Text(b.currency ?? ''),
                        selected: _currency == b.currency,
                        onSelected: (_) =>
                            setState(() => _currency = b.currency ?? _currency),
                      ),
                  ],
                ),
              if (available != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Text(
                    l10n.walletBalanceAvailable(
                      formatMoney(
                        available,
                        currency: _currency,
                        locale: locale,
                      ),
                    ),
                  ),
                ),
              AppTextField(
                label: l10n.walletWithdrawAmount,
                helperText: _currency,
                controller: _amount,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: validatorFor(l10n, FormValidators.requiredMoney),
              ),
            ],
          ),
        ),
      ),
      actions: [
        AppButton(
          label: l10n.commonCancel,
          variant: AppButtonVariant.text,
          onPressed: () => Navigator.of(context).pop(),
        ),
        AppButton(
          label: l10n.walletWithdrawAction,
          onPressed: () {
            if (!(_formKey.currentState?.validate() ?? false)) return;
            final amount = FormValidators.parseMoney(_amount.text);
            if (amount == null) return;
            Navigator.of(context).pop((amount: amount, currency: _currency));
          },
        ),
      ],
    );
  }
}

/// Solde : grande carte noire à lueur dorée. Les montants sont ceux du serveur.
class _BalanceCard extends StatelessWidget {
  const new({required this.title, required this.lines, this.empty});

  final String title;
  final String? empty;
  final List<(String, String?)> lines;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadii.lg),
        boxShadow: AppShadows.soft(context.theme.brightness),
        gradient: const RadialGradient(
          center: AlignmentDirectional.topEnd,
          radius: 1.2,
          colors: [Color(0x66FFCC1F), AppPalette.ink],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Row(
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: AppGradients.sun,
                borderRadius: BorderRadius.circular(AppRadii.md),
              ),
              child: const Padding(
                padding: EdgeInsets.all(AppSpacing.md),
                child: ExcludeSemantics(
                  child: Icon(
                    Icons.account_balance_wallet_rounded,
                    color: AppPalette.ink,
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: context.text.labelLarge?.copyWith(
                      color: AppPalette.parchmentDim,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  if (empty != null)
                    Text(
                      empty!,
                      style: context.text.bodyMedium?.copyWith(
                        color: AppPalette.cream,
                      ),
                    )
                  else
                    for (final (amount, pending) in lines) ...[
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(
                          amount,
                          maxLines: 1,
                          style: context.text.displaySmall?.copyWith(
                            color: AppPalette.cream,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      if (pending != null)
                        Text(
                          pending,
                          style: context.text.bodyMedium?.copyWith(
                            color: AppPalette.parchmentDim,
                          ),
                        ),
                      const SizedBox(height: AppSpacing.sm),
                    ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
