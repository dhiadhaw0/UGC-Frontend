import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/core/format/percent.dart';
import 'package:yougc/core/payments/payment_sheet_service.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/inline_async_view.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_effects.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/payment/application/pay_controller.dart';
import 'package:yougc/features/subscription/application/subscription_providers.dart';
import 'package:yougc/features/subscription/presentation/subscription_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Mon abonnement (marque) : la formule en cours, la commission réellement
/// appliquée comparée à la commission standard, et les formules qu'on peut
/// payer pour un mois. Prix, taux et dates sont ceux du serveur ; rien n'est
/// calculé ici. Pas de prélèvement automatique : chaque mois se paie à la main.
class SubscriptionPage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.subscriptionTitle)),
      body: AsyncValueView<MySubscriptionView>(
        value: ref.watch(mySubscriptionProvider),
        onRetry: () => ref.invalidate(mySubscriptionProvider),
        errorMessage: (e) => errorMessageOf(l10n, e),
        data: (mine) => _Body(mine: mine),
      ),
    );
  }
}

class _Body extends ConsumerStatefulWidget {
  const new({required this.mine});

  final MySubscriptionView mine;

  @override
  ConsumerState<_Body> createState() => _BodyState();
}

class _BodyState extends ConsumerState<_Body> {
  String? _planId;

  /// Garde le contrôleur de paiement en vie dès le départ : sans écouteur, un
  /// provider `autoDispose` serait détruit pendant l'attente de la réponse.
  ProviderSubscription<PayState>? _keepAlive;

  @override
  void dispose() {
    _keepAlive?.close();
    super.dispose();
  }

  Future<void> _pay(SubscriptionPlanView plan) async {
    final l10n = AppLocalizations.of(context);
    final id = plan.id;
    if (id == null) return;
    final locale = Localizations.localeOf(context).languageCode;
    final amount = formatMoney(
      plan.monthlyPrice ?? 0,
      currency: plan.currency,
      locale: locale,
    );
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.subscriptionConfirmTitle),
        content: Text(l10n.subscriptionConfirmBody(plan.name ?? '', amount)),
        actions: [
          AppButton(
            label: l10n.commonCancel,
            variant: AppButtonVariant.text,
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
          AppButton(
            label: l10n.subscriptionConfirmAction,
            onPressed: () => Navigator.of(dialogContext).pop(true),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    setState(() => _planId = id);
    _keepAlive?.close();
    _keepAlive = ref.listenManual(
      subscriptionPayControllerProvider(id),
      (_, _) {},
    );
    await ref.read(subscriptionPayControllerProvider(id).notifier).pay();
    if (!mounted) return;
    if (ref.read(subscriptionPayControllerProvider(id)).phase ==
        PayPhase.succeeded) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.subscriptionPaid)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final mine = widget.mine;
    final current = mine.current;
    final next = mine.next;
    final supported = ref.watch(paymentSheetServiceProvider).isSupported;
    final plans = ref.watch(offeredPlansProvider);
    final payId = _planId;
    final pay = payId == null
        ? const PayState()
        : ref.watch(subscriptionPayControllerProvider(payId));

    String date(DateTime? d) =>
        d == null ? '' : shortDate(context, d.toLocal());
    String period(SubscriptionView v) =>
        l10n.subscriptionPeriod(date(v.periodStart), date(v.periodEnd));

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
                Text(l10n.subscriptionIntro, style: context.text.bodyMedium),
                const SizedBox(height: AppSpacing.lg),
                // ------------------------------------------- formule en cours
                DecoratedBox(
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                l10n.subscriptionCurrentTitle,
                                style: context.text.labelLarge?.copyWith(
                                  color: AppPalette.parchmentDim,
                                ),
                              ),
                            ),
                            if (current != null)
                              StatusBadge(
                                label: subscriptionStatusLabel(
                                  l10n,
                                  current.status,
                                ),
                                tone: subscriptionStatusTone(current.status),
                              ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        if (current == null)
                          Text(
                            l10n.subscriptionNone,
                            style: context.text.bodyLarge?.copyWith(
                              color: AppPalette.cream,
                            ),
                          )
                        else ...[
                          Text(
                            current.planName ?? '',
                            style: context.text.headlineMedium?.copyWith(
                              color: AppPalette.cream,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          Text(
                            period(current),
                            style: context.text.bodyMedium?.copyWith(
                              color: AppPalette.parchmentDim,
                            ),
                          ),
                        ],
                        if (next != null) ...[
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            l10n.subscriptionNextPaid(
                              date(next.periodStart),
                              date(next.periodEnd),
                            ),
                            style: context.text.bodyMedium?.copyWith(
                              color: AppPalette.parchmentDim,
                            ),
                          ),
                        ],
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          l10n.subscriptionEffectiveRate(
                            formatPercent(
                              mine.effectiveCommissionPercent ?? 0,
                              locale: locale,
                            ),
                          ),
                          style: context.text.titleSmall?.copyWith(
                            color: AppPalette.sun,
                          ),
                        ),
                        Text(
                          l10n.subscriptionStandardRate(
                            formatPercent(
                              mine.standardCommissionPercent ?? 0,
                              locale: locale,
                            ),
                          ),
                          style: context.text.bodySmall?.copyWith(
                            color: AppPalette.parchmentDim,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                // ------------------------------------------------- formules
                Text(
                  l10n.subscriptionPlansTitle,
                  style: context.text.titleMedium,
                ),
                const SizedBox(height: AppSpacing.sm),
                if (current != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: Text(
                      l10n.subscriptionChangeLater,
                      style: context.text.bodySmall,
                    ),
                  ),
                _Feedback(state: pay),
                if (pay.phase == PayPhase.confirming)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: Text(l10n.payConfirming),
                  ),
                InlineAsyncView<List<SubscriptionPlanView>>(
                  value: plans,
                  onRetry: () => ref.invalidate(offeredPlansProvider),
                  errorMessage: (e) => errorMessageOf(l10n, e),
                  data: (list) {
                    if (list.isEmpty) return Text(l10n.subscriptionPlansNone);
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (final plan in list)
                          Padding(
                            padding: const EdgeInsets.only(
                              bottom: AppSpacing.md,
                            ),
                            child: _PlanCard(
                              plan: plan,
                              isCurrent: current?.planId == plan.id,
                              // Aide seulement : le serveur tranche (409).
                              enabled:
                                  supported &&
                                  next == null &&
                                  (current == null ||
                                      current.planId == plan.id),
                              busy: pay.isBusy && payId == plan.id,
                              timedOut:
                                  pay.phase == PayPhase.timedOut &&
                                  payId == plan.id,
                              onPay: () => unawaited(_pay(plan)),
                              onRecheck: () {
                                final id = payId;
                                if (id == null) return;
                                unawaited(
                                  ref
                                      .read(
                                        subscriptionPayControllerProvider(id)
                                            .notifier,
                                      )
                                      .recheck(),
                                );
                              },
                            ),
                          ),
                      ],
                    );
                  },
                ),
                if (!supported) Text(l10n.payUnsupported),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _PlanCard extends StatelessWidget {
  const new({
    required this.plan,
    required this.isCurrent,
    required this.enabled,
    required this.busy,
    required this.timedOut,
    required this.onPay,
    required this.onRecheck,
  });

  final SubscriptionPlanView plan;
  final bool isCurrent;
  final bool enabled;
  final bool busy;
  final bool timedOut;
  final VoidCallback onPay;
  final VoidCallback onRecheck;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(plan.name ?? '', style: context.text.titleMedium),
            if ((plan.description ?? '').isNotEmpty) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(plan.description!, style: context.text.bodyMedium),
            ],
            const SizedBox(height: AppSpacing.sm),
            Text(
              l10n.subscriptionPlanPrice(
                formatMoney(
                  plan.monthlyPrice ?? 0,
                  currency: plan.currency,
                  locale: locale,
                ),
              ),
              style: context.text.headlineSmall,
            ),
            Text(
              l10n.subscriptionPlanRate(
                formatPercent(plan.commissionPercent ?? 0, locale: locale),
              ),
              style: context.text.bodyMedium,
            ),
            const SizedBox(height: AppSpacing.md),
            if (timedOut)
              AppButton(
                label: l10n.payRecheck,
                expand: true,
                onPressed: onRecheck,
              )
            else
              AppButton(
                label: isCurrent
                    ? l10n.subscriptionRenew
                    : l10n.subscriptionSubscribe,
                icon: Icons.lock_outline,
                expand: true,
                isLoading: busy,
                onPressed: enabled && !busy ? onPay : null,
              ),
          ],
        ),
      ),
    );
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
      child: FailureBannerMessage(
        message:
            text ??
            (failure!.code == 'PAYMENT_UNSUPPORTED'
                ? l10n.payUnsupported
                : failureMessage(l10n, failure)),
      ),
    );
  }
}
