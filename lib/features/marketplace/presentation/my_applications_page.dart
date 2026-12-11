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
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Mes candidatures (`/creator/applications`), filtrables par statut.
class MyApplicationsPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<MyApplicationsPage> createState() => _MyApplicationsPageState();
}

class _MyApplicationsPageState extends ConsumerState<MyApplicationsPage> {
  ApplicationStatus? _status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final provider = myApplicationsProvider(_status);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.myApplicationsTitle)),
      body: PagedListView<ApplicationView>(
        value: ref.watch(provider),
        onRetry: () => ref.invalidate(provider),
        onLoadMore: () => unawaited(ref.read(provider.notifier).fetchMore()),
        emptyIcon: Icons.assignment_outlined,
        emptyTitle: l10n.myApplicationsEmpty,
        emptyMessage: l10n.myApplicationsEmptyHint,
        emptyActionLabel: l10n.jobBoardTitle,
        onEmptyAction: () => unawaited(context.push(AppRoutes.creatorJobs)),
        header: FilterChipBar<ApplicationStatus?>(
          selected: _status,
          onSelected: (s) => setState(() => _status = s),
          options: [
            (null, l10n.marketFilterAll),
            for (final s in const [
              ApplicationStatus.SUBMITTED,
              ApplicationStatus.SHORTLISTED,
              ApplicationStatus.ACCEPTED,
              ApplicationStatus.REJECTED,
              ApplicationStatus.WITHDRAWN,
            ])
              (s, applicationStatusLabel(l10n, s)),
          ],
        ),
        itemBuilder: (context, a, index) {
          final jobId = a.jobId;
          final status = a.status ?? ApplicationStatus.unknownDefaultOpenApi;
          final price = a.price;
          final days = a.deliveryDays;
          return MarketCard(
            index: index,
            title: a.jobTitle ?? '',
            subtitle: a.brandName,
            badge: StatusBadge(
              label: applicationStatusLabel(l10n, status),
              tone: applicationStatusTone(status),
            ),
            details: [
              if (price != null)
                formatMoney(price, currency: a.currency, locale: locale),
              if (days != null) l10n.marketDeliveryDays(days),
            ],
            onTap: jobId == null
                ? null
                : () => unawaited(context.push(AppRoutes.creatorJob(jobId))),
          );
        },
      ),
    );
  }
}
