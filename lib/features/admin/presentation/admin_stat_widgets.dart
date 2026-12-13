import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_effects.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';

// Tuiles de l'accueil de l'administrateur, partagées par le tableau de bord
// et les blocs de rôle.

class AdminTileData {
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
class AdminStatTile extends StatelessWidget {
  const new({required this.data, required this.width, super.key});

  final AdminTileData data;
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
class AdminEscrowCard extends StatelessWidget {
  const new({required this.label, required this.value, super.key});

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
class AdminKpiTile extends StatelessWidget {
  const new({required this.data, super.key});

  final AdminTileData data;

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
