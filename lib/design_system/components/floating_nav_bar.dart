import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_effects.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';

/// Barre de navigation du bas en « pilule » flottante : noire, détachée des
/// bords, onglet actif en jaune avec son libellé. C'est un vrai
/// `NavigationBar` (focus, sémantique, pastille de messages non lus) habillé
/// autrement.
class FloatingNavBar extends StatelessWidget {
  const new({
    required this.selectedIndex,
    required this.onDestinationSelected,
    required this.destinations,
    super.key,
  });

  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final List<NavigationDestination> destinations;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadii.pill);
    final label = context.text.labelSmall?.copyWith(
      fontSize: 10,
      letterSpacing: 0,
    );
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.md,
          AppSpacing.sm,
          AppSpacing.md,
          AppSpacing.md,
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppPalette.ink,
            borderRadius: radius,
            boxShadow: AppShadows.floating(context.theme.brightness),
          ),
          child: ClipRRect(
            borderRadius: radius,
            child: NavigationBarTheme(
              data: NavigationBarThemeData(
                backgroundColor: Colors.transparent,
                surfaceTintColor: Colors.transparent,
                elevation: 0,
                height: AppSpacing.minTapTarget + AppSpacing.lg,
                indicatorColor: Colors.transparent,
                indicatorShape: RoundedRectangleBorder(borderRadius: radius),
                labelTextStyle: WidgetStateProperty.resolveWith(
                  (states) => label?.copyWith(
                    fontWeight: states.contains(WidgetState.selected)
                        ? FontWeight.w700
                        : FontWeight.w600,
                    // Le jaune de la pastille passe sous le libellé : noir.
                    color: states.contains(WidgetState.selected)
                        ? AppPalette.ink
                        : AppPalette.parchmentDim,
                  ),
                ),
                iconTheme: WidgetStateProperty.resolveWith(
                  (states) => IconThemeData(
                    color: states.contains(WidgetState.selected)
                        ? AppPalette.ink
                        : AppPalette.parchmentDim,
                  ),
                ),
              ),
              child: Stack(
                children: [
                  // Pastille jaune qui glisse (et dépasse un peu) d'un onglet
                  // à l'autre : l'indicateur « liquide ».
                  Positioned.fill(
                    child: ExcludeSemantics(
                      child: _SlidingPill(
                        index: selectedIndex,
                        count: destinations.length,
                        label: selectedIndex < destinations.length
                            ? destinations[selectedIndex].label
                            : '',
                        labelStyle: label?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  NavigationBar(
                    selectedIndex: selectedIndex,
                    onDestinationSelected: onDestinationSelected,
                    labelBehavior:
                        NavigationDestinationLabelBehavior.alwaysShow,
                    destinations: destinations,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Pastille jaune de l'onglet actif. Elle fait au moins la largeur de
/// l'onglet et s'élargit au besoin pour contenir le libellé (en français
/// « Réservations » dépasse un cinquième d'une barre de téléphone : le texte
/// noir sortait alors de la pastille, sur le fond noir de la barre).
class _SlidingPill extends StatelessWidget {
  const new({
    required this.index,
    required this.count,
    required this.label,
    required this.labelStyle,
  });

  final int index;
  final int count;
  final String label;
  final TextStyle? labelStyle;

  @override
  Widget build(BuildContext context) {
    if (count < 1) return const SizedBox.shrink();
    final reduce = MediaQuery.of(context).disableAnimations;
    final labelWidth = (TextPainter(
      text: TextSpan(text: label, style: labelStyle),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: 1,
    )..layout()).width;
    return LayoutBuilder(
      builder: (context, box) {
        final slot = box.maxWidth / count;
        final base = slot - 2 * AppSpacing.xs;
        final width = (labelWidth + AppSpacing.lg).clamp(base, box.maxWidth);
        final start = (slot * (index + 0.5) - width / 2).clamp(
          0.0,
          box.maxWidth - width,
        );
        return Stack(
          children: [
            AnimatedPositionedDirectional(
              duration: reduce
                  ? Duration.zero
                  : const Duration(milliseconds: 420),
              curve: Curves.easeOutBack,
              start: start,
              top: AppSpacing.xs,
              bottom: AppSpacing.xs,
              width: width,
              child: const DecoratedBox(
                decoration: BoxDecoration(
                  color: AppPalette.sun,
                  borderRadius: BorderRadius.all(
                    Radius.circular(AppRadii.pill),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
