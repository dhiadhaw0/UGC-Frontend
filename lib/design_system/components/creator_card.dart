import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';

/// Carte d'un créateur dans une liste de résultats.
///
/// Ne dépend d'aucun modèle de l'API : l'écran fournit des textes déjà
/// traduits. La carte est cliquable (cible ≥ 48 px) et lue d'un bloc par les
/// lecteurs d'écran ; l'éventuelle [footer] (action) reste un contrôle à part.
class CreatorCard extends StatelessWidget {
  const new({
    required this.name,
    required this.semanticLabel,
    required this.onTap,
    this.subtitle,
    this.tierLabel,
    this.ratingLabel,
    this.rateLabel,
    this.availabilityLabel,
    this.isAvailable = true,
    this.footer,
    super.key,
  });

  final String name;
  final String? subtitle;
  final String? tierLabel;
  final String? ratingLabel;
  final String? rateLabel;

  /// Texte « Disponible » / « Indisponible » (l'icône et le texte portent le
  /// sens, pas la couleur seule).
  final String? availabilityLabel;
  final bool isAvailable;

  /// Zone d'action sous la carte (ex. « Ajouter à l'équipe »).
  final Widget? footer;

  /// Description complète lue par les lecteurs d'écran.
  final String semanticLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressScale(
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              button: true,
              label: semanticLabel,
              child: ExcludeSemantics(
                child: InkWell(
                  onTap: onTap,
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: _Content(card: this),
                  ),
                ),
              ),
            ),
            if (footer != null)
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(
                  AppSpacing.lg,
                  0,
                  AppSpacing.lg,
                  AppSpacing.md,
                ),
                child: footer,
              ),
          ],
        ),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const new({required this.card});

  final CreatorCard card;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            InitialsAvatar(name: card.name),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                card.name,
                style: context.text.titleMedium,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (card.tierLabel != null)
              DecoratedBox(
                decoration: BoxDecoration(
                  color: context.colors.primaryContainer,
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.xs,
                  ),
                  child: Text(
                    card.tierLabel!,
                    style: context.text.labelMedium?.copyWith(
                      color: context.colors.onPrimaryContainer,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
          ],
        ),
        if (card.subtitle != null && card.subtitle!.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(
            card.subtitle!,
            style: context.text.bodyMedium?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.md),
        Wrap(
          spacing: AppSpacing.md,
          runSpacing: AppSpacing.sm,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            if (card.ratingLabel != null)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.star_rounded,
                    color: AppPalette.honey,
                    size: AppSpacing.xl - AppSpacing.xs,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Flexible(
                    child: Text(
                      card.ratingLabel!,
                      style: context.text.bodyMedium,
                    ),
                  ),
                ],
              ),
            if (card.rateLabel != null)
              Text(card.rateLabel!, style: context.text.bodyMedium),
            if (card.availabilityLabel != null)
              StatusBadge(
                label: card.availabilityLabel!,
                tone: card.isAvailable
                    ? StatusTone.positive
                    : StatusTone.neutral,
              ),
          ],
        ),
      ],
    );
  }
}
