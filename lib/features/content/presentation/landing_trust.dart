import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/components/photo_widgets.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/content/application/content_providers.dart';
import 'package:yougc/features/content/presentation/public_widgets.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Largeur d'une carte quand [count] cartes se partagent [maxWidth] : une
/// colonne sous [minWide], sinon [count] colonnes au plus.
double _cardWidth(double maxWidth, int count, {required double minWide}) {
  final columns = maxWidth >= minWide ? count : 1;
  return (maxWidth - AppSpacing.md * (columns - 1)) / columns;
}

/// Chiffres de confiance de l'accueil. **Silencieux** pendant le chargement,
/// en erreur ou quand le serveur n'a rien à montrer : un visiteur ne voit
/// jamais un chiffre vide ni un message d'erreur technique. Tout vient du
/// serveur (créateurs vérifiés, projets livrés, fonds passés par le séquestre,
/// un montant par devise) ; l'écran n'additionne ni n'arrondit rien.
class LandingTrustStrip extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(publicStatsProvider).value;
    if (stats == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final valueStyle = context.text.headlineMedium?.copyWith(
      fontWeight: FontWeight.w800,
    );
    final tiles = <_TrustTile>[
      if ((stats.verifiedCreators ?? 0) > 0)
        _TrustTile(
          value: CountUpText(value: stats.verifiedCreators!, style: valueStyle),
          label: l10n.ldTrustCreators(stats.verifiedCreators!),
          icon: Icons.verified_outlined,
        ),
      if ((stats.deliveredProjects ?? 0) > 0)
        _TrustTile(
          value: CountUpText(
            value: stats.deliveredProjects!,
            style: valueStyle,
          ),
          label: l10n.ldTrustProjects(stats.deliveredProjects!),
          icon: Icons.task_alt_rounded,
        ),
      for (final m in stats.securedFunds ?? const <PublicStatsMoney>[])
        if ((m.amount ?? 0) > 0)
          _TrustTile(
            value: Text(
              formatMoney(m.amount!, currency: m.currency, locale: locale),
              style: valueStyle,
            ),
            label: l10n.ldTrustFunds,
            icon: Icons.lock_outline_rounded,
          ),
    ];
    if (tiles.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(title: l10n.ldTrustTitle),
          const SizedBox(height: AppSpacing.sm),
          LayoutBuilder(
            builder: (context, box) {
              final width = _cardWidth(
                box.maxWidth,
                tiles.length == 4 ? 2 : tiles.length.clamp(1, 3),
                minWide: 560,
              );
              return Wrap(
                spacing: AppSpacing.md,
                runSpacing: AppSpacing.md,
                children: [
                  for (final (i, t) in tiles.indexed)
                    SizedBox(
                      width: width,
                      child: Reveal(index: i, child: t),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _TrustTile extends StatelessWidget {
  const new({required this.value, required this.label, required this.icon});

  final Widget value;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Row(
          children: [
            DecoratedBox(
              decoration: const BoxDecoration(
                color: AppPalette.sun,
                shape: BoxShape.circle,
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.sm),
                child: Icon(icon, color: AppPalette.ink),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: value,
                  ),
                  Text(
                    label,
                    style: context.text.bodyMedium?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// Témoignages publiés (saisis et validés par l'équipe, avec l'accord de la
/// personne). **Silencieux** tant qu'il n'y en a aucun : l'accueil n'affiche
/// jamais de faux témoignage ni de zone vide.
class LandingTestimonials extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref
        .watch(testimonialsProvider(contentLanguageOf(context)))
        .value;
    if (list == null || list.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(title: l10n.ldTestimonialsTitle),
          const SizedBox(height: AppSpacing.sm),
          LayoutBuilder(
            builder: (context, box) {
              final width = _cardWidth(box.maxWidth, 2, minWide: 720);
              return Wrap(
                spacing: AppSpacing.md,
                runSpacing: AppSpacing.md,
                children: [
                  for (final (i, t) in list.indexed)
                    SizedBox(
                      width: width,
                      child: Reveal(
                        index: i,
                        child: _TestimonialCard(testimonial: t),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _TestimonialCard extends StatelessWidget {
  const new({required this.testimonial});

  final TestimonialView testimonial;

  static const double _photo = 72;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final name = testimonial.authorName ?? '';
    final label = testimonial.authorLabel;
    final kind = switch (testimonial.kind) {
      TestimonialKind.BRAND => l10n.ldKindBrand,
      TestimonialKind.CREATOR => l10n.ldKindCreator,
      _ => null,
    };
    final details = [?label, ?kind].join(' · ');
    final url = testimonial.photoUrl;
    return MergeSemantics(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadii.md),
                child: SizedBox.square(
                  dimension: _photo,
                  child: url == null || url.isEmpty
                      ? ColoredBox(
                          color: context.colors.surfaceContainerHigh,
                          child: Center(child: InitialsAvatar(name: name)),
                        )
                      : Image.network(
                          url,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => ColoredBox(
                            color: context.colors.surfaceContainerHigh,
                            child: Center(child: InitialsAvatar(name: name)),
                          ),
                        ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '“${testimonial.quote ?? ''}”',
                      style: context.text.bodyLarge,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(name, style: context.text.titleSmall),
                    if (details.isNotEmpty)
                      Text(
                        details,
                        style: context.text.bodySmall?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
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
