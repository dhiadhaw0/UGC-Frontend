import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/admin/presentation/admin_home_sections.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Hauteur de la plus grande barre d'une courbe.
const double _chartHeight = 64;

/// Croissance sur 30 jours (tous les rôles) : inscriptions, volume de
/// paiements par devise, puis « Top marques » et « Top créateurs ».
///
/// Séries, classements et pics viennent du serveur ; l'écran ne fait que les
/// dessiner. Un montant n'est jamais additionné entre deux devises (une courbe
/// par devise) ; seuls des **comptes** (inscriptions) sont totalisés.
class AdminGrowthSection extends StatelessWidget {
  const new({required this.growth, super.key});

  final AdminHomeGrowth growth;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final signups = growth.signups ?? const <AdminHomeSignupDay>[];
    final brands = signups.fold<int>(0, (a, d) => a + (d.brands ?? 0));
    final creators = signups.fold<int>(0, (a, d) => a + (d.creators ?? 0));
    final series = growth.paymentVolume ?? const <AdminHomeVolumeSeries>[];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AdminHomeTitle(l10n.ahGrowthTitle),
        _ChartCard(
          title: l10n.ahGrowthSignups,
          caption: l10n.ahGrowthSignupsTotals(brands, creators),
          values: [
            for (final d in signups) (d.brands ?? 0) + (d.creators ?? 0),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        if (series.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Text(
                l10n.ahGrowthNoVolume,
                style: context.text.bodyMedium,
              ),
            ),
          )
        else
          for (final s in series) ...[
            _VolumeCard(series: s, locale: locale),
            const SizedBox(height: AppSpacing.md),
          ],
        _TopList(
          title: l10n.ahTopBrands,
          empty: l10n.ahTopEmpty,
          rows: [
            for (final b in growth.topBrands ?? const <AdminHomeTopBrand>[])
              (
                name: b.name ?? '',
                caption: l10n.ahTopBrandRow(b.payments ?? 0),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        _TopList(
          title: l10n.ahTopCreators,
          empty: l10n.ahTopEmpty,
          rows: [
            for (final c in growth.topCreators ?? const <AdminHomeTopCreator>[])
              (
                name: c.name ?? '',
                caption: l10n.ahTopCreatorRow(c.releasedShares ?? 0),
              ),
          ],
        ),
      ],
    );
  }
}

/// Courbe de volume d'une devise : pic et valeur du jour tels que les donne
/// le serveur (valeurs choisies dans la série, rien d'additionné).
class _VolumeCard extends StatelessWidget {
  const new({required this.series, required this.locale});

  final AdminHomeVolumeSeries series;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final days = series.days ?? const <AdminHomeVolumeDay>[];
    num peak = 0;
    for (final d in days) {
      if ((d.amount ?? 0) > peak) peak = d.amount!;
    }
    final today = days.isEmpty ? 0 : (days.last.amount ?? 0);
    String money(num v) =>
        formatMoney(v, currency: series.currency, locale: locale);
    return _ChartCard(
      title: l10n.ahGrowthVolume(series.currency ?? ''),
      caption:
          '${l10n.ahGrowthPeak(money(peak))} · '
          '${l10n.ahGrowthToday(money(today))}',
      values: [for (final d in days) d.amount ?? 0],
    );
  }
}

class _ChartCard extends StatelessWidget {
  const new({required this.title, required this.caption, required this.values});

  final String title;
  final String caption;
  final List<num> values;

  @override
  Widget build(BuildContext context) {
    final top = values.fold<double>(0, (a, v) => v > a ? v.toDouble() : a);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Semantics(
          container: true,
          label: '$title, $caption',
          child: ExcludeSemantics(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(title, style: context.text.labelLarge),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  caption,
                  style: context.text.bodySmall?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                SizedBox(
                  height: _chartHeight,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      for (final (i, v) in values.indexed)
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.xs / 4,
                            ),
                            child: Container(
                              height: top <= 0
                                  ? AppSpacing.xs / 2
                                  : (_chartHeight * (v.toDouble() / top)).clamp(
                                      AppSpacing.xs / 2,
                                      _chartHeight,
                                    ),
                              decoration: BoxDecoration(
                                color: i == values.length - 1
                                    ? AppPalette.sun
                                    : AppPalette.sun.withValues(alpha: 0.45),
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.xs / 4,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

typedef _TopRow = ({String name, String caption});

class _TopList extends StatelessWidget {
  const new({required this.title, required this.empty, required this.rows});

  final String title;
  final String empty;
  final List<_TopRow> rows;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(title, style: context.text.titleSmall),
            ),
            const SizedBox(height: AppSpacing.sm),
            if (rows.isEmpty)
              Text(
                empty,
                style: context.text.bodySmall?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              )
            else
              for (final (i, r) in rows.indexed)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
                  child: Row(
                    children: [
                      ExcludeSemantics(
                        child: SizedBox(
                          width: AppSpacing.xl,
                          child: Text(
                            NumberFormat.decimalPattern(
                              Localizations.localeOf(context).languageCode,
                            ).format(i + 1),
                            style: context.text.labelLarge?.copyWith(
                              color: context.semantic.accent,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          r.name,
                          style: context.text.bodyMedium,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Flexible(
                        child: Text(
                          r.caption,
                          textAlign: TextAlign.end,
                          style: context.text.bodySmall?.copyWith(
                            color: context.colors.onSurfaceVariant,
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
