import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/components/photo_widgets.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_effects.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';

/// Carte d'un créateur dans une grille de résultats : une photo plein cadre
/// (la couverture du créateur si le serveur en donne une, sinon celle du
/// métier), des pastilles de
/// verre (disponibilité, niveau) et, en bas sur dégradé, le nom, le métier, la
/// note et les tarifs.
///
/// Ne dépend d'aucun modèle de l'API : l'écran fournit des textes déjà
/// traduits. La carte est cliquable et lue d'un bloc par les lecteurs d'écran ;
/// l'éventuelle [footer] (action) reste un contrôle à part, sous la photo.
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
    this.imageAsset,
    this.imageUrl,
    this.aspectRatio = 0.8,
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

  /// Photo d'illustration (chemin d'asset) ; sans elle, initiales sur fond sombre.
  final String? imageAsset;

  /// Couverture du créateur (lien fourni par le serveur, image saine) : prime
  /// sur [imageAsset], qui reste le repli si elle ne se charge pas.
  final String? imageUrl;

  /// Largeur / hauteur de la photo.
  final double aspectRatio;

  /// Zone d'action sous la carte (ex. « Ajouter à l'équipe »).
  final Widget? footer;

  /// Description complète lue par les lecteurs d'écran.
  final String semanticLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadii.lg);
    return PressScale(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            button: true,
            label: semanticLabel,
            child: ExcludeSemantics(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: radius,
                  boxShadow: AppShadows.soft(context.theme.brightness),
                ),
                child: Material(
                  color: AppPalette.charcoal,
                  borderRadius: radius,
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: onTap,
                    child: AspectRatio(
                      aspectRatio: aspectRatio,
                      child: _Content(card: this),
                    ),
                  ),
                ),
              ),
            ),
          ),
          if (footer != null)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.xs),
              child: footer,
            ),
        ],
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const new({required this.card});

  final CreatorCard card;

  /// Photo du métier, ou initiales quand aucune image n'est disponible.
  Widget _fallback() => card.imageAsset != null
      ? Image.asset(
          card.imageAsset!,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => const SizedBox.shrink(),
        )
      : Center(child: InitialsAvatar(name: card.name, size: 72));

  @override
  Widget build(BuildContext context) {
    const onPhoto = AppPalette.white;
    final subtle = onPhoto.withValues(alpha: 0.85);
    return Stack(
      fit: StackFit.expand,
      children: [
        if (card.imageUrl != null && card.imageUrl!.isNotEmpty)
          Image.network(
            card.imageUrl!,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => _fallback(),
          )
        else
          _fallback(),
        const DecoratedBox(
          decoration: BoxDecoration(gradient: AppScrims.photoBottom),
        ),
        PositionedDirectional(
          top: AppSpacing.sm,
          start: AppSpacing.sm,
          end: AppSpacing.sm,
          child: Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              if (card.availabilityLabel != null)
                GlassChip(
                  icon: card.isAvailable
                      ? Icons.check_circle_outline_rounded
                      : Icons.remove_circle_outline_rounded,
                  label: card.availabilityLabel,
                ),
              if (card.tierLabel != null) GlassChip(label: card.tierLabel),
            ],
          ),
        ),
        PositionedDirectional(
          start: AppSpacing.md,
          end: AppSpacing.md,
          bottom: AppSpacing.md,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(
                      card.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.titleMedium?.copyWith(
                        color: onPhoto,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  const Icon(
                    Icons.verified_rounded,
                    size: AppSpacing.lg,
                    color: AppPalette.sun,
                  ),
                ],
              ),
              if (card.subtitle != null && card.subtitle!.isNotEmpty)
                Text(
                  card.subtitle!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.bodySmall?.copyWith(color: subtle),
                ),
              const SizedBox(height: AppSpacing.xs),
              Wrap(
                spacing: AppSpacing.sm,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (card.ratingLabel != null)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          size: AppSpacing.lg,
                          color: AppPalette.sun,
                        ),
                        const SizedBox(width: 2),
                        Flexible(
                          child: Text(
                            card.ratingLabel!,
                            style: context.text.labelMedium?.copyWith(
                              color: onPhoto,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  if (card.rateLabel != null)
                    Text(
                      card.rateLabel!,
                      style: context.text.labelMedium?.copyWith(
                        color: AppPalette.sun,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
