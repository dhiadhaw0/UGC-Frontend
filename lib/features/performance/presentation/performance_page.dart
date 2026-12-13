import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/ink_card.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/performance/application/performance_providers.dart';
import 'package:yougc/features/ugc/domain/ugc_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Performance : tableau de bord de la marque (`brand: true`) ou du créateur.
/// Lecture seule : dépenses, gains, avis, historique des 12 derniers mois et,
/// pour la marque, comparaison des campagnes UGC. Tout vient du serveur ; l'écran
/// n'additionne et ne compare rien (les barres ne sont qu'une proportion visuelle).
class PerformancePage extends ConsumerWidget {
  const new({required this.brand, super.key});

  final bool brand;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.perfTitle)),
      body: brand ? const _BrandBody() : const _CreatorBody(),
    );
  }
}

class _BrandBody extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return AsyncValueView<BrandPerformanceView>(
      value: ref.watch(brandPerformanceProvider),
      onRetry: () => ref.invalidate(brandPerformanceProvider),
      errorMessage: (e) => errorMessageOf(l10n, e),
      isEmpty: (v) =>
          (v.bookings?.total ?? 0) == 0 &&
          (v.campaigns ?? const []).isEmpty &&
          (v.spend ?? const []).isEmpty,
      empty: EmptyView(
        icon: Icons.insights_outlined,
        message: l10n.perfCampaignsEmpty,
      ),
      data: (v) => _Frame(
        intro: l10n.perfBrandIntro,
        children: [
          _Overview(
            bookings: v.bookings,
            rating: v.rating,
            extra: [
              if (v.ugcCampaigns != null)
                _Metric(l10n.perfUgcCampaigns, '${v.ugcCampaigns}'),
              if (v.averageRoi != null)
                _Metric(l10n.perfAverageRoi, _percent(context, v.averageRoi!)),
            ],
          ),
          _MoneyCards(
            title: l10n.perfSpend,
            hint: l10n.perfSpendHint,
            icon: Icons.payments_outlined,
            totals: v.spend ?? const [],
          ),
          _MonthlyChart(months: v.monthly ?? const []),
          _CampaignsSection(rows: v.campaigns ?? const []),
        ],
      ),
    );
  }
}

class _CreatorBody extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return AsyncValueView<CreatorPerformanceView>(
      value: ref.watch(creatorPerformanceProvider),
      onRetry: () => ref.invalidate(creatorPerformanceProvider),
      errorMessage: (e) => errorMessageOf(l10n, e),
      isEmpty: (v) =>
          (v.bookings?.total ?? 0) == 0 &&
          (v.ugcCampaignsDone ?? 0) == 0 &&
          (v.net ?? const []).isEmpty,
      empty: EmptyView(
        icon: Icons.insights_outlined,
        message: l10n.perfMonthlyEmpty,
      ),
      data: (v) => _Frame(
        intro: l10n.perfCreatorIntro,
        children: [
          _Overview(
            bookings: v.bookings,
            rating: v.rating,
            extra: [
              if (v.ugcCampaignsDone != null)
                _Metric(l10n.perfUgcDone, '${v.ugcCampaignsDone}'),
            ],
          ),
          _MoneyCards(
            title: l10n.perfNet,
            hint: l10n.perfNetHint,
            icon: Icons.account_balance_wallet_outlined,
            totals: v.net ?? const [],
          ),
          _MonthlyChart(months: v.monthly ?? const []),
          _ContentResults(views: v.ugcViews, engagement: v.ugcEngagementRate),
        ],
      ),
    );
  }
}

String _percent(BuildContext context, num ratio) {
  final format = NumberFormat.percentPattern(
    Localizations.localeOf(context).languageCode,
  )..maximumFractionDigits = 1;
  return format.format(ratio);
}

String _number(BuildContext context, num value) =>
    NumberFormat.decimalPattern(Localizations.localeOf(context).languageCode)
        .format(value);

class _Frame extends StatelessWidget {
  const new({required this.intro, required this.children});

  final String intro;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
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
                Text(intro),
                const SizedBox(height: AppSpacing.lg),
                for (final (i, child) in children.indexed) ...[
                  Reveal(index: i, child: child),
                  const SizedBox(height: AppSpacing.lg),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Metric {
  const new(this.label, this.value);

  final String label;
  final String value;
}

class _Overview extends StatelessWidget {
  const new({
    required this.bookings,
    required this.rating,
    this.extra = const [],
  });

  final BookingCounts? bookings;
  final PerformanceRating? rating;
  final List<_Metric> extra;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final b = bookings;
    final average = rating?.average;
    final metrics = <_Metric>[
      if (b != null) ...[
        _Metric(l10n.perfBookings, '${b.total ?? 0}'),
        _Metric(l10n.perfBookingsActive, '${b.active ?? 0}'),
        _Metric(l10n.perfBookingsCompleted, '${b.completed ?? 0}'),
        _Metric(l10n.perfBookingsCancelled, '${b.cancelled ?? 0}'),
        _Metric(l10n.perfBookingsDisputed, '${b.disputed ?? 0}'),
      ],
      ...extra,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionTitle(l10n.perfOverview),
        Wrap(
          spacing: AppSpacing.md,
          runSpacing: AppSpacing.md,
          children: [
            for (final m in metrics) _StatCard(label: m.label, value: m.value),
            _StatCard(
              label: l10n.perfRating,
              value: average == null
                  ? l10n.perfNoRating
                  : _number(context, average),
              caption: average == null
                  ? null
                  : l10n.perfRatingCount(rating?.count ?? 0),
            ),
          ],
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const new(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
    child: Text(
      text,
      style: context.text.titleMedium?.copyWith(fontWeight: FontWeight.w800),
    ),
  );
}

class _StatCard extends StatelessWidget {
  const new({required this.label, required this.value, this.caption});

  final String label;
  final String value;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 140, maxWidth: 220),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label, style: context.text.labelLarge),
              const SizedBox(height: AppSpacing.xs),
              Text(
                value,
                style: context.text.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              if (caption != null) ...[
                const SizedBox(height: AppSpacing.xs),
                Text(caption!, style: context.text.bodySmall),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _MoneyCards extends StatelessWidget {
  const new({
    required this.title,
    required this.hint,
    required this.icon,
    required this.totals,
  });

  final String title;
  final String hint;
  final IconData icon;
  final List<PerformanceMoney> totals;

  @override
  Widget build(BuildContext context) {
    if (totals.isEmpty) return const SizedBox.shrink();
    final locale = Localizations.localeOf(context).languageCode;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, t) in totals.indexed) ...[
          if (i > 0) const SizedBox(height: AppSpacing.md),
          InkCard(
            icon: icon,
            label: title,
            value: formatMoney(
              t.amount ?? 0,
              currency: t.currency,
              locale: locale,
            ),
            caption: hint,
          ),
        ],
      ],
    );
  }
}

/// Barres des 12 derniers mois : une série par devise (jamais de somme entre
/// devises). La longueur n'est qu'une proportion visuelle du plus grand mois.
class _MonthlyChart extends StatelessWidget {
  const new({required this.months});

  final List<PerformanceMonth> months;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final byCurrency = <String, List<PerformanceMonth>>{};
    for (final m in months) {
      byCurrency.putIfAbsent(m.currency ?? '', () => []).add(m);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionTitle(l10n.perfMonthly),
        if (months.isEmpty)
          Text(l10n.perfMonthlyEmpty)
        else
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final entry in byCurrency.entries)
                    _CurrencySeries(currency: entry.key, months: entry.value),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _CurrencySeries extends StatelessWidget {
  const new({required this.currency, required this.months});

  final String currency;
  final List<PerformanceMonth> months;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final top = months
        .map((m) => (m.amount ?? 0).toDouble())
        .fold<double>(0, (a, b) => a > b ? a : b);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final m in months)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
            child: _BarRow(
              title:
                  '${_monthLabel(context, m.month)} · '
                  '${formatMoney(m.amount ?? 0, currency: currency, locale: locale)}',
              caption: l10n.perfMonthCount(m.count ?? 0),
              fraction: top <= 0 ? 0 : (m.amount ?? 0).toDouble() / top,
            ),
          ),
      ],
    );
  }
}

String _monthLabel(BuildContext context, String? month) {
  final parts = (month ?? '').split('-');
  if (parts.length != 2) return month ?? '';
  final year = int.tryParse(parts[0]);
  final m = int.tryParse(parts[1]);
  if (year == null || m == null) return month ?? '';
  return DateFormat.yMMMM(Localizations.localeOf(context).languageCode)
      .format(DateTime(year, m));
}

class _BarRow extends StatelessWidget {
  const new({required this.title, required this.fraction, this.caption});

  final String title;
  final String? caption;
  final double fraction;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: context.text.labelLarge),
          const SizedBox(height: AppSpacing.xs),
          ExcludeSemantics(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadii.pill),
              child: SizedBox(
                height: AppSpacing.sm,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: ColoredBox(color: context.colors.surfaceContainer),
                    ),
                    FractionallySizedBox(
                      widthFactor: fraction.clamp(0.04, 1),
                      alignment: AlignmentDirectional.centerStart,
                      child: const DecoratedBox(
                        decoration: BoxDecoration(gradient: AppGradients.sun),
                        child: SizedBox.expand(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (caption != null) Text(caption!, style: context.text.bodySmall),
        ],
      ),
    );
  }
}

class _CampaignsSection extends StatelessWidget {
  const new({required this.rows});

  final List<CampaignPerformanceRow> rows;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionTitle(l10n.perfCampaigns),
        if (rows.isEmpty)
          Text(l10n.perfCampaignsEmpty)
        else ...[
          Text(l10n.perfCampaignsHint, style: context.text.bodySmall),
          const SizedBox(height: AppSpacing.sm),
          for (final row in rows) _CampaignCard(row: row),
        ],
      ],
    );
  }
}

class _CampaignCard extends StatelessWidget {
  const new({required this.row});

  final CampaignPerformanceRow row;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    String money(num value) =>
        formatMoney(value, currency: row.currency, locale: locale);
    final measured = (row.creatorsReporting ?? 0) > 0;
    final status = row.status;
    final id = row.campaignId;
    final lines = <_Metric>[
      if (row.budgetTotal != null)
        _Metric(l10n.perfBudget, money(row.budgetTotal!)),
      if (measured) ...[
        _Metric(l10n.perfViews, _number(context, row.views ?? 0)),
        if (row.engagementRate != null)
          _Metric(l10n.perfEngagement, _percent(context, row.engagementRate!)),
        if (row.reportedSpend != null)
          _Metric(l10n.perfMeasuredSpend, money(row.reportedSpend!)),
        if (row.cpm != null) _Metric(l10n.perfCpm, money(row.cpm!)),
        if (row.roi != null) _Metric(l10n.perfRoi, _percent(context, row.roi!)),
      ],
    ];
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: id == null
              ? null
              : () => unawaited(context.push(AppRoutes.brandUgcCampaign(id))),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  row.name ?? '',
                  style: context.text.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (status != null) ...[
                  const SizedBox(height: AppSpacing.xs),
                  StatusBadge(
                    label: campaignStatusLabel(l10n, status),
                    tone: campaignStatusTone(status),
                  ),
                ],
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.md,
                  runSpacing: AppSpacing.sm,
                  children: [
                    for (final m in lines)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(m.label, style: context.text.labelMedium),
                          Text(
                            m.value,
                            style: context.text.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  measured
                      ? l10n.perfReporting(
                          row.creatorsReporting ?? 0,
                          row.creatorsTotal ?? 0,
                        )
                      : l10n.perfNotMeasured,
                  style: context.text.bodySmall,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ContentResults extends StatelessWidget {
  const new({required this.views, required this.engagement});

  final int? views;
  final num? engagement;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (engagement == null && (views ?? 0) == 0) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SectionTitle(l10n.perfCreatorContent),
          Text(l10n.perfNotMeasured),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionTitle(l10n.perfCreatorContent),
        Wrap(
          spacing: AppSpacing.md,
          runSpacing: AppSpacing.md,
          children: [
            _StatCard(
              label: l10n.perfUgcViews,
              value: _number(context, views ?? 0),
            ),
            if (engagement != null)
              _StatCard(
                label: l10n.perfUgcEngagement,
                value: _percent(context, engagement!),
              ),
          ],
        ),
      ],
    );
  }
}
