import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_effects.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/notifications/presentation/notification_bell.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';

/// Accueil commun aux deux rôles : salutation et cloche, une carte d'action
/// sombre (titre, photo en fondu, un seul bouton jaune), puis les sections
/// [children] sur le fond mural.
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

  /// Chemins d'assets (voir `AppImages`) ; la dernière illustre la carte.
  final List<String> photos;
  final String? ctaLabel;
  final VoidCallback? onCta;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SingleChildScrollView(
      child: Align(
        alignment: AlignmentDirectional.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppBreakpoints.contentMax,
          ),
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.lg,
              AppSpacing.xxl * 3,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _TopRow(name: name, greeting: l10n.homeGreeting),
                const SizedBox(height: AppSpacing.lg),
                _ActionCard(
                  headline: headline,
                  photo: photos.isEmpty ? null : photos.last,
                  ctaLabel: ctaLabel,
                  onCta: onCta,
                ),
                ...children,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TopRow extends StatelessWidget {
  const new({required this.name, required this.greeting});

  final String name;
  final String greeting;

  @override
  Widget build(BuildContext context) {
    final dark = context.theme.brightness == Brightness.dark;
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
                style: context.text.bodyMedium?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.text.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
        Theme(
          data: context.theme.copyWith(
            iconButtonTheme: IconButtonThemeData(
              style: IconButton.styleFrom(
                foregroundColor: context.colors.onSurface,
                backgroundColor: dark ? AppPalette.night2 : AppPalette.white,
              ),
            ),
          ),
          child: const NotificationBell(),
        ),
      ],
    );
  }
}

/// La grande carte d'action : noire, titre à gauche, photo qui se fond dans le
/// noir à droite (cachée quand le texte est très grand ou l'écran étroit).
class _ActionCard extends StatelessWidget {
  const new({
    required this.headline,
    required this.photo,
    required this.ctaLabel,
    required this.onCta,
  });

  final String headline;
  final String? photo;
  final String? ctaLabel;
  final VoidCallback? onCta;

  @override
  Widget build(BuildContext context) {
    final dark = context.theme.brightness == Brightness.dark;
    final scale = MediaQuery.textScalerOf(context).scale(1);
    final narrow = scale > 1.2 || MediaQuery.sizeOf(context).width < 360;
    final showPhoto = photo != null && !narrow;
    final direction = Directionality.of(context);
    final cta = ctaLabel != null && onCta != null;
    final radius = BorderRadius.circular(AppRadii.xl);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: dark ? AppPalette.night3 : AppPalette.ink,
        borderRadius: radius,
        boxShadow: AppShadows.soft(context.theme.brightness),
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Stack(
          children: [
            if (showPhoto)
              PositionedDirectional(
                top: 0,
                bottom: 0,
                end: 0,
                width: 150,
                child: ExcludeSemantics(
                  child: ShaderMask(
                    blendMode: BlendMode.dstIn,
                    shaderCallback: (rect) => const LinearGradient(
                      begin: AlignmentDirectional.centerEnd,
                      end: AlignmentDirectional.centerStart,
                      colors: [AppPalette.white, Color(0x00FFFFFF)],
                    ).createShader(rect, textDirection: direction),
                    child: Image.asset(
                      photo!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => const SizedBox.shrink(),
                    ),
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsetsDirectional.only(
                      end: showPhoto ? 110 : 0,
                    ),
                    child: Text(
                      headline,
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.titleLarge?.copyWith(
                        color: AppPalette.white,
                        fontWeight: FontWeight.w800,
                        height: 1.15,
                      ),
                    ),
                  ),
                  if (cta) ...[
                    const SizedBox(height: AppSpacing.lg),
                    AppButton(label: ctaLabel!, onPressed: onCta),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
