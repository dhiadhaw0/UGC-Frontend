import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_effects.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';

/// Page de formulaire : sections en cartes qui défilent, et une barre d'action
/// **fixe** en bas (le bouton principal reste toujours visible, au-dessus de la
/// barre de navigation flottante).
///
/// À placer comme corps d'un `Scaffold` : elle occupe toute la hauteur.
class FormLayout extends StatelessWidget {
  const new({required this.children, this.footer, this.header, super.key});

  /// Contenu défilant (typiquement des [FormSection]).
  final List<Widget> children;

  /// Contenu de la barre fixe : bannière d'erreur puis bouton(s).
  final Widget? footer;

  /// Bloc au-dessus des sections (consigne, résumé…), défile avec elles.
  final Widget? header;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppBreakpoints.contentMax,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ?header,
                    for (final (index, child) in children.indexed)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                        child: Reveal(index: index, child: child),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
        if (footer != null) FormFooterBar(child: footer!),
      ],
    );
  }
}

/// Barre d'action fixe en bas d'un formulaire.
class FormFooterBar extends StatelessWidget {
  const new({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final brightness = context.theme.brightness;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.surfaceContainerLowest,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadii.xl),
        ),
        boxShadow: [
          BoxShadow(
            color: AppPalette.ink.withValues(
              alpha: brightness == Brightness.dark ? 0.5 : 0.10,
            ),
            blurRadius: AppSpacing.xl,
            offset: const Offset(0, -AppSpacing.sm),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppBreakpoints.contentMax,
            ),
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.lg,
                AppSpacing.md,
              ),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

/// Section d'un formulaire : carte blanche avec pastille d'icône et titre.
class FormSection extends StatelessWidget {
  const new({
    required this.title,
    required this.icon,
    required this.children,
    this.subtitle,
    super.key,
  });

  final String title;
  final IconData icon;
  final String? subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final brightness = context.theme.brightness;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadii.lg),
      side: brightness == Brightness.dark
          ? BorderSide(color: context.colors.outlineVariant)
          : BorderSide.none,
    );
    // Un `Material` (et non un simple DecoratedBox) : les ListTile / Switch
    // des champs ont besoin d'un fond de matériau pour leurs effets.
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadii.lg),
        boxShadow: AppShadows.soft(brightness),
      ),
      child: Material(
        color: context.colors.surfaceContainerLowest,
        shape: shape,
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: AppGradients.sun,
                      borderRadius: BorderRadius.circular(AppRadii.md),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.sm),
                      child: ExcludeSemantics(
                        child: Icon(
                          icon,
                          size: AppSpacing.xl,
                          color: AppPalette.ink,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Semantics(
                          header: true,
                          child: Text(
                            title,
                            style: context.text.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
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
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              for (final (index, child) in children.indexed) ...[
                if (index > 0) const SizedBox(height: AppSpacing.md),
                child,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
