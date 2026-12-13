import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/photo_widgets.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/home/application/brand_home_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

// Silencieux pendant le chargement et en cas d'erreur : un rappel ne bloque
// jamais l'accueil. Progression, ROI, vues, alerte de budget et meilleur
// contenu sont ceux du serveur (les mêmes que l'écran de la campagne).

String _number(BuildContext context, num value) =>
    NumberFormat.decimalPattern(Localizations.localeOf(context).languageCode)
        .format(value);

String _percent(BuildContext context, num ratio) {
  final format = NumberFormat.percentPattern(
    Localizations.localeOf(context).languageCode,
  )..maximumFractionDigits = 1;
  return format.format(ratio);
}

/// Campagne UGC en cours : progression des contenus, vues, ROI et alerte de
/// budget. Le meilleur contenu s'affiche juste en dessous quand il existe.
class BrandLiveCampaignSection extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final home = ref.watch(brandHomeProvider).value;
    final live = home?.liveCampaign;
    if (live == null) return const SizedBox.shrink();

    final id = live.id;
    final expected = live.creatorsExpected ?? 0;
    final delivered = live.creatorsDelivered ?? 0;
    final progress = expected <= 0
        ? 0.0
        : (delivered / expected).clamp(0.0, 1.0);
    final roi = live.roi;
    final committed = live.committedAmount;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(
            title: l10n.bhLiveTitle,
            actionLabel: l10n.commonSeeAll,
            onAction: () => unawaited(context.push(AppRoutes.brandUgc)),
          ),
          const SizedBox(height: AppSpacing.sm),
          Card(
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: id == null
                  ? null
                  : () =>
                        unawaited(context.push(AppRoutes.brandUgcCampaign(id))),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(live.name ?? '', style: context.text.titleMedium),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      l10n.bhLiveProgress(delivered, expected),
                      style: context.text.bodyMedium,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadii.pill),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: AppSpacing.sm,
                        semanticsLabel: l10n.bhLiveProgress(
                          delivered,
                          expected,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Wrap(
                      spacing: AppSpacing.xl,
                      runSpacing: AppSpacing.sm,
                      children: [
                        _Metric(
                          label: l10n.bhLiveViews,
                          value: _number(context, live.views ?? 0),
                        ),
                        _Metric(
                          label: l10n.bhLiveRoi,
                          value: roi == null
                              ? l10n.bhLiveNoMeasure
                              : _percent(context, roi),
                        ),
                        if (committed != null && live.currency != null)
                          _Metric(
                            label: l10n.bhLiveBudget(
                              live.committedPercent ?? 0,
                            ),
                            value: formatMoney(
                              committed,
                              currency: live.currency,
                              locale: locale,
                            ),
                          ),
                      ],
                    ),
                    if (live.budgetAlert ?? false) ...[
                      const SizedBox(height: AppSpacing.md),
                      _BudgetAlert(
                        message: l10n.bhLiveBudgetAlert(
                          live.committedPercent ?? 0,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
          if (home?.bestContent != null) ...[
            const SizedBox(height: AppSpacing.md),
            _BestContentCard(content: home!.bestContent!),
          ],
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const new({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label: '$label : $value',
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: context.text.titleMedium?.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          Text(
            label,
            style: context.text.labelMedium?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _BudgetAlert extends StatelessWidget {
  const new({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      container: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: context.colors.errorContainer,
          borderRadius: BorderRadius.circular(AppRadii.md),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              ExcludeSemantics(
                child: Icon(
                  Icons.warning_amber_rounded,
                  color: context.colors.onErrorContainer,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  message,
                  style: context.text.bodyMedium?.copyWith(
                    color: context.colors.onErrorContainer,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Le contenu qui a le plus de vues. La vignette n'existe que pour une image
/// saine approuvée (le serveur ne donne aucun lien sinon) ; sinon, initiales.
class _BestContentCard extends StatelessWidget {
  const new({required this.content});

  final HomeBestContent content;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final campaignId = content.campaignId;
    final thumb = content.thumbnailUrl;
    final name = content.creatorName ?? '';
    const size = AppSpacing.xxl * 2.5;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: campaignId == null
            ? null
            : () => unawaited(
                context.push(AppRoutes.brandUgcCampaign(campaignId)),
              ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              ExcludeSemantics(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadii.md),
                  child: SizedBox.square(
                    dimension: size,
                    child: thumb == null || thumb.isEmpty
                        ? ColoredBox(
                            color: context.colors.surfaceContainerHigh,
                            child: Center(child: InitialsAvatar(name: name)),
                          )
                        : Image.network(
                            thumb,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => ColoredBox(
                              color: context.colors.surfaceContainerHigh,
                            ),
                          ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.bhBestTitle,
                      style: context.text.labelMedium?.copyWith(
                        color: context.colors.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      l10n.bhBestViews(_number(context, content.views ?? 0)),
                      style: context.text.titleLarge?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      l10n.bhBestBy(name),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.bodyMedium,
                    ),
                    if ((content.campaignName ?? '').isNotEmpty)
                      Text(
                        content.campaignName!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.text.bodySmall?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                    if (content.engagementRate != null)
                      Text(
                        '${l10n.perfEngagement} : '
                        '${_percent(context, content.engagementRate!)}',
                        style: context.text.bodySmall,
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
