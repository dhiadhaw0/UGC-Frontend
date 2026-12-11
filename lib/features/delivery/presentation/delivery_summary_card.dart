import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/booking/domain/booking_permissions.dart';
import 'package:yougc/features/delivery/data/delivery_repository.dart';
import 'package:yougc/features/delivery/domain/delivery_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Résumé des livraisons dans le détail d'une réservation, avec le lien vers
/// l'écran de revue (marque) ou de dépôt (créateur). Les chiffres viennent du
/// serveur ; en cas d'erreur de lecture le résumé disparaît (l'écran dédié
/// affiche l'erreur avec « Réessayer »).
class DeliverySummaryCard extends ConsumerWidget {
  const new({
    required this.bookingId,
    required this.role,
    required this.permissions,
    super.key,
  });

  final String bookingId;
  final AppRole role;
  final BookingPermissions permissions;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!permissions.showDeliveries) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final list = ref.watch(bookingDeliveriesProvider(bookingId)).value;
    if (list == null) return const SizedBox.shrink();

    final isBrand = role == AppRole.brand;
    final approved = list.where((d) => d.status == DeliveryStatus.APPROVED);
    final mine = list.isEmpty ? null : list.first;
    final mineStatus = mine?.status ?? DeliveryStatus.unknownDefaultOpenApi;

    final toReview = list.where(deliveryAwaitsReview).length;
    final summary = isBrand
        ? l10n.deliverySummaryBrand(approved.length, list.length)
        : deliveryStatusLabel(l10n, mineStatus);
    final canDeliverNow =
        permissions.canDeliver && mine != null && deliveryIsOpen(mine);

    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xl),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.deliveryTitle,
                      style: context.text.titleMedium,
                    ),
                  ),
                  if (!isBrand && mine != null)
                    StatusBadge(
                      label: deliveryStatusLabel(l10n, mineStatus),
                      tone: deliveryStatusTone(mineStatus),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(summary, style: context.text.bodyLarge),
              if (isBrand && toReview > 0)
                Text(
                  l10n.deliverySummaryToReview(toReview),
                  style: context.text.bodyMedium?.copyWith(
                    color: context.colors.primary,
                  ),
                ),
              const SizedBox(height: AppSpacing.md),
              AppButton(
                label: isBrand
                    ? l10n.deliveryViewAll
                    : canDeliverNow
                    ? l10n.deliverAction
                    : l10n.deliverViewMine,
                icon: isBrand ? Icons.inventory_2_outlined : Icons.upload_file,
                variant: canDeliverNow || (isBrand && toReview > 0)
                    ? AppButtonVariant.primary
                    : AppButtonVariant.secondary,
                expand: true,
                onPressed: () => context.push(
                  isBrand
                      ? AppRoutes.brandBookingDeliveries(bookingId)
                      : AppRoutes.creatorBookingDeliver(bookingId),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
