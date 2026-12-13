import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/percent.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/ink_card.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/rewards/application/rewards_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// « Offres et parrainage » (marque) : la commission appliquée aujourd'hui, un
/// code promo à activer, mes remises et mon code de parrainage. Ce sont des
/// remises de commission financées par la plateforme : taux, périodes et
/// compteurs sont ceux du serveur, l'app n'en calcule aucun.
class RewardsPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<RewardsPage> createState() => _RewardsPageState();
}

class _RewardsPageState extends ConsumerState<RewardsPage> {
  final _promo = TextEditingController();
  final _referral = TextEditingController();
  final _promoKey = GlobalKey<FormState>();
  final _referralKey = GlobalKey<FormState>();
  String? _done;

  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(rewardsActionsProvider.notifier).reset();
      }),
    );
  }

  @override
  void dispose() {
    _promo.dispose();
    _referral.dispose();
    super.dispose();
  }

  Future<void> _redeem() async {
    if (!(_promoKey.currentState?.validate() ?? false)) return;
    final l10n = AppLocalizations.of(context);
    final ok = await ref
        .read(rewardsActionsProvider.notifier)
        .redeem(_promo.text.trim());
    if (ok && mounted) {
      _promo.clear();
      setState(() => _done = l10n.rewardsPromoDone);
    }
  }

  Future<void> _applyReferral() async {
    if (!(_referralKey.currentState?.validate() ?? false)) return;
    final l10n = AppLocalizations.of(context);
    final ok = await ref
        .read(rewardsActionsProvider.notifier)
        .applyReferral(_referral.text.trim());
    if (ok && mounted) {
      _referral.clear();
      setState(() => _done = l10n.rewardsReferralApplied);
    }
  }

  Future<void> _copy(String code) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    await Clipboard.setData(ClipboardData(text: code));
    messenger.showSnackBar(SnackBar(content: Text(l10n.rewardsReferralCopied)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final actions = ref.watch(rewardsActionsProvider);
    String percent(num? v) => formatPercent(v ?? 0, locale: locale);
    String date(DateTime? d) =>
        d == null ? '' : shortDate(context, d.toLocal());

    return Scaffold(
      appBar: AppBar(title: Text(l10n.rewardsTitle)),
      body: AsyncValueView<MyRewardsView>(
        value: ref.watch(myRewardsProvider),
        onRetry: () => ref.invalidate(myRewardsProvider),
        errorMessage: (e) => errorMessageOf(l10n, e),
        data: (rewards) {
          final referral = rewards.referral;
          final grants = rewards.grants ?? const <RewardGrantView>[];
          final code = referral?.code;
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
                      Text(l10n.rewardsIntro, style: context.text.bodyMedium),
                      const SizedBox(height: AppSpacing.lg),
                      InkCard(
                        icon: Icons.percent_rounded,
                        label: l10n.rewardsAppliedLabel,
                        value: l10n.rewardsPercentValue(
                          percent(rewards.appliedPercent),
                        ),
                        caption: l10n.rewardsStandardCaption(
                          percent(rewards.standardPercent),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      FailureBanner(failure: actions.failure),
                      if (actions.failure != null)
                        const SizedBox(height: AppSpacing.sm),
                      if (_done != null && actions.failure == null) ...[
                        Text(
                          _done!,
                          style: context.text.bodyMedium?.copyWith(
                            color: context.semantic.accent,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                      ],
                      // ------------------------------------------- code promo
                      Text(
                        l10n.rewardsPromoSection,
                        style: context.text.titleMedium,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Form(
                        key: _promoKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            AppTextField(
                              label: l10n.rewardsPromoField,
                              controller: _promo,
                              maxLength: 40,
                              validator: (v) => (v?.trim() ?? '').isEmpty
                                  ? l10n.fieldRequired
                                  : null,
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            AppButton(
                              label: l10n.rewardsPromoAction,
                              isLoading: actions.isSubmitting,
                              onPressed: () => unawaited(_redeem()),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      // ------------------------------------------- mes remises
                      Text(
                        l10n.rewardsGrantsTitle,
                        style: context.text.titleMedium,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      if (grants.isEmpty)
                        Text(
                          l10n.rewardsGrantsEmpty,
                          style: context.text.bodyMedium,
                        )
                      else
                        for (final g in grants)
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(AppSpacing.lg),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Wrap(
                                    spacing: AppSpacing.sm,
                                    runSpacing: AppSpacing.xs,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    children: [
                                      Text(
                                        g.source_ == RewardSource.REFERRAL
                                            ? l10n.rewardsGrantReferral
                                            : l10n.rewardsGrantPromo,
                                        style: context.text.titleSmall,
                                      ),
                                      StatusBadge(
                                        label: (g.active ?? false)
                                            ? l10n.rewardsGrantActive
                                            : l10n.rewardsGrantEnded,
                                        tone: (g.active ?? false)
                                            ? StatusTone.positive
                                            : StatusTone.neutral,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: AppSpacing.xs),
                                  Text(
                                    l10n.rewardsGrantRate(
                                      percent(g.commissionPercent),
                                    ),
                                    style: context.text.bodyMedium,
                                  ),
                                  Text(
                                    l10n.rewardsGrantPeriod(
                                      date(g.startsAt),
                                      date(g.endsAt),
                                    ),
                                    style: context.text.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                          ),
                      const SizedBox(height: AppSpacing.xl),
                      // ------------------------------------------- parrainage
                      Text(
                        l10n.rewardsReferralTitle,
                        style: context.text.titleMedium,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.lg),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.rewardsReferralCode,
                                style: context.text.labelLarge,
                              ),
                              const SizedBox(height: AppSpacing.xs),
                              if (code != null) ...[
                                SelectableText(
                                  code,
                                  style: context.text.headlineSmall?.copyWith(
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 2,
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.sm),
                                AppButton(
                                  label: l10n.rewardsReferralCopy,
                                  icon: Icons.copy_rounded,
                                  variant: AppButtonVariant.secondary,
                                  onPressed: () => unawaited(_copy(code)),
                                ),
                              ],
                              const SizedBox(height: AppSpacing.md),
                              Text(
                                (referral?.rewardEnabled ?? false)
                                    ? l10n.rewardsReferralReward(
                                        percent(referral?.rewardPercent),
                                        referral?.rewardDays ?? 0,
                                      )
                                    : l10n.rewardsReferralNoReward,
                                style: context.text.bodyMedium,
                              ),
                              const SizedBox(height: AppSpacing.xs),
                              Text(
                                l10n.rewardsReferralStats(
                                  referral?.referredCount ?? 0,
                                  referral?.rewardedCount ?? 0,
                                ),
                                style: context.text.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      if (referral?.referred ?? false)
                        Text(
                          l10n.rewardsReferralAlready,
                          style: context.text.bodyMedium,
                        )
                      else ...[
                        Text(
                          l10n.rewardsReferralApplyTitle,
                          style: context.text.titleSmall,
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Form(
                          key: _referralKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              AppTextField(
                                label: l10n.rewardsReferralApplyField,
                                controller: _referral,
                                maxLength: 12,
                                validator: (v) => (v?.trim() ?? '').isEmpty
                                    ? l10n.fieldRequired
                                    : null,
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              AppButton(
                                label: l10n.rewardsReferralApplyAction,
                                variant: AppButtonVariant.secondary,
                                isLoading: actions.isSubmitting,
                                onPressed: () => unawaited(_applyReferral()),
                              ),
                            ],
                          ),
                        ),
                      ],
                      const SizedBox(height: AppSpacing.xxl),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
