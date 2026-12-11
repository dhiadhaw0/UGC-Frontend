import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/filter_chip_bar.dart';
import 'package:yougc/design_system/components/paged_list_view.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/marketplace/application/marketplace_providers.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/features/profile/domain/creative_role_label.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Lignes de détail d'une carte de service (partagées catalogue / mes services).
List<String> gigCardDetails(BuildContext context, GigView gig) {
  final l10n = AppLocalizations.of(context);
  final locale = Localizations.localeOf(context).languageCode;
  final from = gig.fromPrice;
  final role = gig.role;
  return [
    if (from != null)
      l10n.marketFromPrice(
        formatMoney(from, currency: gig.currency, locale: locale),
      ),
    if (role != null) creativeRoleLabel(l10n, role),
    if ((gig.ordersCount ?? 0) > 0) l10n.gigOrdersCount(gig.ordersCount!),
  ];
}

/// Catalogue des services au forfait (`/brand/gigs`) : recherche par mot-clé et
/// par métier. Le serveur ne renvoie que les services actifs.
class GigsBrowsePage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<GigsBrowsePage> createState() => _GigsBrowsePageState();
}

class _GigsBrowsePageState extends ConsumerState<GigsBrowsePage> {
  final _query = TextEditingController();
  GigSearch _search = const GigSearch();

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  void _setSearch({CreativeRole? role}) => setState(
    () => _search = GigSearch(role: role, query: _query.text.trim()),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = gigBrowseProvider(_search);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.gigsBrowseTitle)),
      body: PagedListView<GigView>(
        value: ref.watch(provider),
        onRetry: () => ref.invalidate(provider),
        onLoadMore: () => unawaited(ref.read(provider.notifier).fetchMore()),
        emptyIcon: Icons.storefront_outlined,
        emptyTitle: l10n.gigsBrowseEmpty,
        emptyMessage: l10n.gigsBrowseEmptyHint,
        header: Column(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.lg,
                0,
              ),
              child: TextField(
                controller: _query,
                textInputAction: TextInputAction.search,
                onSubmitted: (_) => _setSearch(role: _search.role),
                decoration: InputDecoration(
                  labelText: l10n.marketSearchHint,
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: IconButton(
                    tooltip: l10n.marketSearchAction,
                    icon: const Icon(Icons.arrow_forward_rounded),
                    onPressed: () => _setSearch(role: _search.role),
                  ),
                ),
              ),
            ),
            FilterChipBar<CreativeRole?>(
              selected: _search.role,
              onSelected: (r) => _setSearch(role: r),
              options: [
                (null, l10n.marketAnyRole),
                for (final r in selectableCreativeRoles)
                  (r, creativeRoleLabel(l10n, r)),
              ],
            ),
          ],
        ),
        itemBuilder: (context, gig, index) {
          final id = gig.id;
          return MarketCard(
            index: index,
            title: gig.title ?? '',
            subtitle: gig.description,
            creator: gig.creator,
            details: gigCardDetails(context, gig),
            onTap: id == null
                ? null
                : () => unawaited(context.push(AppRoutes.brandGig(id))),
          );
        },
      ),
    );
  }
}
