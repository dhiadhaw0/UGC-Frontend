import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/filter_chip_bar.dart';
import 'package:yougc/design_system/components/paged_list_view.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/features/marketplace/application/marketplace_providers.dart';
import 'package:yougc/features/marketplace/domain/marketplace_labels.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart'
    show shortDate;
import 'package:yougc/features/profile/domain/creative_role_label.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Détails d'une carte de mission (partagés marque / créateur).
List<String> jobCardDetails(
  BuildContext context,
  JobView job, {
  bool withApplicationCount = false,
}) {
  final l10n = AppLocalizations.of(context);
  final locale = Localizations.localeOf(context).languageCode;
  final budget = formatMoneyRange(
    job.budgetMin,
    job.budgetMax,
    currency: job.currency,
    locale: locale,
  );
  final role = job.requiredRole;
  return [
    if (job.brandName != null && !withApplicationCount) job.brandName!,
    if (role != null) creativeRoleLabel(l10n, role),
    if (budget != null) l10n.jobBudgetLine(budget),
    if (job.remote ?? false) l10n.jobRemote,
    if (job.location != null && job.location!.isNotEmpty) job.location!,
    if (job.applyUntil != null)
      l10n.jobApplyUntilLine(shortDate(context, job.applyUntil!)),
    if (withApplicationCount)
      l10n.jobApplicationCount(job.applicationCount ?? 0),
  ];
}

/// Missions publiées par la marque (`/brand/jobs`), filtrables par statut.
class BrandJobsPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<BrandJobsPage> createState() => _BrandJobsPageState();
}

class _BrandJobsPageState extends ConsumerState<BrandJobsPage> {
  JobStatus? _status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = myJobsProvider(_status);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.brandJobsTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => unawaited(context.push(AppRoutes.brandJobNew)),
        icon: const Icon(Icons.add_rounded),
        label: Text(l10n.jobNew),
      ),
      body: PagedListView<JobView>(
        value: ref.watch(provider),
        onRetry: () => ref.invalidate(provider),
        onLoadMore: () => unawaited(ref.read(provider.notifier).fetchMore()),
        emptyIcon: Icons.work_outline_rounded,
        emptyTitle: l10n.brandJobsEmpty,
        emptyMessage: l10n.brandJobsEmptyHint,
        emptyActionLabel: l10n.jobNew,
        onEmptyAction: () => unawaited(context.push(AppRoutes.brandJobNew)),
        header: FilterChipBar<JobStatus?>(
          selected: _status,
          onSelected: (s) => setState(() => _status = s),
          options: [
            (null, l10n.marketFilterAll),
            for (final s in const [
              JobStatus.OPEN,
              JobStatus.CLOSED,
              JobStatus.FILLED,
              JobStatus.CANCELLED,
            ])
              (s, jobStatusLabel(l10n, s)),
          ],
        ),
        itemBuilder: (context, job, index) {
          final id = job.id;
          final status = job.status ?? JobStatus.unknownDefaultOpenApi;
          return MarketCard(
            index: index,
            title: job.title ?? '',
            badge: StatusBadge(
              label: jobStatusLabel(l10n, status),
              tone: jobStatusTone(status),
            ),
            details: jobCardDetails(context, job, withApplicationCount: true),
            onTap: id == null
                ? null
                : () => unawaited(context.push(AppRoutes.brandJob(id))),
          );
        },
      ),
    );
  }
}
