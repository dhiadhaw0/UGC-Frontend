import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/hero_sheet.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/notifications/presentation/notification_bell.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';

/// Accueil « héros + feuille » commun aux deux rôles : salutation, grand titre
/// et bouton d'action sur fond noir à lueur dorée, deux photos inclinées qui
/// glissent en parallaxe, puis la feuille claire avec [children].
class HomeHeroSheet extends StatelessWidget {
  const new({
    required this.name,
    required this.headline,
    required this.photos,
    required this.children,
    this.ctaLabel,
    this.onCta,
    super.key,
  });

  final String name;
  final String headline;

  /// Deux chemins d'assets (voir `AppImages`).
  final List<String> photos;
  final String? ctaLabel;
  final VoidCallback? onCta;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scale = MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 2.2);
    final narrow = scale > 1.2 || MediaQuery.sizeOf(context).width < 360;
    final cta = ctaLabel != null && onCta != null;

    return HeroSheetView(
      expandedHeight: (cta ? 352.0 : 236.0) * scale,
      collapsedHeight: 72,
      expanded: (context, offset, t) => Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _TopRow(name: name, greeting: l10n.homeGreeting),
            const SizedBox(height: AppSpacing.lg),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 6,
                    child: Text(
                      headline,
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.headlineSmall?.copyWith(
                        color: AppPalette.white,
                        fontWeight: FontWeight.w800,
                        height: 1.12,
                      ),
                    ),
                  ),
                  if (!narrow && photos.length >= 2)
                    SizedBox(
                      width: 140,
                      child: _TiltedPhotos(
                        back: photos[0],
                        front: photos[1],
                        offset: offset,
                      ),
                    ),
                ],
              ),
            ),
            if (cta)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.sm),
                child: AppButton(
                  label: ctaLabel!,
                  expand: true,
                  onPressed: onCta,
                ),
              ),
          ],
        ),
      ),
      collapsed: (context, offset, t) => Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.lg,
          0,
          AppSpacing.sm,
          0,
        ),
        child: Row(
          children: [
            InitialsAvatar(name: name, size: 40),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.text.titleMedium?.copyWith(
                  color: AppPalette.cream,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const _LightBell(),
          ],
        ),
      ),
      children: children,
    );
  }
}

class _TopRow extends StatelessWidget {
  const new({required this.name, required this.greeting});

  final String name;
  final String greeting;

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
                  color: AppPalette.cream.withValues(alpha: 0.72),
                ),
              ),
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.text.titleMedium?.copyWith(
                  color: AppPalette.cream,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
        const _LightBell(),
      ],
    );
  }
}

/// Cloche en clair sur fond noir, dans un disque translucide.
class _LightBell extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: context.theme.copyWith(
        iconButtonTheme: IconButtonThemeData(
          style: IconButton.styleFrom(
            foregroundColor: AppPalette.cream,
            backgroundColor: AppPalette.cream.withValues(alpha: 0.14),
          ),
        ),
      ),
      child: const NotificationBell(),
    );
  }
}

/// Deux photos arrondies, inclinées en sens contraire, qui montent plus
/// lentement que le défilement.
class _TiltedPhotos extends StatelessWidget {
  const new({required this.back, required this.front, required this.offset});

  final String back;
  final String front;
  final double offset;

  @override
  Widget build(BuildContext context) {
    final shift = -offset * 0.18;
    return ExcludeSemantics(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          PositionedDirectional(
            end: 0,
            top: shift,
            child: Transform.rotate(
              angle: 0.16 + offset * 0.0006,
              child: _Polaroid(image: back, width: 92, height: 126),
            ),
          ),
          PositionedDirectional(
            start: 4,
            top: 56 + shift * 1.6,
            child: Transform.rotate(
              angle: -0.12 - offset * 0.0004,
              child: _Polaroid(image: front, width: 100, height: 138),
            ),
          ),
        ],
      ),
    );
  }
}

class _Polaroid extends StatelessWidget {
  const new({required this.image, required this.width, required this.height});

  final String image;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppPalette.white,
        borderRadius: BorderRadius.circular(AppRadii.md),
        boxShadow: [
          BoxShadow(
            color: AppPalette.ink.withValues(alpha: 0.5),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xs),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadii.sm + 2),
          child: SizedBox(
            width: width,
            height: height,
            child: Image.asset(
              image,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) =>
                  const ColoredBox(color: AppPalette.charcoal),
            ),
          ),
        ),
      ),
    );
  }
}
