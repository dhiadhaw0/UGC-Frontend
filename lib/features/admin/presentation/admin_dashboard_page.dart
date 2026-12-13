import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/capsule_header.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/admin/application/admin_providers.dart';
import 'package:yougc/features/admin/domain/admin_labels.dart';
import 'package:yougc/features/admin/presentation/admin_home_growth.dart';
import 'package:yougc/features/admin/presentation/admin_home_sections.dart';
import 'package:yougc/features/admin/presentation/admin_role_home.dart';
import 'package:yougc/features/admin/presentation/admin_stat_widgets.dart';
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
    final home = ref.watch(adminHomeProvider);
    final homeView = home.value;
    final role = homeView?.role;
    // Le rôle décide de l'accueil : on attend la réponse pour ne pas montrer
    // un instant l'accueil d'un autre rôle. Si elle échoue, l'accueil général
    // reste utilisable (le serveur reste juge de chaque rubrique).
    if (home.isLoading && !home.hasValue) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.homeAdminTitle)),
        body: const LoadingView(),
      );
    }
    if (homeView != null &&
        role != null &&
        role != AdminRole.SUPER &&
        role != AdminRole.unknownDefaultOpenApi) {
      return AdminRoleHome(view: homeView);
    }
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
          final actions = <AdminTileData>[
            AdminTileData(
              label: l10n.adminDashboardPendingCreators,
              value: '${d.creatorsPendingVerification ?? 0}',
              icon: Icons.how_to_reg_rounded,
              count: d.creatorsPendingVerification ?? 0,
              onTap: () => context.go(AppRoutes.adminCreators),
            ),
            AdminTileData(
              label: l10n.adminDashboardOpenDisputes,
              value: '${d.openDisputes ?? 0}',
              icon: Icons.gavel_rounded,
              count: d.openDisputes ?? 0,
              onTap: () => context.go(AppRoutes.adminDisputes),
            ),
          ];
          final kpis = <AdminTileData>[
            AdminTileData(
              label: l10n.adminDashboardReleased,
              value: money(d.releasedAmount),
              icon: Icons.send_rounded,
            ),
            AdminTileData(
              label: l10n.adminDashboardRevenue,
              value: money(d.platformRevenue),
              icon: Icons.trending_up_rounded,
            ),
            AdminTileData(
              label: l10n.adminDashboardRefunded,
              value: money(d.refundedAmount),
              icon: Icons.undo_rounded,
            ),
          ];
          return Column(
            children: [
              CapsuleHeader(
                title: l10n.homeAdminTitle,
                bottom: Text(
                  l10n.adminHeroSubtitle,
                  style: context.text.bodyMedium?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              ),
              Expanded(
                child: RefreshIndicator(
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
                            maxWidth:
                                AppBreakpoints.desktop - AppSpacing.xxl * 2,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              if (homeView?.alerts != null) ...[
                                AdminAlertsSection(alerts: homeView!.alerts!),
                                const SizedBox(height: AppSpacing.lg),
                              ],
                              Reveal(
                                child: LayoutBuilder(
                                  builder: (context, box) {
                                    final tileWidth =
                                        (box.maxWidth - AppSpacing.md) / 2;
                                    return Wrap(
                                      spacing: AppSpacing.md,
                                      runSpacing: AppSpacing.md,
                                      children: [
                                        for (final t in actions)
                                          AdminStatTile(
                                            data: t,
                                            width: tileWidth,
                                          ),
                                      ],
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(height: AppSpacing.md),
                              Reveal(
                                index: 1,
                                child: AdminEscrowCard(
                                  label: l10n.adminDashboardEscrowed,
                                  value: money(d.escrowedAmount),
                                ),
                              ),
                              const SizedBox(height: AppSpacing.md),
                              Reveal(
                                index: 2,
                                child: LayoutBuilder(
                                  builder: (context, box) {
                                    // Trois colonnes sur écran large, sinon
                                    // une liste : un montant ne se coupe jamais.
                                    final wide = box.maxWidth >= 600;
                                    final tiles = [
                                      for (final t in kpis)
                                        AdminKpiTile(data: t),
                                    ];
                                    if (wide) {
                                      return Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          for (final (i, t)
                                              in tiles.indexed) ...[
                                            if (i > 0)
                                              const SizedBox(
                                                width: AppSpacing.md,
                                              ),
                                            Expanded(child: t),
                                          ],
                                        ],
                                      );
                                    }
                                    return Column(
                                      children: [
                                        for (final (i, t) in tiles.indexed) ...[
                                          if (i > 0)
                                            const SizedBox(
                                              height: AppSpacing.md,
                                            ),
                                          t,
                                        ],
                                      ],
                                    );
                                  },
                                ),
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
                              if (homeView?.growth != null)
                                AdminGrowthSection(growth: homeView!.growth!),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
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

/// Répartition par clé : chaque ligne porte une barre proportionnelle à la plus
/// grande valeur du groupe (effet visuel seulement : aucun calcul métier).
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
    final top = entries
        .map((e) => e.value)
        .fold<int>(1, (a, b) => b > a ? b : a);
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: context.text.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (i, e) in entries.indexed) ...[
                    if (i > 0) const SizedBox(height: AppSpacing.md),
                    _BarRow(
                      text: l10n.adminCount(label(e.key) ?? e.key, e.value),
                      fraction: e.value / top,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BarRow extends StatelessWidget {
  const new({required this.text, required this.fraction});

  final String text;
  final double fraction;

  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.of(context).disableAnimations;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(text, style: context.text.labelLarge),
        const SizedBox(height: AppSpacing.xs),
        TweenAnimationBuilder<double>(
          tween: Tween(begin: reduce ? fraction : 0, end: fraction),
          duration: reduce ? Duration.zero : AppDurations.enter * 2,
          curve: Curves.easeOutCubic,
          builder: (context, value, _) => ClipRRect(
            borderRadius: BorderRadius.circular(AppRadii.pill),
            child: SizedBox(
              height: AppSpacing.sm,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: ColoredBox(color: context.colors.surfaceContainer),
                  ),
                  FractionallySizedBox(
                    widthFactor: value.clamp(0.04, 1),
                    alignment: AlignmentDirectional.centerStart,
                    child: const DecoratedBox(
                      decoration: BoxDecoration(gradient: AppGradients.sun),
                      child: SizedBox.expand(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
