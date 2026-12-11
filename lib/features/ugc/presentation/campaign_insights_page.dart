import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/core/storage/file_save_service.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/ugc/application/ugc_providers.dart';
import 'package:yougc/features/ugc/data/ugc_repository.dart';
import 'package:yougc/features/ugc/domain/ugc_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Résultats d'une campagne : indicateurs calculés **par le serveur**
/// (engagement, CPM, valeur média, ROI estimés) et classement des créateurs.
/// Le rapport PDF ou CSV se télécharge depuis cet écran.
class CampaignInsightsPage extends ConsumerWidget {
  const new({required this.campaignId, super.key});

  final String campaignId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final insights = ref.watch(campaignInsightsProvider(campaignId));
    final currency = ref.watch(campaignProvider(campaignId)).value?.currency;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.ugcInsightsTitle)),
      body: AsyncValueView<CampaignInsightsView>(
        value: insights,
        onRetry: () => ref.invalidate(campaignInsightsProvider(campaignId)),
        errorMessage: (e) => errorMessageOf(l10n, e),
        data: (view) => ListView(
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
                    _Indicators(view: view, currency: currency),
                    const SizedBox(height: AppSpacing.lg),
                    _Ranking(view: view, currency: currency),
                    const SizedBox(height: AppSpacing.lg),
                    _ReportButtons(campaignId: campaignId),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Indicators extends StatelessWidget {
  const new({required this.view, required this.currency});

  final CampaignInsightsView view;
  final String? currency;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final number = NumberFormat.decimalPattern(locale);
    final percent = NumberFormat.decimalPercentPattern(
      locale: locale,
      decimalDigits: 1,
    );
    String money(num v) => formatMoney(v, currency: currency, locale: locale);
    final rows = <(String, String)>[
      if (view.creatorsReporting != null && view.creatorsTotal != null)
        (
          l10n.ugcInsightReporting,
          l10n.ugcInsightReportingValue(
            view.creatorsReporting!,
            view.creatorsTotal!,
          ),
        ),
      if (view.views != null) (l10n.ugcInsightViews, number.format(view.views)),
      if (view.likes != null) (l10n.ugcInsightLikes, number.format(view.likes)),
      if (view.comments != null)
        (l10n.ugcInsightComments, number.format(view.comments)),
      if (view.shares != null)
        (l10n.ugcInsightShares, number.format(view.shares)),
      if (view.saves != null) (l10n.ugcInsightSaves, number.format(view.saves)),
      if (view.engagementRate != null)
        (l10n.ugcInsightEngagement, percent.format(view.engagementRate)),
      if (view.reportedSpend != null)
        (l10n.ugcInsightSpend, money(view.reportedSpend!)),
      if (view.cpm != null) (l10n.ugcInsightCpm, money(view.cpm!)),
      if (view.benchmarkCpm != null)
        (l10n.ugcInsightBenchmarkCpm, money(view.benchmarkCpm!)),
      if (view.estimatedMediaValue != null)
        (l10n.ugcInsightMediaValue, money(view.estimatedMediaValue!)),
      if (view.roi != null) (l10n.ugcInsightRoi, view.roi.toString()),
      if (view.reachAchievedPercent != null)
        (
          l10n.ugcInsightReachAchieved,
          '${NumberFormat.decimalPatternDigits(locale: locale, decimalDigits: 1).format(view.reachAchievedPercent)} %',
        ),
    ];
    if (rows.isEmpty) {
      return EmptyView(
        icon: Icons.insights_outlined,
        message: l10n.ugcInsightsEmpty,
      );
    }
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.ugcInsightsOverview, style: context.text.titleMedium),
            const SizedBox(height: AppSpacing.sm),
            for (final r in rows)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
                child: Row(
                  children: [
                    Expanded(child: Text(r.$1)),
                    Text(r.$2, style: context.text.titleSmall),
                  ],
                ),
              ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              l10n.ugcInsightsEstimated,
              style: context.text.bodySmall?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Ranking extends StatelessWidget {
  const new({required this.view, required this.currency});

  final CampaignInsightsView view;
  final String? currency;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final number = NumberFormat.decimalPattern(locale);
    final percent = NumberFormat.decimalPercentPattern(
      locale: locale,
      decimalDigits: 1,
    );
    final ranking = view.ranking ?? const <CreatorInsightRow>[];
    if (ranking.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.ugcInsightsRanking, style: context.text.titleMedium),
        const SizedBox(height: AppSpacing.sm),
        for (final r in ranking)
          Card(
            margin: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: ListTile(
              leading: CircleAvatar(child: Text('${r.rank ?? '–'}')),
              title: Text(r.displayName ?? '—'),
              subtitle: Text(
                [
                  if (r.views != null)
                    l10n.ugcInsightViewsCount(number.format(r.views)),
                  if (r.engagementRate != null)
                    l10n.ugcEngagement(percent.format(r.engagementRate)),
                  if (r.cpm != null)
                    l10n.ugcInsightCpmValue(
                      formatMoney(r.cpm!, currency: currency, locale: locale),
                    ),
                ].join(' · '),
              ),
              trailing: r.status == null
                  ? null
                  : StatusBadge(
                      label: creatorCampaignStatusLabel(l10n, r.status!),
                      tone: creatorCampaignStatusTone(r.status!),
                    ),
            ),
          ),
      ],
    );
  }
}

class _ReportButtons extends ConsumerStatefulWidget {
  const new({required this.campaignId});

  final String campaignId;

  @override
  ConsumerState<_ReportButtons> createState() => _ReportButtonsState();
}

class _ReportButtonsState extends ConsumerState<_ReportButtons> {
  String? _busy;
  ApiFailure? _failure;
  bool _saved = false;

  Future<void> _download(String format) async {
    if (_busy != null) return;
    setState(() {
      _busy = format;
      _failure = null;
      _saved = false;
    });
    try {
      final bytes = await ref
          .read(ugcRepositoryProvider)
          .report(widget.campaignId, format: format);
      final ok = await ref
          .read(fileSaveServiceProvider)
          .save(
            fileName: 'campaign-report.$format',
            bytes: bytes,
            mimeType: format == 'pdf' ? 'application/pdf' : 'text/csv',
          );
      if (mounted) setState(() => _saved = ok);
    } on ApiFailure catch (failure) {
      if (mounted) setState(() => _failure = failure);
    } finally {
      if (mounted) setState(() => _busy = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.ugcReportTitle, style: context.text.titleMedium),
        const SizedBox(height: AppSpacing.sm),
        FailureBanner(failure: _failure),
        if (_saved) SuccessBanner(message: l10n.ugcReportSaved),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            Expanded(
              child: AppButton(
                label: l10n.ugcReportPdf,
                icon: Icons.picture_as_pdf_outlined,
                variant: AppButtonVariant.secondary,
                isLoading: _busy == 'pdf',
                onPressed: _busy == null
                    ? () => unawaited(_download('pdf'))
                    : null,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: AppButton(
                label: l10n.ugcReportCsv,
                icon: Icons.table_chart_outlined,
                variant: AppButtonVariant.secondary,
                isLoading: _busy == 'csv',
                onPressed: _busy == null
                    ? () => unawaited(_download('csv'))
                    : null,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
