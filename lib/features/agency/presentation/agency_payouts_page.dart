import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/paged_list_view.dart';
import 'package:yougc/features/agency/application/agency_providers.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart'
    show shortDate;
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Ce que j'ai reçu en tant que membre d'une agence (`/creator/agency/payouts`),
/// part libérée par part libérée. Montants du serveur : brut, commission et net.
class AgencyPayoutsPage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.agencyPayoutsTitle)),
      body: PagedListView<AgencyPayoutView>(
        value: ref.watch(agencyPayoutsProvider),
        onRetry: () => ref.invalidate(agencyPayoutsProvider),
        onLoadMore: () =>
            unawaited(ref.read(agencyPayoutsProvider.notifier).fetchMore()),
        emptyIcon: Icons.account_balance_wallet_outlined,
        emptyTitle: l10n.agencyPayoutsEmpty,
        emptyMessage: l10n.agencyPayoutsEmptyHint,
        itemBuilder: (context, payout, index) {
          String money(num? v) => v == null
              ? ''
              : formatMoney(v, currency: payout.currency, locale: locale);
          final released = payout.releasedAt;
          return MarketCard(
            index: index,
            title: l10n.agencyPayoutNet(money(payout.net)),
            details: [
              l10n.agencyPayoutGross(money(payout.gross)),
              l10n.agencyPayoutFee(money(payout.platformFee)),
              if ((payout.withholdingAmount ?? 0) > 0)
                l10n.agencyPayoutWithheld(money(payout.withholdingAmount)),
              if (released != null) shortDate(context, released),
            ],
          );
        },
      ),
    );
  }
}
