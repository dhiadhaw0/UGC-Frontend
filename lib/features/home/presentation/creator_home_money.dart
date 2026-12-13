import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_effects.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/earnings/application/earnings_providers.dart';
import 'package:yougc/features/home/application/brand_home_providers.dart';
import 'package:yougc/features/performance/application/performance_providers.dart';
import 'package:yougc/features/wallet/application/wallet_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Nombre de mois du graphique.
const int _chartMonths = 6;

/// Hauteur de la plus grande barre.
const double _barMaxHeight = 72;

/// « Mes gains » : gain net du mois, courbe des six derniers mois, solde du
/// portefeuille et argent en séquestre. Tout vient du serveur (performance,
/// portefeuille, gains) ; l'app ne fait que **choisir** les valeurs d'une
/// devise (jamais de somme entre devises) et placer chaque mois sur le
/// graphique. Silencieuse pendant le chargement et en cas d'erreur.
class CreatorEarningsCard extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final perf = ref.watch(creatorPerformanceProvider).value;
    if (perf == null) return const SizedBox.shrink();
    final wallet = ref.watch(walletProvider).value;
    final totals = ref.watch(earningsTotalsProvider).value;
    final now = ref.read(homeClockProvider)();

    final currency = _primaryCurrency(perf, wallet, totals);
    final months = _lastMonths(now, perf.monthly ?? const [], currency);
    final current = months.last;
    final hasEarnings = months.any((m) => m.amount > 0);

    WalletBalance? balance;
    for (final b in wallet?.balances ?? const <WalletBalance>[]) {
      if (b.currency == currency) balance = b;
    }
    num? escrow;
    for (final t in totals ?? const <EarningsTotal>[]) {
      if (t.currency == currency) escrow = t.inEscrow;
    }
    final walletAvailable = balance?.available;
    final showWallet =
        wallet?.payoutMode == PayoutMode.WALLET || (walletAvailable ?? 0) > 0;
    final showEscrow = (escrow ?? 0) > 0;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Semantics(
        container: true,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: context.theme.brightness == Brightness.dark
                ? AppPalette.night4
                : AppPalette.ink,
            borderRadius: BorderRadius.circular(AppRadii.xl),
            boxShadow: AppShadows.soft(context.theme.brightness),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    l10n.chEarningsTitle,
                    style: context.text.titleMedium?.copyWith(
                      color: AppPalette.cream,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                if (!hasEarnings && !showWallet && !showEscrow)
                  Text(
                    l10n.chEarningsNone,
                    style: context.text.bodyMedium?.copyWith(
                      color: AppPalette.cream.withValues(alpha: 0.8),
                    ),
                  )
                else ...[
                  Text(
                    l10n.chEarningsMonth,
                    style: context.text.bodySmall?.copyWith(
                      color: AppPalette.cream.withValues(alpha: 0.8),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      formatMoney(
                        current.amount,
                        currency: currency,
                        locale: locale,
                      ),
                      style: context.text.headlineMedium?.copyWith(
                        color: AppPalette.sun,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  _EarningsChart(
                    months: months,
                    currency: currency,
                    locale: locale,
                  ),
                  if (showWallet)
                    _FigureRow(
                      icon: Icons.account_balance_wallet_rounded,
                      label: l10n.chEarningsWallet,
                      value: formatMoney(
                        walletAvailable ?? 0,
                        currency: currency,
                        locale: locale,
                      ),
                      onTap: () =>
                          unawaited(context.push(AppRoutes.creatorWallet)),
                    ),
                  if (showEscrow)
                    _FigureRow(
                      icon: Icons.lock_clock_rounded,
                      label: l10n.chEarningsEscrow,
                      value: formatMoney(
                        escrow!,
                        currency: currency,
                        locale: locale,
                      ),
                      hint: l10n.chEarningsEscrowHint,
                      onTap: () =>
                          unawaited(context.push(AppRoutes.creatorEarnings)),
                    ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Devise affichée : celle du premier montant net versé, sinon d'un mois, du
/// portefeuille ou des gains en séquestre. Choix d'affichage seulement.
String? _primaryCurrency(
  CreatorPerformanceView perf,
  WalletView? wallet,
  List<EarningsTotal>? totals,
) {
  final candidates = <String?>[
    for (final n in perf.net ?? const <PerformanceMoney>[]) n.currency,
    for (final m in perf.monthly ?? const <PerformanceMonth>[]) m.currency,
    for (final b in wallet?.balances ?? const <WalletBalance>[]) b.currency,
    for (final t in totals ?? const <EarningsTotal>[]) t.currency,
  ];
  for (final c in candidates) {
    if (c != null && c.isNotEmpty) return c;
  }
  return null;
}

/// Un mois du graphique : jour 1 du mois et montant du serveur (0 = aucun
/// montant libéré ce mois-là).
typedef ChartMonth = ({DateTime month, num amount});

/// Les [_chartMonths] derniers mois jusqu'à celui de [now], du plus ancien au
/// plus récent. Un mois absent de la réponse du serveur vaut 0.
List<ChartMonth> _lastMonths(
  DateTime now,
  List<PerformanceMonth> monthly,
  String? currency,
) {
  final byKey = <String, num>{
    for (final m in monthly)
      if (m.currency == currency && m.month != null) m.month!: m.amount ?? 0,
  };
  return [
    for (var back = _chartMonths - 1; back >= 0; back--)
      () {
        final month = DateTime(now.year, now.month - back);
        final key =
            '${month.year.toString().padLeft(4, '0')}-'
            '${month.month.toString().padLeft(2, '0')}';
        return (month: month, amount: byKey[key] ?? 0);
      }(),
  ];
}

class _EarningsChart extends StatelessWidget {
  const new({
    required this.months,
    required this.currency,
    required this.locale,
  });

  final List<ChartMonth> months;
  final String? currency;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final top = months
        .map((m) => m.amount.toDouble())
        .fold<double>(0, (a, b) => a > b ? a : b);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Semantics(
        container: true,
        label: l10n.chEarningsChart,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ExcludeSemantics(
              child: SizedBox(
                height: _barMaxHeight,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (var i = 0; i < months.length; i++)
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.xs,
                          ),
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: Container(
                              height: top <= 0
                                  ? AppSpacing.xs
                                  : (_barMaxHeight *
                                            (months[i].amount.toDouble() / top))
                                        .clamp(AppSpacing.xs, _barMaxHeight),
                              decoration: BoxDecoration(
                                color: i == months.length - 1
                                    ? AppPalette.sun
                                    : AppPalette.sun.withValues(alpha: 0.45),
                                borderRadius: BorderRadius.circular(
                                  AppRadii.sm / 2,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Row(
              children: [
                for (final m in months)
                  Expanded(
                    child: Semantics(
                      label: l10n.chEarningsBar(
                        DateFormat.yMMMM(locale).format(m.month),
                        formatMoney(
                          m.amount,
                          currency: currency,
                          locale: locale,
                        ),
                      ),
                      child: ExcludeSemantics(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            DateFormat.MMM(locale).format(m.month),
                            style: context.text.labelSmall?.copyWith(
                              color: AppPalette.cream.withValues(alpha: 0.7),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FigureRow extends StatelessWidget {
  const new({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
    this.hint,
  });

  final IconData icon;
  final String label;
  final String value;
  final String? hint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadii.md),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: AppSpacing.minTapTarget),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
          child: Row(
            children: [
              ExcludeSemantics(
                child: Icon(icon, color: AppPalette.sun, size: AppSpacing.xl),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: context.text.bodyMedium?.copyWith(
                        color: AppPalette.cream,
                      ),
                    ),
                    if (hint != null)
                      Text(
                        hint!,
                        style: context.text.bodySmall?.copyWith(
                          color: AppPalette.cream.withValues(alpha: 0.7),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    value,
                    style: context.text.titleSmall?.copyWith(
                      color: AppPalette.cream,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
