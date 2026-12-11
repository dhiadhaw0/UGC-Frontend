import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/admin/domain/admin_labels.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/profile/application/my_reports_provider.dart';
import 'package:yougc/features/profile/domain/profile_enum_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Mes signalements : ce que j'ai signalé et où en est l'examen. La décision
/// appartient à la modération ; l'écran ne fait que la montrer.
class MyReportsPage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final reports = ref.watch(myReportsProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.myReportsTitle)),
      body: AsyncValueView<List<ReportView>>(
        value: reports,
        onRetry: () => ref.invalidate(myReportsProvider),
        errorMessage: (e) => errorMessageOf(l10n, e),
        isEmpty: (list) => list.isEmpty,
        empty: EmptyView(
          icon: Icons.flag_outlined,
          message: l10n.myReportsEmpty,
        ),
        data: (list) => ListView(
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
                    Text(l10n.myReportsIntro),
                    const SizedBox(height: AppSpacing.md),
                    for (final report in list) _ReportCard(report: report),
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

class _ReportCard extends StatelessWidget {
  const new({required this.report});

  final ReportView report;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final status = report.status ?? ReportStatus.unknownDefaultOpenApi;
    final created = report.createdAt;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    reportTargetLabel(
                      l10n,
                      report.targetType ??
                          ReportTargetType.unknownDefaultOpenApi,
                    ),
                    style: context.text.titleSmall,
                  ),
                ),
                StatusBadge(
                  label: myReportStatusLabel(l10n, status),
                  tone: reportStatusTone(status),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              reportReasonLabel(
                l10n,
                report.reason ?? ReportReason.unknownDefaultOpenApi,
              ),
            ),
            if (created != null)
              Text(
                l10n.myReportsSentOn(shortDate(context, created.toLocal())),
                style: context.text.bodySmall,
              ),
          ],
        ),
      ),
    );
  }
}

/// Libellé d'état vu par l'auteur du signalement.
String myReportStatusLabel(AppLocalizations l10n, ReportStatus s) =>
    switch (s) {
      ReportStatus.OPEN => l10n.myReportsStatusOpen,
      ReportStatus.ACTIONED => l10n.myReportsStatusActioned,
      ReportStatus.DISMISSED => l10n.myReportsStatusDismissed,
      ReportStatus.unknownDefaultOpenApi => l10n.verificationUnknown,
    };
