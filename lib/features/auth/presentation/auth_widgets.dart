import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/hero_sheet.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_effects.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';

/// Les helpers de formulaire partagés restent importables d'ici.
export 'package:yougc/design_system/components/form_widgets.dart';

/// Largeur maximale d'un écran d'authentification.
const double _maxWidth = 480;

/// Hauteur de l'arrondi par lequel la feuille de formulaire remonte sur la
/// photo.
const double _lip = AppRadii.xl + AppSpacing.sm;

/// Mise en page commune : une photo plein cadre (titre et logo par-dessus) et,
/// par-dessus son bas, une feuille claire arrondie qui porte le formulaire.
/// Le tout défile (clavier) ; la hauteur de la photo suit le texte.
class AuthScaffold extends StatelessWidget {
  const new({
    required this.title,
    required this.children,
    this.subtitle,
    this.showBack = false,
    super.key,
  });

  final String title;
  final String? subtitle;
  final List<Widget> children;

  /// Affiche une flèche de retour (pages atteintes depuis la connexion).
  final bool showBack;

  @override
  Widget build(BuildContext context) {
    final sheet = context.theme.brightness == Brightness.dark
        ? AppPalette.night
        : AppPalette.cream;
    final wide = MediaQuery.sizeOf(context).width > _maxWidth + AppSpacing.xl;

    final body = CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: _AuthHeader(
            title: title,
            subtitle: subtitle,
            showBack: showBack,
            sheet: sheet,
          ),
        ),
        SliverFillRest(
          child: ColoredBox(
            color: sheet,
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                AppSpacing.xl,
                AppSpacing.sm,
                AppSpacing.xl,
                AppSpacing.xxl,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            ),
          ),
        ),
      ],
    );

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _maxWidth),
          child: wide
              ? Padding(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadii.xl),
                    child: body,
                  ),
                )
              : body,
        ),
      ),
    );
  }
}

class _AuthHeader extends StatelessWidget {
  const new({
    required this.title,
    required this.subtitle,
    required this.showBack,
    required this.sheet,
  });

  final String title;
  final String? subtitle;
  final bool showBack;
  final Color sheet;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: ExcludeSemantics(
            child: Image.asset(
              AppImages.crew,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) =>
                  const ColoredBox(color: AppPalette.charcoal),
            ),
          ),
        ),
        const Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x99000000),
                  Color(0x33000000),
                  Color(0xE6000000),
                ],
                stops: [0, 0.4, 1],
              ),
            ),
          ),
        ),
        SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.xl,
              AppSpacing.md,
              AppSpacing.xl,
              _lip + AppSpacing.lg,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 250),
              child: Reveal(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.sm,
                      children: [
                        if (showBack) const BackButton(),
                        const BrandWordmark(),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xxl),
                    Text(
                      title,
                      style: context.text.headlineMedium?.copyWith(
                        color: AppPalette.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        subtitle!,
                        style: context.text.bodyLarge?.copyWith(
                          color: AppPalette.white.withValues(alpha: 0.9),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
        // Le bord arrondi de la feuille, dessiné sur le bas de la photo.
        PositionedDirectional(
          start: 0,
          end: 0,
          bottom: 0,
          height: _lip,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: sheet,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(_lip),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
