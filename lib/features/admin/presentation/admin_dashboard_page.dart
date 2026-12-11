import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/admin/application/admin_providers.dart';
import 'package:yougc/features/admin/domain/admin_labels.dart';
import 'package:yougc/features/booking/domain/booking_labels.dart';
import 'package:yougc/features/payment/domain/payment_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Accueil de l'administrateur : indicateurs de la plateforme, tels que le
/// serveur les calcule (l'app n'additionne rien).
class AdminDashboardPage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final dashboard = ref.watch(adminDashboardProvider);

    return Scaffold(
      // Le bandeau porte le titre une fois les données là ; avant, la barre.
      appBar: dashboard.hasValue
          ? null
          : AppBar(title: Text(l10n.homeAdminTitle)),
      body: AsyncValueView<DashboardView>(
        value: dashboard,
        onRetry: () => ref.invalidate(adminDashboardProvider),
        errorMessage: (e) => errorMessageOf(l10n, e),
        data: (d) {
          String money(num? v) =>
              v == null ? '–' : formatMoney(v, locale: locale);
          final tiles = <_TileData>[
            _TileData(
              label: l10n.adminDashboardPendingCreators,
              value: '${d.creatorsPendingVerification ?? 0}',
              icon: Icons.how_to_reg_rounded,
              count: d.creatorsPendingVerification ?? 0,
              onTap: () => context.go(AppRoutes.adminCreators),
            ),
            _TileData(
              label: l10n.adminDashboardOpenDisputes,
              value: '${d.openDisputes ?? 0}',
              icon: Icons.gavel_rounded,
              count: d.openDisputes ?? 0,
              onTap: () => context.go(AppRoutes.adminDisputes),
            ),
            _TileData(
              label: l10n.adminDashboardEscrowed,
              value: money(d.escrowedAmount),
              icon: Icons.lock_clock_rounded,
            ),
            _TileData(
              label: l10n.adminDashboardReleased,
              value: money(d.releasedAmount),
              icon: Icons.send_rounded,
            ),
            _TileData(
              label: l10n.adminDashboardRevenue,
              value: money(d.platformRevenue),
              icon: Icons.trending_up_rounded,
            ),
            _TileData(
              label: l10n.adminDashboardRefunded,
              value: money(d.refundedAmount),
              icon: Icons.undo_rounded,
            ),
          ];
          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(adminDashboardProvider);
              await ref.read(adminDashboardProvider.future);
            },
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              children: [
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: AppBreakpoints.desktop - AppSpacing.xxl * 2,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Reveal(
                          child: HeroBanner(
                            title: l10n.homeAdminTitle,
                            subtitle: l10n.adminHeroSubtitle,
                            header: const HeroHeader(),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        LayoutBuilder(
                          builder: (context, box) {
                            // 3 colonnes sur grand écran, 2 sinon : les tuiles
                            // remplissent la largeur au lieu de s'arrêter à mi-page.
                            final columns = box.maxWidth >= 700 ? 3 : 2;
                            final tileWidth =
                                (box.maxWidth - AppSpacing.md * (columns - 1)) /
                                columns;
                            return Wrap(
                              spacing: AppSpacing.md,
                              runSpacing: AppSpacing.md,
                              children: [
                                for (final (index, t) in tiles.indexed)
                                  Reveal(
                                    index: index,
                                    child: _Tile(data: t, width: tileWidth),
                                  ),
                              ],
                            );
                          },
                        ),
                        _Counts(
                          title: l10n.adminDashboardUsers,
                          counts: d.usersByType,
                          label: (k) => userTypeKeyLabel(l10n, k),
                        ),
                        _Counts(
                          title: l10n.adminDashboardBookings,
                          counts: d.bookingsByStatus,
                          label: (k) => _bookingLabel(l10n, k),
                        ),
                        _Counts(
                          title: l10n.adminDashboardPayments,
                          counts: d.paymentsByStatus,
                          label: (k) => _paymentLabel(l10n, k),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  static String? _bookingLabel(AppLocalizations l10n, String key) {
    final status = BookingStatus.values.where((s) => s.name == key).firstOrNull;
    return status == null ? null : bookingStatusLabel(l10n, status);
  }

  static String? _paymentLabel(AppLocalizations l10n, String key) {
    final status = PaymentStatus.values.where((s) => s.name == key).firstOrNull;
    return status == null ? null : paymentStatusLabel(l10n, status);
  }
}

class _TileData {
  const new({
    required this.label,
    required this.value,
    required this.icon,
    this.count,
    this.onTap,
  });

  final String label;
  final String value;
  final IconData icon;

  /// Compteur à faire « monter » (tuiles d'action) ; `null` : montant en texte.
  final int? count;
  final VoidCallback? onTap;
}

/// Tuile d'indicateur. Une tuile d'action (créateurs à valider, litiges) devient
/// jaune dès qu'il y a quelque chose à traiter : c'est ce qu'on regarde d'abord.
class _Tile extends StatelessWidget {
  const new({required this.data, required this.width});

  final _TileData data;
  final double width;

  @override
  Widget build(BuildContext context) {
    final urgent = data.onTap != null && (data.count ?? 0) > 0;
    final foreground = urgent ? AppPalette.ink : context.colors.onSurface;
    final valueStyle = context.text.headlineMedium?.copyWith(
      color: foreground,
      fontWeight: FontWeight.w900,
    );
    return SizedBox(
      width: width,
      child: PressScale(
        child: Card(
          color: urgent ? AppPalette.sun : null,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: data.onTap,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: urgent
                          ? AppPalette.ink
                          : context.colors.primaryContainer,
                      borderRadius: BorderRadius.circular(AppRadii.md),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.sm),
                      child: Icon(
                        data.icon,
                        color: urgent
                            ? AppPalette.sun
                            : context.colors.onPrimaryContainer,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    data.label,
                    style: context.text.labelLarge?.copyWith(color: foreground),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  if (data.count != null)
                    CountUpText(value: data.count!, style: valueStyle)
                  else
                    Text(data.value, style: valueStyle),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Counts extends StatelessWidget {
  const new({required this.title, required this.counts, required this.label});

  final String title;
  final Map<String, int>? counts;

  /// Libellé d'une clé ; `null` : clé inconnue (affichée telle que reçue).
  final String? Function(String key) label;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final entries = counts?.entries.toList() ?? const [];
    if (entries.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: context.text.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final e in entries)
                Chip(
                  label: Text(l10n.adminCount(label(e.key) ?? e.key, e.value)),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
