import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';

/// Le « mur » de l'application : fond de chaque écran. Un dégradé crème → lin
/// avec deux halos (jaune en haut, beurre en bas) en clair ; noir chaud avec
/// une lueur dorée en sombre. Chaque route dessine le sien (voir
/// [WallTransitionsBuilder]) : les `Scaffold` sont transparents.
class AppWall extends StatelessWidget {
  const new({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final dark = context.theme.brightness == Brightness.dark;
    return RepaintBoundary(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: dark
                ? const [AppPalette.night, AppPalette.night1]
                : const [AppPalette.cream, AppPalette.linen],
          ),
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: const AlignmentDirectional(1.1, -1),
              radius: 1,
              colors: [
                AppPalette.sun.withValues(alpha: dark ? 0.14 : 0.26),
                AppPalette.sun.withValues(alpha: 0),
              ],
            ),
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const AlignmentDirectional(-1.2, 1.1),
                radius: 0.9,
                colors: [
                  (dark ? AppPalette.honey : AppPalette.butter).withValues(
                    alpha: dark ? 0.08 : 0.55,
                  ),
                  AppPalette.butter.withValues(alpha: 0),
                ],
              ),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Transition entre écrans : fondu + léger glissement vers le sens de lecture,
/// sur un mur complet (les écrans se recouvrent proprement même si leur
/// `Scaffold` est transparent). Sans animation si l'utilisateur la réduit.
class WallTransitionsBuilder extends PageTransitionsBuilder {
  const new();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final wall = AppWall(child: child);
    if (route.isFirst || MediaQuery.of(context).disableAnimations) return wall;
    final curved = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutCubic,
    );
    final sign = Directionality.of(context) == TextDirection.rtl ? -1.0 : 1.0;
    return FadeTransition(
      opacity: curved,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: Offset(0.07 * sign, 0),
          end: Offset.zero,
        ).animate(curved),
        child: wall,
      ),
    );
  }
}
