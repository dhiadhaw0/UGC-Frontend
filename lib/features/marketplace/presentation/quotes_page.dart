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
import 'package:yougc/features/auth/application/current_user.dart';
import 'package:yougc/features/marketplace/application/marketplace_providers.dart';
import 'package:yougc/features/marketplace/domain/marketplace_labels.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart'
    show shortDate;
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Chemin du détail d'un devis selon le rôle.
String quoteRoute(AppRole? role, String id) => role == AppRole.creator
    ? AppRoutes.creatorQuote(id)
    : AppRoutes.brandQuote(id);

/// Mes devis (`/brand/quotes`, `/creator/quotes`) : la marque voit les
/// demandes qu'elle a faites, le créateur celles qu'il a reçues.
class QuotesPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<QuotesPage> createState() => _QuotesPageState();
}

class _QuotesPageState extends ConsumerState<QuotesPage> {
  QuoteStatus? _status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final role = ref.watch(currentRoleProvider);
    final isCreator = role == AppRole.creator;
    final provider = quotesProvider(_status);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.quotesTitle)),
      body: PagedListView<QuoteView>(
        value: ref.watch(provider),
        onRetry: () => ref.invalidate(provider),
        onLoadMore: () => unawaited(ref.read(provider.notifier).fetchMore()),
        emptyIcon: Icons.request_quote_outlined,
        emptyTitle: l10n.quotesEmpty,
        emptyMessage: isCreator
            ? l10n.quotesEmptyHintCreator
            : l10n.quotesEmptyHintBrand,
        emptyActionLabel: isCreator ? null : l10n.navCreators,
        onEmptyAction: isCreator
            ? null
            : () => context.go(AppRoutes.brandCreators),
        header: FilterChipBar<QuoteStatus?>(
          selected: _status,
          onSelected: (s) => setState(() => _status = s),
          options: [
            (null, l10n.marketFilterAll),
            for (final s in const [
              QuoteStatus.REQUESTED,
              QuoteStatus.OFFERED,
              QuoteStatus.ACCEPTED,
              QuoteStatus.DECLINED,
              QuoteStatus.WITHDRAWN,
              QuoteStatus.EXPIRED,
            ])
              (s, quoteStatusLabel(l10n, s)),
          ],
        ),
        itemBuilder: (context, quote, index) {
          final id = quote.id;
          final status = quote.status ?? QuoteStatus.unknownDefaultOpenApi;
          final price = quote.price;
          final days = quote.deliveryDays;
          final expires = quote.offerExpiresAt;
          return MarketCard(
            index: index,
            title: quote.title ?? '',
            subtitle: isCreator ? quote.brandName : null,
            creator: isCreator ? null : quote.creator,
            badge: StatusBadge(
              label: quoteStatusLabel(l10n, status),
              tone: quoteStatusTone(status),
            ),
            details: [
              if (price != null)
                formatMoney(price, currency: quote.currency, locale: locale),
              if (days != null) l10n.marketDeliveryDays(days),
              if (status == QuoteStatus.OFFERED && expires != null)
                l10n.quoteValidUntil(shortDate(context, expires)),
            ],
            onTap: id == null
                ? null
                : () => unawaited(context.push(quoteRoute(role, id))),
          );
        },
      ),
    );
  }
}
