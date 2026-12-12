import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/filter_chip_bar.dart';
import 'package:yougc/design_system/components/paged_list_view.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/wallet/application/wallet_providers.dart';
import 'package:yougc/features/wallet/presentation/wallet_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

enum _HistoryTab { entries, withdrawals }

/// Historique du portefeuille : mouvements du solde, ou demandes de retrait.
class WalletHistoryPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<WalletHistoryPage> createState() => _WalletHistoryPageState();
}

class _WalletHistoryPageState extends ConsumerState<WalletHistoryPage> {
  _HistoryTab _tab = _HistoryTab.entries;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final header = FilterChipBar<_HistoryTab>(
      selected: _tab,
      onSelected: (tab) => setState(() => _tab = tab),
      options: [
        (_HistoryTab.entries, l10n.walletHistoryEntries),
        (_HistoryTab.withdrawals, l10n.walletHistoryWithdrawals),
      ],
    );
    return Scaffold(
      appBar: AppBar(title: Text(l10n.walletHistory)),
      body: _tab == _HistoryTab.entries
          ? PagedListView<WalletEntryView>(
              value: ref.watch(walletEntriesProvider),
              onRetry: () => ref.invalidate(walletEntriesProvider),
              onLoadMore: () => unawaited(
                ref.read(walletEntriesProvider.notifier).fetchMore(),
              ),
              emptyMessage: l10n.walletHistoryEntriesEmpty,
              emptyIcon: Icons.account_balance_wallet_outlined,
              header: header,
              itemBuilder: (context, entry, index) => MarketCard(
                index: index,
                title: walletEntryKindLabel(l10n, entry.kind),
                subtitle: entry.description,
                details: [
                  formatMoney(
                    entry.amount ?? 0,
                    currency: entry.currency,
                    locale: locale,
                  ),
                  if (entry.createdAt != null)
                    shortDate(context, entry.createdAt!),
                ],
              ),
            )
          : PagedListView<WithdrawalView>(
              value: ref.watch(myWithdrawalsProvider),
              onRetry: () => ref.invalidate(myWithdrawalsProvider),
              onLoadMore: () => unawaited(
                ref.read(myWithdrawalsProvider.notifier).fetchMore(),
              ),
              emptyMessage: l10n.walletHistoryWithdrawalsEmpty,
              emptyIcon: Icons.south_west_rounded,
              header: header,
              itemBuilder: (context, w, index) => MarketCard(
                index: index,
                title: formatMoney(
                  w.amount ?? 0,
                  currency: w.currency,
                  locale: locale,
                ),
                badge: StatusBadge(
                  label: withdrawalStatusLabel(l10n, w.status),
                  tone: withdrawalStatusTone(w.status),
                ),
                subtitle: w.createdAt == null
                    ? null
                    : shortDate(context, w.createdAt!),
                details: [
                  if ((w.reference ?? '').isNotEmpty)
                    l10n.withdrawalReference(w.reference!),
                  if ((w.adminNote ?? '').isNotEmpty)
                    l10n.withdrawalNote(w.adminNote!),
                ],
              ),
            ),
    );
  }
}
