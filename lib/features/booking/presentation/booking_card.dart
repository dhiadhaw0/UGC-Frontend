import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/booking/domain/booking_labels.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Ligne de liste d'une réservation. Un créateur ne voit ni le total ni les
/// frais (le serveur renvoie `null`) : on n'affiche que ce qui est fourni.
class BookingCard extends StatelessWidget {
  const new({required this.booking, required this.route, super.key});

  final BookingSummaryView booking;

  /// Détail de la réservation (chemin propre au rôle).
  final String route;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final status = booking.status ?? BookingStatus.unknownDefaultOpenApi;
    final place = (booking.shootLocation ?? '').trim();
    final lines = <String>[
      if (booking.shootDate != null)
        l10n.bookingShootOn(shortDate(context, booking.shootDate!)),
      if (booking.memberCount != null)
        l10n.bookingMemberCount(booking.memberCount!),
      if (booking.totalCost != null)
        formatMoney(
          booking.totalCost!,
          currency: booking.currency,
          locale: locale,
        ),
    ];

    return PressScale(
      child: Card(
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadii.md),
          onTap: () => context.push(route),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Row(
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: context.colors.primaryContainer,
                    borderRadius: BorderRadius.circular(AppRadii.md),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Icon(
                      Icons.event_note_rounded,
                      color: context.colors.onPrimaryContainer,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        bookingDisplayTitle(l10n, booking.title, place),
                        style: context.text.titleMedium,
                      ),
                      if (lines.isNotEmpty) ...[
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          lines.join(' · '),
                          style: context.text.bodyMedium?.copyWith(
                            color: context.colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                      if (booking.createdAt != null) ...[
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          l10n.bookingCreatedOn(
                            shortDate(context, booking.createdAt!.toLocal()),
                          ),
                          style: context.text.bodySmall?.copyWith(
                            color: context.colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                StatusBadge(
                  label: bookingStatusLabel(l10n, status),
                  tone: bookingStatusTone(status),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
