import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';

/// Nom de la marque dans une pastille noire, texte jaune.
class BrandWordmark extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppPalette.ink,
        borderRadius: BorderRadius.circular(AppRadii.pill),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.sm,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const ExcludeSemantics(
              child: Icon(
                Icons.star_rounded,
                color: AppPalette.sun,
                size: AppSpacing.xl - AppSpacing.xs,
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            Text(
              l10n.appName,
              style: context.text.titleMedium?.copyWith(
                color: AppPalette.sun,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Pastille décorative qui « saute » à l'apparition, légèrement inclinée.
class _Sticker extends StatelessWidget {
  const new({
    required this.icon,
    required this.background,
    required this.foreground,
    required this.angle,
    this.size = AppSpacing.xxl + AppSpacing.lg,
  });

  final IconData icon;
  final Color background;
  final Color foreground;

  /// Inclinaison en degrés.
  final double angle;
  final double size;

  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.of(context).disableAnimations;
    return ExcludeSemantics(
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: reduce ? 1 : 0, end: 1),
        duration: AppDurations.count,
        curve: Curves.elasticOut,
        builder: (context, t, child) => Transform.scale(
          scale: t,
          child: Transform.rotate(angle: angle * math.pi / 180, child: child),
        ),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(color: background, shape: BoxShape.circle),
          child: Icon(icon, color: foreground, size: size / 2),
        ),
      ),
    );
  }
}

/// Bandeau « vedette » : dégradé de jaunes, formes décoratives et autocollants.
/// Le texte reste noir sur le jaune (contraste ≥ 9:1) quel que soit le thème.
class HeroBanner extends StatelessWidget {
  const new({
    required this.title,
    this.subtitle,
    this.actions = const [],
    this.header,
    super.key,
  });

  final String title;
  final String? subtitle;

  /// Boutons du bandeau : utiliser `AppButtonVariant.dark`.
  final List<Widget> actions;

  /// Ligne du haut (cloche de notifications, par exemple).
  final Widget? header;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadii.xl);
    return Semantics(
      container: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: AppGradients.sun,
          borderRadius: radius,
        ),
        child: ClipRRect(
          borderRadius: radius,
          child: Stack(
            children: [
              // Décor : disques de jaunes différents.
              PositionedDirectional(
                top: -AppSpacing.xxl * 1.5,
                end: -AppSpacing.xxl,
                child: _Disc(
                  size: AppSpacing.xxl * 6,
                  color: AppPalette.banana.withValues(alpha: 0.55),
                ),
              ),
              PositionedDirectional(
                bottom: -AppSpacing.xxl * 2,
                start: -AppSpacing.xxl,
                child: _Disc(
                  size: AppSpacing.xxl * 5,
                  color: AppPalette.amber.withValues(alpha: 0.35),
                ),
              ),
              PositionedDirectional(
                top: AppSpacing.xxl,
                end: AppSpacing.xxl * 4,
                child: _Disc(
                  size: AppSpacing.xl,
                  color: AppPalette.butter.withValues(alpha: 0.8),
                ),
              ),
              const PositionedDirectional(
                bottom: AppSpacing.lg,
                end: AppSpacing.lg,
                child: _Sticker(
                  icon: Icons.videocam_rounded,
                  background: AppPalette.ink,
                  foreground: AppPalette.sun,
                  angle: -8,
                ),
              ),
              const PositionedDirectional(
                top: AppSpacing.lg,
                end: AppSpacing.xxl * 2 + AppSpacing.lg,
                child: _Sticker(
                  icon: Icons.favorite_rounded,
                  background: AppPalette.cream,
                  foreground: AppPalette.ink,
                  angle: 10,
                  size: AppSpacing.xxl + AppSpacing.xs,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (header != null) ...[
                      header!,
                      const SizedBox(height: AppSpacing.lg),
                    ],
                    Padding(
                      // Réserve la place des autocollants à droite.
                      padding: const EdgeInsetsDirectional.only(
                        end: AppSpacing.xxl * 2,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Semantics(
                            header: true,
                            child: Text(
                              title,
                              style: context.text.headlineMedium?.copyWith(
                                color: AppPalette.ink,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                          if (subtitle != null) ...[
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              subtitle!,
                              style: context.text.bodyMedium?.copyWith(
                                color: AppPalette.charcoal,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (actions.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.lg),
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.sm,
                        children: actions,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Disc extends StatelessWidget {
  const new({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    ),
  );
}

/// Tuile d'action : icône sur fond jaune, libellé, chevron. Remplace une pile
/// de boutons pleine largeur par des raccourcis plus lisibles.
class ActionTile extends StatelessWidget {
  const new({
    required this.icon,
    required this.label,
    required this.onTap,
    this.subtitle,
    super.key,
  });

  final IconData icon;
  final String label;
  final String? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadii.lg);
    return PressScale(
      child: Material(
        color: context.colors.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: context.colors.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: AppSpacing.minTapTarget + AppSpacing.xl,
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: context.colors.primary,
                      borderRadius: BorderRadius.circular(AppRadii.md),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Icon(icon, color: context.colors.onPrimary),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(label, style: context.text.titleSmall),
                        if (subtitle != null)
                          Text(
                            subtitle!,
                            style: context.text.bodySmall?.copyWith(
                              color: context.colors.onSurfaceVariant,
                            ),
                          ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_rounded,
                    color: context.colors.onSurfaceVariant,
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

/// Avatar à initiales : la couleur (un des jaunes de la palette) dépend du nom,
/// donc reste la même d'un écran à l'autre.
class InitialsAvatar extends StatelessWidget {
  const new({
    required this.name,
    this.size = AppSpacing.xxl + AppSpacing.md,
    this.imageUrl,
    super.key,
  });

  final String name;
  final double size;

  /// Photo à la place des initiales (lien fourni par le serveur) ; si elle ne
  /// se charge pas, les initiales reviennent.
  final String? imageUrl;

  String get _initials {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    final first = String.fromCharCode(parts.first.runes.first);
    if (parts.length == 1) return first.toUpperCase();
    final last = String.fromCharCode(parts.last.runes.first);
    return (first + last).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final color =
        AppPalette.yellows[name.runes.fold<int>(0, (a, b) => a + b) %
            AppPalette.yellows.length];
    final initials = Text(
      _initials,
      style: context.text.titleSmall?.copyWith(
        color: AppPalette.ink,
        fontWeight: FontWeight.w900,
      ),
    );
    final url = imageUrl;
    return ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: AppPalette.ink, width: 2),
        ),
        child: url == null || url.isEmpty
            ? initials
            : Image.network(
                url,
                width: size,
                height: size,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => initials,
              ),
      ),
    );
  }
}

/// Ligne du haut d'un [HeroBanner] : la marque et, à l'autre bout, une action
/// (cloche). Les boutons d'icône y sont noirs, lisibles sur le jaune dans les
/// deux thèmes.
class HeroHeader extends StatelessWidget {
  const new({this.trailing, super.key});

  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const BrandWordmark(),
        const Spacer(),
        if (trailing != null)
          Theme(
            data: context.theme.copyWith(
              iconButtonTheme: IconButtonThemeData(
                style: IconButton.styleFrom(foregroundColor: AppPalette.ink),
              ),
            ),
            child: trailing!,
          ),
      ],
    );
  }
}

/// Carte « profil » noire : grand avatar, nom en clair, identifiant en jaune.
/// [badge] (statut de validation, par exemple) se place sous le nom.
class ProfileHeader extends StatelessWidget {
  const new({
    required this.name,
    this.handle,
    this.subtitle,
    this.badge,
    super.key,
  });

  final String name;
  final String? handle;
  final String? subtitle;
  final Widget? badge;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadii.xl);
    return DecoratedBox(
      decoration: BoxDecoration(color: AppPalette.ink, borderRadius: radius),
      child: ClipRRect(
        borderRadius: radius,
        child: Stack(
          children: [
            PositionedDirectional(
              top: -AppSpacing.xxl * 1.5,
              end: -AppSpacing.xxl,
              child: _Disc(
                size: AppSpacing.xxl * 5,
                color: AppPalette.sun.withValues(alpha: 0.16),
              ),
            ),
            PositionedDirectional(
              bottom: -AppSpacing.xxl,
              start: AppSpacing.xxl * 3,
              child: _Disc(
                size: AppSpacing.xxl * 2,
                color: AppPalette.honey.withValues(alpha: 0.12),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Row(
                children: [
                  InitialsAvatar(
                    name: name,
                    size: AppSpacing.xxl * 2 + AppSpacing.sm,
                  ),
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Semantics(
                          header: true,
                          child: Text(
                            name,
                            style: context.text.headlineSmall?.copyWith(
                              color: AppPalette.parchment,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                        if (handle != null)
                          Text(
                            handle!,
                            style: context.text.bodyMedium?.copyWith(
                              color: AppPalette.sun,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        if (subtitle != null && subtitle!.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: AppSpacing.xs),
                            child: Text(
                              subtitle!,
                              style: context.text.bodyMedium?.copyWith(
                                color: AppPalette.parchmentDim,
                              ),
                            ),
                          ),
                        if (badge != null)
                          Padding(
                            padding: const EdgeInsets.only(top: AppSpacing.md),
                            // Pastille sur fond crème : un statut vert ou
                            // orange ne se lit pas sur le noir.
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: AppPalette.cream,
                                borderRadius: BorderRadius.circular(
                                  AppRadii.pill,
                                ),
                              ),
                              child: badge,
                            ),
                          ),
                      ],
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

/// Barre de progression en segments (étapes d'une réservation). Les segments
/// se remplissent un à un, une seule fois. Aucun texte visible : le libellé de
/// l'étape courante passe par [semanticLabel] (le statut est déjà écrit
/// ailleurs, dans la pastille).
class StepProgress extends StatelessWidget {
  const new({
    required this.total,
    required this.current,
    required this.semanticLabel,
    super.key,
  });

  /// Nombre d'étapes.
  final int total;

  /// Index (à partir de 0) de l'étape courante ; les précédentes sont faites.
  final int current;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.of(context).disableAnimations;
    final track = context.colors.surfaceContainerHigh;
    return Semantics(
      label: semanticLabel,
      container: true,
      child: ExcludeSemantics(
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: reduce ? current + 1.0 : 0, end: current + 1.0),
          duration: reduce ? Duration.zero : AppDurations.count,
          curve: Curves.easeOutCubic,
          builder: (context, filled, _) => Row(
            children: [
              for (var i = 0; i < total; i++) ...[
                if (i > 0) const SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadii.pill),
                    child: ColoredBox(
                      color: track,
                      child: SizedBox(
                        height: AppSpacing.sm,
                        child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: FractionallySizedBox(
                            widthFactor: (filled - i).clamp(0.0, 1.0),
                            child: ColoredBox(
                              color: i == current
                                  ? AppPalette.honey
                                  : AppPalette.sun,
                              child: const SizedBox.expand(),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Pastille ronde noire avec l'étoile : la marque, en version compacte (menu
/// latéral).
class BrandMark extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: AppLocalizations.of(context).appName,
      child: const ExcludeSemantics(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppPalette.ink,
            shape: BoxShape.circle,
          ),
          child: Padding(
            padding: EdgeInsets.all(AppSpacing.md),
            child: Icon(
              Icons.star_rounded,
              color: AppPalette.sun,
              size: AppSpacing.xl,
            ),
          ),
        ),
      ),
    );
  }
}
