import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/filter_chip_bar.dart';
import 'package:yougc/design_system/components/paged_list_view.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/retainer/application/retainer_providers.dart';
import 'package:yougc/features/retainer/presentation/retainer_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Mes engagements mensuels : une marque et un créateur conviennent d'un forfait
/// par mois ; chaque mois une réservation à payer est créée. Une marque propose
/// depuis le profil public d'un créateur ; un créateur répond ici.
class RetainersPage extends ConsumerStatefulWidget {
  const new({required this.role, super.key});

  final AppRole role;

  @override
  ConsumerState<RetainersPage> createState() => _RetainersPageState();
}

class _RetainersPageState extends ConsumerState<RetainersPage> {
  RetainerStatus? _status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final provider = myRetainersProvider(_status);
    final brand = widget.role == AppRole.brand;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.retainersTitle)),
      body: PagedListView<RetainerView>(
        value: ref.watch(provider),
        onRetry: () => ref.invalidate(provider),
        onLoadMore: () => unawaited(ref.read(provider.notifier).fetchMore()),
        emptyMessage: brand
            ? l10n.retainersEmptyBrand
            : l10n.retainersEmptyCreator,
        emptyIcon: Icons.event_repeat_outlined,
        header: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FilterChipBar<RetainerStatus?>(
              selected: _status,
              onSelected: (status) => setState(() => _status = status),
              options: [
                (null, l10n.retainersFilterAll),
                (RetainerStatus.PROPOSED, l10n.retainerStatusProposed),
                (RetainerStatus.ACTIVE, l10n.retainerStatusActive),
                (RetainerStatus.ENDED, l10n.retainerStatusEnded),
              ],
            ),
          ],
        ),
        itemBuilder: (context, retainer, index) {
          final id = retainer.id;
          final end = retainer.endDate;
          return MarketCard(
            index: index,
            title: retainer.title ?? '',
            badge: StatusBadge(
              label: retainerStatusLabel(l10n, retainer.status),
              tone: retainerStatusTone(retainer.status),
            ),
            subtitle: brand ? retainer.creatorName : retainer.brandName,
            details: [
              l10n.retainerMonthly(
                formatMoney(
                  retainer.monthlyAmount ?? 0,
                  currency: retainer.currency,
                  locale: locale,
                ),
              ),
              if (retainer.startDate != null)
                l10n.retainerFrom(shortDate(context, retainer.startDate!)),
              if (end != null) l10n.retainerUntil(shortDate(context, end)),
            ],
            onTap: id == null
                ? null
                : () => unawaited(
                    context.push(
                      brand
                          ? AppRoutes.brandRetainer(id)
                          : AppRoutes.creatorRetainer(id),
                    ),
                  ),
          );
        },
      ),
    );
  }
}
