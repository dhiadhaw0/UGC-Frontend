import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/inline_async_view.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/earnings/application/earnings_providers.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/payment/domain/payment_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Mes gains : totaux par devise et part par part. Tout vient du serveur
/// (`GET /creators/me/earnings`) ; l'écran n'additionne et ne convertit rien.
class EarningsPage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final items = ref.watch(earningItemsProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.earningsTitle)),
      body: AsyncValueView<Paged<EarningItem>>(
        value: items,
        onRetry: () {
          ref
            ..invalidate(earningItemsProvider)
            ..invalidate(earningsTotalsProvider);
        },
        errorMessage: (e) => errorMessageOf(l10n, e),
        isEmpty: (page) => page.items.isEmpty,
        empty: EmptyView(
          icon: Icons.account_balance_wallet_outlined,
          message: l10n.earningsEmpty,
        ),
        data: (page) => _EarningsBody(page: page),
      ),
    );
  }
}

class _EarningsBody extends ConsumerWidget {
  const new({required this.page});

  final Paged<EarningItem> page;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final totals = ref.watch(earningsTotalsProvider);
    return ListView(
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
                Text(l10n.earningsIntro),
                const SizedBox(height: AppSpacing.md),
                InlineAsyncView<List<EarningsTotal>>(
                  value: totals,
                  onRetry: () => ref.invalidate(earningsTotalsProvider),
                  errorMessage: (e) => errorMessageOf(l10n, e),
                  data: (list) => Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final total in list) _TotalCard(total: total),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(l10n.earningsShares, style: context.text.titleMedium),
                const SizedBox(height: AppSpacing.sm),
                for (final item in page.items) _ShareCard(item: item),
                if (page.isLoadingMore)
                  const Padding(
                    padding: EdgeInsets.all(AppSpacing.lg),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (page.loadMoreFailure != null || page.hasMore)
                  Center(
                    child: AppButton(
                      label: page.loadMoreFailure != null
                          ? l10n.commonRetry
                          : l10n.brandHomeLoadMore,
                      variant: AppButtonVariant.text,
                      onPressed: () => unawaited(
                        ref.read(earningItemsProvider.notifier).fetchMore(),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _TotalCard extends StatelessWidget {
  const new({required this.total});

  final EarningsTotal total;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    String money(num? value) =>
        formatMoney(value ?? 0, currency: total.currency, locale: locale);
    // Carte noire, montants en jaune : le gain net est le chiffre vedette.
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppPalette.ink,
          borderRadius: BorderRadius.circular(AppRadii.xl),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                total.currency ?? '',
                style: context.text.labelLarge?.copyWith(
                  color: AppPalette.parchmentDim,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                l10n.earningsTotalReleased,
                style: context.text.bodyMedium?.copyWith(
                  color: AppPalette.parchment,
                ),
              ),
              Text(
                money(total.released),
                style: context.text.displaySmall?.copyWith(
                  color: AppPalette.sun,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              _Line(
                label: l10n.earningsTotalInEscrow,
                value: money(total.inEscrow),
                onDark: true,
              ),
              _Line(
                label: l10n.earningsTotalFees,
                value: money(total.platformFees),
                onDark: true,
              ),
              if ((total.withheld ?? 0) > 0)
                _Line(
                  label: l10n.earningsTotalWithheld,
                  value: money(total.withheld),
                  onDark: true,
                ),
              _Line(
                label: l10n.earningsTotalRefunded,
                value: money(total.refunded),
                onDark: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const new({required this.label, required this.value, this.onDark = false});

  final String label;
  final String value;

  /// Sur la carte noire : texte clair.
  final bool onDark;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
    child: Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: onDark
                ? context.text.bodyMedium?.copyWith(
                    color: AppPalette.parchmentDim,
                  )
                : null,
          ),
        ),
        Text(
          value,
          style: context.text.titleSmall?.copyWith(
            color: onDark ? AppPalette.parchment : null,
          ),
        ),
      ],
    ),
  );
}

class _ShareCard extends StatelessWidget {
  const new({required this.item});

  final EarningItem item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    String money(num value) =>
        formatMoney(value, currency: item.currency, locale: locale);
    final status = item.status ?? SplitStatus.unknownDefaultOpenApi;
    final fee = item.platformFee;
    final net = item.netAmount;
    final withheld = item.withholdingAmount;
    final released = item.releasedAt;
    final bookingId = item.bookingId;
    final title = switch (item.source_) {
      EarningSource.CAMPAIGN => l10n.earningsCampaign(item.campaignName ?? ''),
      EarningSource.GRATUITY => l10n.earningsGratuity,
      _ => l10n.earningsMission,
    };
    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      child: InkWell(
        onTap: bookingId == null
            ? null
            : () =>
                  unawaited(context.push(AppRoutes.creatorBooking(bookingId))),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(child: Text(title, style: context.text.titleSmall)),
                  StatusBadge(
                    label: splitStatusLabel(l10n, status),
                    tone: splitStatusTone(status),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              if (item.amount != null)
                Text(l10n.earningsShareAmount(money(item.amount!))),
              if (fee != null) Text(l10n.earningsShareFee(money(fee))),
              if (withheld != null && withheld > 0)
                Text(l10n.earningsShareWithheld(money(withheld))),
              if (net != null) Text(l10n.earningsShareNet(money(net))),
              if (released != null)
                Text(
                  l10n.earningsReleasedOn(
                    shortDate(context, released.toLocal()),
                  ),
                  style: context.text.bodySmall,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
