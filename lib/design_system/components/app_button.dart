import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';

/// Variantes visuelles d'un bouton.
enum AppButtonVariant {
  primary,
  secondary,
  destructive,
  text,

  /// Noir plein, texte jaune : pour un bandeau jaune où le bouton jaune
  /// disparaîtrait.
  dark,
}

/// Fond uni : annule le dégradé jaune que le thème donne aux boutons pleins.
Widget _plainBackground(
  BuildContext context,
  Set<WidgetState> states,
  Widget? child,
) => child!;

/// Bouton du design system.
///
/// - Pendant [isLoading], le bouton est désactivé : impossible de le toucher
///   deux fois (règle « pas de double clic » des actions irréversibles).
/// - La cible tactile fait au moins 48 px (voir le thème).
class AppButton extends StatelessWidget {
  const new({
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.isLoading = false,
    this.icon,
    this.expand = false,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final bool isLoading;
  final IconData? icon;

  /// Occupe toute la largeur disponible.
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final effectiveOnPressed = isLoading ? null : onPressed;
    final child = _content(context);

    final Widget button = switch (variant) {
      AppButtonVariant.primary => FilledButton(
        onPressed: effectiveOnPressed,
        child: child,
      ),
      AppButtonVariant.secondary => OutlinedButton(
        onPressed: effectiveOnPressed,
        child: child,
      ),
      AppButtonVariant.destructive => FilledButton(
        onPressed: effectiveOnPressed,
        style: FilledButton.styleFrom(
          backgroundColor: context.colors.error,
          foregroundColor: context.colors.onError,
        ).copyWith(backgroundBuilder: _plainBackground),
        child: child,
      ),
      AppButtonVariant.text => TextButton(
        onPressed: effectiveOnPressed,
        child: child,
      ),
      AppButtonVariant.dark => FilledButton(
        onPressed: effectiveOnPressed,
        style: FilledButton.styleFrom(
          backgroundColor: AppPalette.ink,
          foregroundColor: AppPalette.sun,
          disabledBackgroundColor: AppPalette.charcoal,
          disabledForegroundColor: AppPalette.stone,
        ).copyWith(backgroundBuilder: _plainBackground),
        child: child,
      ),
    };

    return expand ? SizedBox(width: double.infinity, child: button) : button;
  }

  Widget _content(BuildContext context) {
    if (isLoading) {
      final l10n = AppLocalizations.of(context);
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            label: l10n.commonLoading,
            child: SizedBox(
              width: AppSpacing.lg + AppSpacing.xs,
              height: AppSpacing.lg + AppSpacing.xs,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: switch (variant) {
                  AppButtonVariant.primary => context.colors.onPrimary,
                  AppButtonVariant.destructive => context.colors.onError,
                  AppButtonVariant.dark => AppPalette.sun,
                  AppButtonVariant.secondary ||
                  AppButtonVariant.text => context.colors.onSurface,
                },
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
        ],
      );
    }
    if (icon == null) {
      final arrow = switch (variant) {
        AppButtonVariant.primary => (AppPalette.ink, AppPalette.sun),
        AppButtonVariant.dark => (AppPalette.sun, AppPalette.ink),
        _ => null,
      };
      if (arrow == null) return Text(label);
      // Disque à flèche : l'appel à l'action « part en avant ».
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
          const SizedBox(width: AppSpacing.md),
          ExcludeSemantics(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: arrow.$1,
                shape: BoxShape.circle,
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.xs + 1),
                child: Icon(
                  Icons.arrow_forward_rounded,
                  size: AppSpacing.lg,
                  color: arrow.$2,
                ),
              ),
            ),
          ),
        ],
      );
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: AppSpacing.xl - AppSpacing.xs),
        const SizedBox(width: AppSpacing.sm),
        Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
      ],
    );
  }
}
