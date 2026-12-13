import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_effects.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';

/// Contenu du haut d'un [HeroSheetView]. [offset] = pixels déjà défilés,
/// [t] = 0 (grand) → 1 (réduit).
typedef HeroBuilder = Widget Function(
  BuildContext context,
  double offset,
  double t,
);

/// Écran « héros + feuille » : un grand en-tête noir à lueur dorée (parallaxe)
/// qui se réduit en barre compacte quand on défile, et une feuille claire aux
/// coins arrondis qui remonte par-dessus. Tout suit le doigt : aucune
/// animation à durée, donc rien qui boucle.
class HeroSheetView extends StatelessWidget {
  const new({
    required this.expanded,
    required this.collapsed,
    required this.children,
    this.expandedHeight = 300,
    this.collapsedHeight = 72,
    this.background,
    this.controller,
    super.key,
  });

  /// En-tête grand (s'estompe en défilant).
  final HeroBuilder expanded;

  /// Barre compacte (apparaît en fin de défilement).
  final HeroBuilder collapsed;

  /// Contenu de la feuille.
  final List<Widget> children;
  final double expandedHeight;
  final double collapsedHeight;

  /// Photo plein cadre sous l'en-tête (remplace la lueur dorée) : elle se
  /// fond dans le noir quand la barre se réduit.
  final Widget? background;
  final ScrollController? controller;

  @override
  Widget build(BuildContext context) {
    final sheet = context.theme.brightness == Brightness.dark
        ? AppPalette.night
        : AppPalette.cream;
    return CustomScrollView(
      controller: controller,
      slivers: [
        SliverPersistentHeader(
          pinned: true,
          delegate: _HeroDelegate(
            expanded: expanded,
            collapsed: collapsed,
            maxHeight: expandedHeight,
            minHeight: collapsedHeight,
            sheetColor: sheet,
            background: background,
          ),
        ),
        SliverFillRest(
          child: ColoredBox(
            color: sheet,
            child: Align(
              alignment: AlignmentDirectional.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppBreakpoints.contentMax,
                ),
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(
                    AppSpacing.lg,
                    AppSpacing.sm,
                    AppSpacing.lg,
                    AppSpacing.xxl * 2,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: children,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _HeroDelegate extends SliverPersistentHeaderDelegate {
  new({
    required this.expanded,
    required this.collapsed,
    required this.maxHeight,
    required this.minHeight,
    required this.sheetColor,
    this.background,
  });

  final Widget? background;
  final HeroBuilder expanded;
  final HeroBuilder collapsed;
  final double maxHeight;
  final double minHeight;
  final Color sheetColor;

  static const double _lip = AppRadii.xl;

  @override
  double get maxExtent => maxHeight;

  @override
  double get minExtent => minHeight;

  @override
  bool shouldRebuild(_HeroDelegate old) =>
      old.maxHeight != maxHeight ||
      old.minHeight != minHeight ||
      old.sheetColor != sheetColor ||
      old.background != background ||
      old.expanded != expanded ||
      old.collapsed != collapsed;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final range = maxHeight - minHeight;
    final t = range <= 0 ? 1.0 : (shrinkOffset / range).clamp(0.0, 1.0);
    final fadeOut = (1 - t * 1.7).clamp(0.0, 1.0);
    final fadeIn = ((t - 0.45) * 2.2).clamp(0.0, 1.0);
    final dark = context.theme.brightness == Brightness.dark;

    return ClipRect(
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Fond noir, bas arrondi quand la barre est réduite.
          DecoratedBox(
            decoration: BoxDecoration(
              color: dark ? AppPalette.night3 : AppPalette.ink,
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(_lip * t),
              ),
            ),
          ),
          if (background != null)
            Positioned.fill(
              child: Opacity(
                opacity: (1 - t * 1.4).clamp(0.0, 1.0),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Transform.translate(
                      offset: Offset(0, shrinkOffset * 0.25),
                      child: background,
                    ),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: AppScrims.photoBottom,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          // Lueur dorée : elle glisse moins vite que le contenu (parallaxe).
          if (background == null)
            Positioned.fill(
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: AlignmentDirectional(
                        0.95 - t * 0.5,
                        -0.9 + t * 1.2,
                      ),
                      radius: 0.9,
                      colors: [
                        AppPalette.sun.withValues(alpha: 0.55 * (1 - t * 0.5)),
                        AppPalette.sun.withValues(alpha: 0),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          if (background == null)
            Positioned.fill(
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: const AlignmentDirectional(-1.1, 0.9),
                      radius: 0.8,
                      colors: [
                        AppPalette.honey.withValues(alpha: 0.22 * (1 - t)),
                        AppPalette.honey.withValues(alpha: 0),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          // Grand en-tête : monte plus lentement que le défilement.
          if (fadeOut > 0)
            Positioned(
              left: 0,
              right: 0,
              top: -shrinkOffset * 0.35,
              height: maxHeight - _lip,
              child: IgnorePointer(
                ignoring: t > 0.5,
                child: Opacity(
                  opacity: fadeOut,
                  child: Align(
                    alignment: AlignmentDirectional.topCenter,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: AppBreakpoints.contentMax,
                      ),
                      child: expanded(context, shrinkOffset, t),
                    ),
                  ),
                ),
              ),
            ),
          // Barre compacte.
          if (fadeIn > 0)
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              height: minHeight,
              child: Opacity(
                opacity: fadeIn,
                child: Align(
                  alignment: AlignmentDirectional.topCenter,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: AppBreakpoints.contentMax,
                    ),
                    child: collapsed(context, shrinkOffset, t),
                  ),
                ),
              ),
            ),
          // Le bord arrondi de la feuille, dessiné dans l'en-tête pour que la
          // jonction soit parfaite ; il disparaît quand la barre se réduit.
          if (t < 1)
            PositionedDirectional(
              start: 0,
              end: 0,
              bottom: 0,
              height: _lip * (1 - t),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: sheetColor,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(_lip),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Remplit la place restante du défilement (hauteur minimale = reste de
/// l'écran) sans mesurer son contenu : contrairement à
/// `SliverFillRemaining(hasScrollBody: false)`, elle supporte une grille ou une
/// liste « shrinkWrap » à l'intérieur.
class SliverFillRest extends StatelessWidget {
  const new({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SliverLayoutBuilder(
      builder: (context, constraints) => SliverToBoxAdapter(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: constraints.remainingPaintExtent,
          ),
          child: child,
        ),
      ),
    );
  }
}
