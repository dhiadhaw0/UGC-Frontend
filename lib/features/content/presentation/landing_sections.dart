import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/inline_async_view.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/components/photo_widgets.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_effects.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/content/application/content_providers.dart';
import 'package:yougc/features/content/presentation/help_page.dart';
import 'package:yougc/features/content/presentation/public_widgets.dart';
import 'package:yougc/features/content/presentation/role_images.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Les deux entrées de l'accueil : s'inscrire comme marque ou comme créateur
/// (le formulaire d'inscription présélectionne le profil).
class LandingChoiceButtons extends StatelessWidget {
  const new({this.dark = false, super.key});

  /// Sur un bandeau jaune, des boutons noirs.
  final bool dark;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: AppSpacing.md,
      runSpacing: AppSpacing.md,
      children: [
        AppButton(
          label: l10n.ldImBrand,
          icon: Icons.storefront_outlined,
          variant: dark ? AppButtonVariant.dark : AppButtonVariant.primary,
          onPressed: () => context.go(AppRoutes.registerAs(creator: false)),
        ),
        AppButton(
          label: l10n.ldImCreator,
          icon: Icons.photo_camera_outlined,
          variant: dark ? AppButtonVariant.dark : AppButtonVariant.secondary,
          onPressed: () => context.go(AppRoutes.registerAs(creator: true)),
        ),
      ],
    );
  }
}

/// Héros : photo plein cadre, promesse, connexion en haut, deux entrées.
class LandingHero extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Reveal(
          child: PhotoBanner(
            image: AppImages.crew,
            large: true,
            header: Row(
              children: [
                const BrandWordmark(),
                const Spacer(),
                TextButton(
                  style: TextButton.styleFrom(
                    foregroundColor: AppPalette.white,
                    backgroundColor: AppPalette.ink.withValues(alpha: 0.5),
                  ),
                  onPressed: () => context.go(AppRoutes.login),
                  child: Text(l10n.loginSubmit),
                ),
              ],
            ),
            title: l10n.ldHeroTitle,
            subtitle: l10n.ldHeroSubtitle,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        const Reveal(index: 1, child: LandingChoiceButtons()),
      ],
    );
  }
}

/// Parcours en trois étapes, chacune avec sa photo.
class LandingSteps extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final steps = [
      (AppImages.team, l10n.ldStep1Title, l10n.ldStep1Body),
      (AppImages.portrait, l10n.ldStep2Title, l10n.ldStep2Body),
      (AppImages.product, l10n.ldStep3Title, l10n.ldStep3Body),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: l10n.contentHowTitle),
        const SizedBox(height: AppSpacing.sm),
        LayoutBuilder(
          builder: (context, box) {
            final columns = box.maxWidth >= 840 ? 3 : 1;
            final width =
                (box.maxWidth - AppSpacing.md * (columns - 1)) / columns;
            return Wrap(
              spacing: AppSpacing.md,
              runSpacing: AppSpacing.md,
              children: [
                for (final (i, (image, title, body)) in steps.indexed)
                  SizedBox(
                    width: width,
                    child: Reveal(
                      index: i,
                      child: _StepCard(
                        number: i + 1,
                        image: image,
                        title: title,
                        body: body,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _StepCard extends StatelessWidget {
  const new({
    required this.number,
    required this.image,
    required this.title,
    required this.body,
  });

  final int number;
  final String image;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: ExcludeSemantics(
              child: Image.asset(
                image,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) =>
                    const ColoredBox(color: AppPalette.charcoal),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DecoratedBox(
                  decoration: const BoxDecoration(
                    color: AppPalette.sun,
                    shape: BoxShape.circle,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.sm,
                    ),
                    child: Text(
                      '$number',
                      style: context.text.titleMedium?.copyWith(
                        color: AppPalette.ink,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: context.text.titleMedium),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        body,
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
        ],
      ),
    ),
  );
}

/// Grille des métiers en photos (pages de métiers publiées par l'équipe).
class LandingRoles extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final key = (
      kind: ContentKind.ROLE_PAGE,
      language: contentLanguageOf(context),
      category: null,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: l10n.contentRolesTitle),
        const SizedBox(height: AppSpacing.sm),
        InlineAsyncView<List<ContentPageSummary>>(
          value: ref.watch(contentListProvider(key)),
          errorMessage: (e) => errorMessageOf(l10n, e),
          onRetry: () => ref.invalidate(contentListProvider(key)),
          isEmpty: (l) => l.isEmpty,
          emptyMessage: l10n.contentEmpty,
          data: (list) => LayoutBuilder(
            builder: (context, box) {
              final columns = box.maxWidth >= 840
                  ? 4
                  : box.maxWidth >= 560
                  ? 3
                  : 2;
              final width =
                  (box.maxWidth - AppSpacing.md * (columns - 1)) / columns;
              return Wrap(
                spacing: AppSpacing.md,
                runSpacing: AppSpacing.md,
                children: [
                  for (final (i, p) in list.indexed)
                    SizedBox(
                      width: width,
                      child: Reveal(
                        index: i,
                        child: PhotoCard(
                          image: roleImage(p.slug ?? ''),
                          title: p.title ?? '',
                          onTap: () => unawaited(
                            context.push(AppRoutes.rolePage(p.slug ?? '')),
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

/// FAQ courte : les premières questions, la réponse s'ouvre au toucher ; le
/// reste est dans l'aide.
class LandingFaq extends ConsumerWidget {
  const new({super.key});

  static const int _shown = 5;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final language = contentLanguageOf(context);
    final key = (kind: ContentKind.FAQ, language: language, category: null);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(
          title: l10n.contentFaqTitle,
          actionLabel: l10n.ldFaqAll,
          onAction: () => unawaited(context.push(AppRoutes.help)),
        ),
        const SizedBox(height: AppSpacing.sm),
        InlineAsyncView<List<ContentPageSummary>>(
          value: ref.watch(contentListProvider(key)),
          errorMessage: (e) => errorMessageOf(l10n, e),
          onRetry: () => ref.invalidate(contentListProvider(key)),
          isEmpty: (l) => l.isEmpty,
          emptyMessage: l10n.contentEmpty,
          data: (list) => Column(
            children: [
              for (final p in list.take(_shown))
                FaqTile(summary: p, language: language),
            ],
          ),
        ),
      ],
    );
  }
}

/// Dernier appel à l'action, en bandeau jaune.
class LandingFinalCta extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Reveal(
      child: HeroBanner(
        title: l10n.ldFinalTitle,
        subtitle: l10n.ldFinalBody,
        actions: const [LandingChoiceButtons(dark: true)],
      ),
    );
  }
}
