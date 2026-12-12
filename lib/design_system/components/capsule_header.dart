import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';

/// En-tête « capsule » des écrans d'onglet qui n'ont pas de barre d'application
/// (réservations, messages) : même noir et mêmes coins arrondis que
/// l'`AppBar` du thème, avec un titre, une action facultative à droite et du
/// contenu sous le titre (filtres).
class CapsuleHeader extends StatelessWidget {
  const new({required this.title, this.trailing, this.bottom, super.key});

  final String title;
  final Widget? trailing;
  final Widget? bottom;

  @override
  Widget build(BuildContext context) {
    final dark = context.theme.brightness == Brightness.dark;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: dark ? AppPalette.night3 : AppPalette.ink,
        borderRadius: const BorderRadius.vertical(
          bottom: Radius.circular(AppRadii.xl),
        ),
      ),
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppBreakpoints.contentMax,
          ),
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.lg,
              AppSpacing.lg,
              AppSpacing.lg,
              AppSpacing.lg,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Semantics(
                        header: true,
                        child: Text(
                          title,
                          style: context.text.headlineSmall?.copyWith(
                            color: AppPalette.cream,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                    ?trailing,
                  ],
                ),
                if (bottom != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  bottom!,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
