import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';

/// Pastille de statut (booking, paiement, livraison…).
///
/// Alimentée par les extensions d'enum (section 7 du spec) : libellé traduit,
/// ton sémantique et icône. L'icône et le texte portent le sens : la couleur
/// seule ne suffit jamais.
class StatusBadge extends StatelessWidget {
  const new({required this.label, required this.tone, this.icon, super.key});

  final String label;
  final StatusTone tone;
  final IconData? icon;

  static IconData defaultIcon(StatusTone tone) => switch (tone) {
    StatusTone.neutral => Icons.circle_outlined,
    StatusTone.positive => Icons.check_circle_outline,
    StatusTone.accent => Icons.play_circle_outline,
    StatusTone.attention => Icons.access_time,
    StatusTone.critical => Icons.error_outline,
    StatusTone.info => Icons.info_outline,
  };

  @override
  Widget build(BuildContext context) {
    final foreground = context.semantic.foreground(tone, context.colors);
    final background = context.semantic.background(tone, context.colors);
    final l10n = AppLocalizations.of(context);

    return Semantics(
      label: l10n.statusIconLabel(label),
      container: true,
      child: ExcludeSemantics(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(AppRadii.pill),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.xs + 2,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon ?? defaultIcon(tone),
                  size: AppSpacing.lg,
                  color: foreground,
                ),
                const SizedBox(width: AppSpacing.xs + 2),
                Flexible(
                  child: Text(
                    label,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.labelLarge?.copyWith(color: foreground),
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
