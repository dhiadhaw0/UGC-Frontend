import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/design_system/components/filter_chip_bar.dart';
import 'package:yougc/design_system/components/paged_list_view.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/features/marketplace/application/marketplace_providers.dart';
import 'package:yougc/features/marketplace/domain/marketplace_labels.dart';
import 'package:yougc/features/marketplace/presentation/gigs_browse_page.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Mes services au forfait (`/creator/gigs`), tous statuts, filtrables.
class MyGigsPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<MyGigsPage> createState() => _MyGigsPageState();
}

class _MyGigsPageState extends ConsumerState<MyGigsPage> {
  GigStatus? _status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = myGigsProvider(_status);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.gigsMineTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => unawaited(context.push(AppRoutes.creatorGigNew)),
        icon: const Icon(Icons.add_rounded),
        label: Text(l10n.gigNew),
      ),
      body: PagedListView<GigView>(
        value: ref.watch(provider),
        onRetry: () => ref.invalidate(provider),
        onLoadMore: () => unawaited(ref.read(provider.notifier).fetchMore()),
        emptyIcon: Icons.storefront_outlined,
        emptyTitle: l10n.gigsMineEmpty,
        emptyMessage: l10n.gigsMineEmptyHint,
        emptyActionLabel: l10n.gigNew,
        onEmptyAction: () => unawaited(context.push(AppRoutes.creatorGigNew)),
        header: FilterChipBar<GigStatus?>(
          selected: _status,
          onSelected: (s) => setState(() => _status = s),
          options: [
            (null, l10n.marketFilterAll),
            for (final s in const [
              GigStatus.DRAFT,
              GigStatus.ACTIVE,
              GigStatus.PAUSED,
              GigStatus.ARCHIVED,
            ])
              (s, gigStatusLabel(l10n, s)),
          ],
        ),
        itemBuilder: (context, gig, index) {
          final id = gig.id;
          final status = gig.status ?? GigStatus.unknownDefaultOpenApi;
          return MarketCard(
            index: index,
            title: gig.title ?? '',
            badge: StatusBadge(
              label: gigStatusLabel(l10n, status),
              tone: gigStatusTone(status),
            ),
            details: gigCardDetails(context, gig),
            onTap: id == null
                ? null
                : () => unawaited(context.push(AppRoutes.creatorGig(id))),
          );
        },
      ),
    );
  }
}
