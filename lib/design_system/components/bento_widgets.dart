import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_effects.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';

/// Teinte d'une tuile « bento ».
enum BentoTone { sun, ink, light, sand }

/// Tuile de raccourci : grosse icône en filigrane, pastille d'icône, libellé en
/// gras en bas, flèche « ouvrir » en haut. La couleur donne le rythme de la
/// grille ; le sens passe toujours par le libellé.
class BentoTile extends StatelessWidget {
  const new({
    required this.icon,
    required this.label,
    required this.onTap,
    this.tone = BentoTone.light,
    this.minHeight = 128,
    super.key,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final BentoTone tone;
  final double minHeight;

  @override
  Widget build(BuildContext context) {
    final dark = context.theme.brightness == Brightness.dark;
    final (
      Color? fill,
      Gradient? gradient,
      Color fg,
      Color disc,
      Color onDisc,
    ) = switch (tone) {
      BentoTone.sun => (
        null,
        AppGradients.sun,
        AppPalette.ink,
        AppPalette.ink,
        AppPalette.sun,
      ),
      BentoTone.ink => (
        dark ? AppPalette.night4 : AppPalette.ink,
        null,
        AppPalette.cream,
        AppPalette.sun,
        AppPalette.ink,
      ),
      BentoTone.light => (
        context.colors.surfaceContainerLowest,
        null,
        context.colors.onSurface,
        context.colors.primaryContainer,
        context.colors.onPrimaryContainer,
      ),
      BentoTone.sand => (
        dark ? AppPalette.night2 : AppPalette.oat,
        null,
        context.colors.onSurface,
        dark ? AppPalette.night4 : AppPalette.white,
        context.colors.onSurface,
      ),
    };
    final radius = BorderRadius.circular(AppRadii.xl - AppSpacing.xs);
    return PressScale(
      child: Semantics(
        button: true,
        label: label,
        excludeSemantics: true,
        onTap: onTap,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: fill,
            gradient: gradient,
            borderRadius: radius,
            boxShadow: tone == BentoTone.light || tone == BentoTone.sun
                ? AppShadows.soft(context.theme.brightness)
                : null,
          ),
          child: Material(
            type: MaterialType.transparency,
            borderRadius: radius,
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: minHeight),
                child: Stack(
                  children: [
                    // Filigrane : grosse icône penchée, rognée par le coin.
                    PositionedDirectional(
                      end: -AppSpacing.lg,
                      bottom: -AppSpacing.lg,
                      child: ExcludeSemantics(
                        child: Transform.rotate(
                          angle: -0.25,
                          child: Icon(
                            icon,
                            size: 104,
                            color: fg.withValues(alpha: 0.09),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              DecoratedBox(
                                decoration: BoxDecoration(
                                  color: disc,
                                  shape: BoxShape.circle,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(AppSpacing.sm),
                                  child: Icon(
                                    icon,
                                    color: onDisc,
                                    size: AppSpacing.xl,
                                  ),
                                ),
                              ),
                              const Spacer(),
                              Icon(
                                Icons.north_east_rounded,
                                size: AppSpacing.xl - AppSpacing.xs,
                                color: fg.withValues(alpha: 0.55),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          Text(
                            label,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: context.text.titleSmall?.copyWith(
                              color: fg,
                              fontWeight: FontWeight.w800,
                              height: 1.15,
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
        ),
      ),
    );
  }
}

/// Grille « bento » : une grande tuile à gauche, deux petites empilées à
/// droite, puis des rangées de deux. Texte agrandi : une seule colonne.
/// Les trois premières tuiles sont les plus visibles : y mettre l'essentiel.
class BentoGrid extends StatelessWidget {
  const new({required this.tiles, super.key});

  final List<BentoTile> tiles;

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(width: AppSpacing.md, height: AppSpacing.md);
    final scale = MediaQuery.textScalerOf(context).scale(1);
    if (scale > 1.3 || tiles.length < 3) {
      return Column(
        children: [
          for (final (i, t) in tiles.indexed) ...[if (i > 0) gap, t],
        ],
      );
    }
    final rest = tiles.sublist(3);
    return Column(
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: tiles[0]),
              gap,
              Expanded(
                child: Column(
                  children: [
                    Expanded(child: tiles[1]),
                    gap,
                    Expanded(child: tiles[2]),
                  ],
                ),
              ),
            ],
          ),
        ),
        for (var i = 0; i < rest.length; i += 2) ...[
          gap,
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: rest[i]),
                gap,
                Expanded(
                  child: i + 1 < rest.length
                      ? rest[i + 1]
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
