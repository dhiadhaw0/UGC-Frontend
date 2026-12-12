import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_effects.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';

/// Carte noire à lueur dorée qui met **un chiffre** en avant (prix d'une offre,
/// solde…). Le montant est affiché tel que le serveur le donne, sur une seule
/// ligne (réduit si le texte est agrandi).
class InkCard extends StatelessWidget {
  const new({
    required this.icon,
    required this.label,
    required this.value,
    this.caption,
    super.key,
  });

  final IconData icon;
  final String label;
  final String value;

  /// Ligne d'explication sous le montant (délai, validité…).
  final String? caption;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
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
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: ExcludeSemantics(
                  child: Icon(icon, color: AppPalette.ink),
                ),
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
                  if (caption != null)
                    Text(
                      caption!,
                      style: context.text.bodyMedium?.copyWith(
                        color: AppPalette.parchmentDim,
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
