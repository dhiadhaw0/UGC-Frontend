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
import 'package:yougc/design_system/tokens/app_effects.dart';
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
          final actions = <_TileData>[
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
          ];
          final kpis = <_TileData>[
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
          return Column(
            children: [
              CapsuleHeader(
                title: l10n.homeAdminTitle,
                bottom: Text(
                  l10n.adminHeroSubtitle,
                  style: context.text.bodyMedium?.copyWith(
                    color: AppPalette.parchmentDim,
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
                                          _Tile(data: t, width: tileWidth),
                                      ],
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(height: AppSpacing.md),
                              Reveal(
                                index: 1,
                                child: _EscrowCard(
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
                                      for (final t in kpis) _KpiTile(data: t),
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

/// Gros bandeau noir : les fonds en séquestre, le chiffre à surveiller.
class _EscrowCard extends StatelessWidget {
  const new({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppPalette.ink,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        boxShadow: AppShadows.soft(context.theme.brightness),
        gradient: const RadialGradient(
          center: AlignmentDirectional.topEnd,
          radius: 1.2,
          colors: [Color(0x66FFCC1F), AppPalette.ink],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Row(
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: AppGradients.sun,
                borderRadius: BorderRadius.circular(AppRadii.md),
              ),
              child: const Padding(
                padding: EdgeInsets.all(AppSpacing.md),
                child: Icon(Icons.lock_clock_rounded, color: AppPalette.ink),
              ),
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: context.text.labelLarge?.copyWith(
                      color: AppPalette.parchmentDim,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      value,
                      maxLines: 1,
                      style: context.text.displaySmall?.copyWith(
                        color: AppPalette.cream,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Indicateur d'argent : montant sur une seule ligne (réduit si besoin).
class _KpiTile extends StatelessWidget {
  const new({required this.data});

  final _TileData data;

  @override
  Widget build(BuildContext context) {
    return Card(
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
                padding: const EdgeInsets.all(AppSpacing.sm),
                child: Icon(
                  data.icon,
                  color: context.colors.onPrimaryContainer,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(data.label, style: context.text.labelLarge),
                  const SizedBox(height: AppSpacing.xs),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      data.value,
                      maxLines: 1,
                      style: context.text.titleLarge?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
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
