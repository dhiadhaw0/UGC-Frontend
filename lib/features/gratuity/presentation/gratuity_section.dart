import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/gratuity/application/gratuity_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

String gratuityKindLabel(AppLocalizations l10n, GratuityKind? kind) =>
    switch (kind) {
      GratuityKind.BONUS => l10n.gratuityKindBonus,
      _ => l10n.gratuityKindTip,
    };

String gratuityStatusLabel(AppLocalizations l10n, GratuityStatus? status) =>
    switch (status) {
      GratuityStatus.PAID => l10n.gratuityStatusPaid,
      GratuityStatus.FAILED => l10n.gratuityStatusFailed,
      _ => l10n.gratuityStatusPending,
    };

StatusTone gratuityStatusTone(GratuityStatus? status) => switch (status) {
  GratuityStatus.PAID => StatusTone.positive,
  GratuityStatus.FAILED => StatusTone.critical,
  _ => StatusTone.attention,
};

/// Pourboires et bonus d'une réservation terminée. La marque (si [canTip]) peut
/// remercier un créateur de l'équipe ; chacun voit ceux qu'il a envoyés ou
/// reçus. Statuts et montants sont ceux du serveur.
class GratuitySection extends ConsumerWidget {
  const new({
    required this.bookingId,
    required this.canTip,
    required this.brand,
    super.key,
  });

  final String bookingId;

  /// La marque peut offrir un pourboire (réservation terminée).
  final bool canTip;
  final bool brand;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final gratuities = ref.watch(bookingGratuitiesProvider(bookingId));
    final list = gratuities.value ?? const <GratuityView>[];
    // Un créateur sans pourboire n'a rien à voir : la section reste muette.
    if (!canTip && list.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.lg),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.gratuitySection, style: context.text.titleMedium),
              const SizedBox(height: AppSpacing.xs),
              Text(
                brand ? l10n.gratuityBrandHint : l10n.gratuityCreatorHint,
                style: context.text.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.md),
              if (gratuities.isLoading && list.isEmpty)
                const Center(child: CircularProgressIndicator())
              else if (gratuities.hasError && list.isEmpty)
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: AppButton(
                    label: l10n.commonRetry,
                    variant: AppButtonVariant.text,
                    onPressed: () =>
                        ref.invalidate(bookingGratuitiesProvider(bookingId)),
                  ),
                )
              else if (list.isEmpty)
                Text(l10n.gratuityNone)
              else
                for (final item in list)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${gratuityKindLabel(l10n, item.kind)} · ${item.creatorName ?? ''}',
                                style: context.text.titleSmall,
                              ),
                              Text(
                                formatMoney(
                                  item.amount ?? 0,
                                  currency: item.currency,
                                  locale: locale,
                                ),
                              ),
                              if ((item.message ?? '').isNotEmpty)
                                Text(item.message!),
                            ],
                          ),
                        ),
                        StatusBadge(
                          label: gratuityStatusLabel(l10n, item.status),
                          tone: gratuityStatusTone(item.status),
                        ),
                      ],
                    ),
                  ),
              if (canTip) ...[
                const SizedBox(height: AppSpacing.sm),
                AppButton(
                  label: l10n.gratuityAction,
                  icon: Icons.volunteer_activism_outlined,
                  expand: true,
                  onPressed: () => unawaited(
                    context.push(AppRoutes.brandBookingTip(bookingId)),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
