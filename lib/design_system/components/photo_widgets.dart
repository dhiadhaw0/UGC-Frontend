import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/components/tilt_card.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_effects.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';

/// Carte « photo » : image plein cadre, dégradé sombre en bas, titre en blanc,
/// pastilles en verre par-dessus. La photo est décorative : le sens passe par
/// le titre (lu par les lecteurs d'écran).
class PhotoCard extends StatelessWidget {
  const new({
    required this.image,
    required this.title,
    this.subtitle,
    this.topStart,
    this.topEnd,
    this.onTap,
    this.aspectRatio = 4 / 3,
    super.key,
  });

  /// Chemin d'un asset (voir `AppImages`).
  final String image;
  final String title;
  final String? subtitle;

  /// Pastille en haut, côté début (ex. catégorie).
  final Widget? topStart;

  /// Pastille en haut, côté fin (ex. note, favori).
  final Widget? topEnd;
  final VoidCallback? onTap;
  final double aspectRatio;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadii.lg);
    final card = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: AppShadows.soft(context.theme.brightness),
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: AspectRatio(
          // Texte agrandi : la carte devient plus haute pour que le titre tienne.
          aspectRatio: MediaQuery.textScalerOf(context).scale(1) > 1.3
              ? math.min(aspectRatio, 1)
              : aspectRatio,
          child: Stack(
            fit: StackFit.expand,
            children: [
              ExcludeSemantics(
                child: Image.asset(
                  image,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) =>
                      ColoredBox(color: context.colors.surfaceContainerHigh),
                ),
              ),
              const DecoratedBox(
                decoration: BoxDecoration(gradient: AppScrims.photoBottom),
              ),
              if (topStart != null)
                PositionedDirectional(
                  top: AppSpacing.md,
                  start: AppSpacing.md,
                  child: topStart!,
                ),
              if (topEnd != null)
                PositionedDirectional(
                  top: AppSpacing.md,
                  end: AppSpacing.md,
                  child: topEnd!,
                ),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Align(
                  alignment: AlignmentDirectional.bottomStart,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: context.text.titleLarge?.copyWith(
                          color: AppPalette.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      if (subtitle != null)
                        Text(
                          subtitle!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.text.bodySmall?.copyWith(
                            color: AppPalette.white.withValues(alpha: 0.85),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    if (onTap == null) return card;
    return PressScale(
      child: Semantics(
        button: true,
        label: title,
        excludeSemantics: true,
        onTap: onTap,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: TiltCard(radius: radius, child: card),
        ),
      ),
    );
  }
}

/// Pastille « verre » posée sur une photo : icône et/ou texte en blanc sur un
/// voile sombre translucide.
class GlassChip extends StatelessWidget {
  const new({this.icon, this.label, super.key})
    : assert(icon != null || label != null, 'icône ou libellé requis');

  final IconData? icon;
  final String? label;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppPalette.ink.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(AppRadii.pill),
        border: Border.all(color: AppPalette.white.withValues(alpha: 0.25)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs + 2,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null)
              Icon(icon, size: AppSpacing.lg, color: AppPalette.white),
            if (icon != null && label != null)
              const SizedBox(width: AppSpacing.xs),
            if (label != null)
              Flexible(
                child: Text(
                  label!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.labelMedium?.copyWith(
                    color: AppPalette.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Titre de section avec, à l'autre bout, un lien « Voir tout ».
class SectionHeader extends StatelessWidget {
  const new({required this.title, this.actionLabel, this.onAction, super.key});

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Semantics(header: true, child: _TwoToneText(title))),
        if (actionLabel != null && onAction != null)
          TextButton(onPressed: onAction, child: Text(actionLabel!)),
      ],
    );
  }
}

/// Titre de section à deux graisses : le premier mot en gras, la suite en
/// léger (latin seulement : l'arabe garde une seule graisse, ses lettres liées
/// perdent en lisibilité quand le trait s'affine).
class _TwoToneText extends StatelessWidget {
  const new(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    final base = context.text.titleLarge;
    final space = title.indexOf(' ');
    final latin = Localizations.localeOf(context).languageCode != 'ar';
    if (!latin || space <= 0 || space == title.length - 1) {
      return Text(title, style: base?.copyWith(fontWeight: FontWeight.w800));
    }
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: title.substring(0, space),
            style: base?.copyWith(fontWeight: FontWeight.w800),
          ),
          TextSpan(
            text: title.substring(space),
            style: base?.copyWith(
              fontWeight: FontWeight.w300,
              color: context.colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

/// Raccourci carré : icône dans un rond jaune clair, libellé sur deux lignes
/// au plus.
class ShortcutTile extends StatelessWidget {
  const new({
    required this.icon,
    required this.label,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadii.lg);
    return PressScale(
      child: Material(
        color: context.colors.surfaceContainerLow,
        elevation: context.theme.brightness == Brightness.dark ? 0 : 1.5,
        shadowColor: AppPalette.ink.withValues(alpha: 0.12),
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(
            color: context.colors.outlineVariant.withValues(alpha: 0.6),
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.lg,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: context.colors.primaryContainer,
                    shape: BoxShape.circle,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Icon(icon, color: context.colors.onPrimaryContainer),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: context.text.labelMedium?.copyWith(
                    fontWeight: FontWeight.w700,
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

/// Grille de raccourcis : trois colonnes, deux quand le texte est agrandi
/// (accessibilité). Les tuiles d'une même ligne ont la même hauteur.
class ShortcutGrid extends StatelessWidget {
  const new({required this.tiles, super.key});

  final List<ShortcutTile> tiles;

  @override
  Widget build(BuildContext context) {
    final scale = MediaQuery.textScalerOf(context).scale(1);
    final columns = scale > 1.3 ? 2 : 3;
    final rows = <List<ShortcutTile>>[
      for (var i = 0; i < tiles.length; i += columns)
        tiles.sublist(i, (i + columns).clamp(0, tiles.length)),
    ];
    return Column(
      children: [
        for (final (r, row) in rows.indexed) ...[
          if (r > 0) const SizedBox(height: AppSpacing.md),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var c = 0; c < columns; c++) ...[
                  if (c > 0) const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: c < row.length ? row[c] : const SizedBox.shrink(),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// Ligne du haut d'un accueil : avatar à initiales, petite salutation, nom en
/// gras, et à l'autre bout une action (cloche de notifications).
class GreetingHeader extends StatelessWidget {
  const new({
    required this.name,
    required this.greeting,
    this.trailing,
    super.key,
  });

  final String name;
  final String greeting;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InitialsAvatar(name: name),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                greeting,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.text.bodySmall?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.text.titleMedium,
              ),
            ],
          ),
        ),
        ?trailing,
      ],
    );
  }
}

/// Bandeau « photo » de hauteur libre : sert d'en-tête aux écrans d'accueil
/// (connexion, inscription). Contrairement à [PhotoCard], sa hauteur suit son
/// contenu, donc rien ne déborde avec un texte agrandi.
class PhotoBanner extends StatelessWidget {
  const new({
    required this.image,
    required this.title,
    this.subtitle,
    this.header,
    this.large = false,
    super.key,
  });

  final String image;
  final String title;
  final String? subtitle;

  /// Ligne du haut (logo).
  final Widget? header;

  /// Héros d'une page d'accueil : titre plus grand, bandeau plus haut.
  final bool large;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadii.xl);
    return Semantics(
      container: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: radius,
          boxShadow: AppShadows.soft(context.theme.brightness),
        ),
        child: ClipRRect(
          borderRadius: radius,
          child: Stack(
            children: [
              Positioned.fill(
                child: ExcludeSemantics(
                  child: Image.asset(
                    image,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) =>
                        const ColoredBox(color: AppPalette.charcoal),
                  ),
                ),
              ),
              const Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(gradient: AppScrims.photoBottom),
                ),
              ),
              ConstrainedBox(
                constraints: BoxConstraints(minHeight: large ? 340 : 220),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ?header,
                      SizedBox(
                        height: large ? AppSpacing.xxl * 3 : AppSpacing.xxl,
                      ),
                      Text(
                        title,
                        style:
                            (large
                                    ? context.text.headlineLarge
                                    : context.text.headlineSmall)
                                ?.copyWith(
                                  color: AppPalette.white,
                                  fontWeight: FontWeight.w800,
                                ),
                      ),
                      if (subtitle != null) ...[
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          subtitle!,
                          style:
                              (large
                                      ? context.text.bodyLarge
                                      : context.text.bodyMedium)
                                  ?.copyWith(
                                    color: AppPalette.white.withValues(
                                      alpha: 0.9,
                                    ),
                                  ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Fond de l'écran : en thème sombre, une lueur jaune douce en haut (comme les
/// références « mode sombre chaud ») ; en thème clair, rien. Statique, sans
/// animation.
class GlowBackdrop extends StatelessWidget {
  const new({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (context.theme.brightness != Brightness.dark) return child;
    return Stack(
      children: [
        Positioned.fill(
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: AlignmentDirectional.topEnd.resolve(
                    Directionality.of(context),
                  ),
                  radius: 1.1,
                  colors: [
                    AppPalette.sun.withValues(alpha: 0.16),
                    AppPalette.sun.withValues(alpha: 0),
                  ],
                ),
              ),
            ),
          ),
        ),
        child,
      ],
    );
  }
}
