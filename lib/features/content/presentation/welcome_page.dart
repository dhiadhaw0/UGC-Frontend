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
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/content/application/content_providers.dart';
import 'package:yougc/features/content/presentation/public_widgets.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Accueil public : ce que fait la plateforme, comment, pour qui, avec les
/// métiers, les ressources et l'aide (lus sur le serveur). Ouvert à tous ;
/// sur le web c'est la première page d'un visiteur sans compte.
class WelcomePage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final language = contentLanguageOf(context);
    final roles = (
      kind: ContentKind.ROLE_PAGE,
      language: language,
      category: null,
    );
    final articles = (
      kind: ContentKind.ARTICLE,
      language: language,
      category: null,
    );
    final steps = [
      (Icons.edit_note_rounded, l10n.contentStep1Title, l10n.contentStep1Body),
      (Icons.groups_2_outlined, l10n.contentStep2Title, l10n.contentStep2Body),
      (
        Icons.lock_outline_rounded,
        l10n.contentStep3Title,
        l10n.contentStep3Body,
      ),
      (Icons.verified_outlined, l10n.contentStep4Title, l10n.contentStep4Body),
    ];
    return Scaffold(
      body: SafeArea(
        child: PublicColumn(
          children: [
            Reveal(
              child: HeroBanner(
                header: const Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: BrandWordmark(),
                ),
                title: l10n.contentWelcomeTitle,
                subtitle: l10n.contentWelcomeSubtitle,
                actions: [
                  AppButton(
                    label: l10n.loginCreateAccount,
                    variant: AppButtonVariant.dark,
                    onPressed: () => context.go(AppRoutes.register),
                  ),
                  AppButton(
                    label: l10n.loginSubmit,
                    variant: AppButtonVariant.dark,
                    onPressed: () => context.go(AppRoutes.login),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            SectionHeader(title: l10n.contentHowTitle),
            const SizedBox(height: AppSpacing.sm),
            for (final (i, (icon, title, body)) in steps.indexed)
              Reveal(
                index: i,
                child: _StepCard(
                  number: i + 1,
                  icon: icon,
                  title: title,
                  body: body,
                ),
              ),
            const SizedBox(height: AppSpacing.xl),
            _AudienceCard(
              icon: Icons.storefront_outlined,
              title: l10n.contentForBrands,
              body: l10n.contentForBrandsBody,
            ),
            _AudienceCard(
              icon: Icons.photo_camera_outlined,
              title: l10n.contentForCreators,
              body: l10n.contentForCreatorsBody,
            ),
            const SizedBox(height: AppSpacing.xl),
            SectionHeader(title: l10n.contentRolesTitle),
            const SizedBox(height: AppSpacing.sm),
            InlineAsyncView<List<ContentPageSummary>>(
              value: ref.watch(contentListProvider(roles)),
              errorMessage: (e) => errorMessageOf(l10n, e),
              onRetry: () => ref.invalidate(contentListProvider(roles)),
              isEmpty: (l) => l.isEmpty,
              emptyMessage: l10n.contentEmpty,
              data: (list) => Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  for (final p in list)
                    ActionChip(
                      label: Text(p.title ?? ''),
                      onPressed: () => unawaited(
                        context.push(AppRoutes.rolePage(p.slug ?? '')),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            SectionHeader(
              title: l10n.contentResourcesTitle,
              actionLabel: l10n.commonSeeAll,
              onAction: () => unawaited(context.push(AppRoutes.resources)),
            ),
            const SizedBox(height: AppSpacing.sm),
            InlineAsyncView<List<ContentPageSummary>>(
              value: ref.watch(contentListProvider(articles)),
              errorMessage: (e) => errorMessageOf(l10n, e),
              onRetry: () => ref.invalidate(contentListProvider(articles)),
              isEmpty: (l) => l.isEmpty,
              emptyMessage: l10n.contentEmpty,
              data: (list) => Column(
                children: [
                  for (final (i, p) in list.take(3).indexed)
                    ContentCard(
                      page: p,
                      index: i,
                      onTap: () => unawaited(
                        context.push(AppRoutes.resource(p.slug ?? '')),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              label: l10n.contentFaqTitle,
              icon: Icons.help_outline_rounded,
              variant: AppButtonVariant.secondary,
              expand: true,
              onPressed: () => unawaited(context.push(AppRoutes.help)),
            ),
            const SizedBox(height: AppSpacing.lg),
            const LegalLinks(),
          ],
        ),
      ),
    );
  }
}

class _StepCard extends StatelessWidget {
  const new({
    required this.number,
    required this.icon,
    required this.title,
    required this.body,
  });

  final int number;
  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.sm),
    child: Card(
      child: Padding(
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
                padding: const EdgeInsets.all(AppSpacing.sm),
                child: Icon(icon, color: AppPalette.ink),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('$number. $title', style: context.text.titleMedium),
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
    ),
  );
}

class _AudienceCard extends StatelessWidget {
  const new({required this.icon, required this.title, required this.body});

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.sm),
    child: Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(title, style: context.text.titleMedium),
        subtitle: Text(body),
        contentPadding: const EdgeInsets.all(AppSpacing.md),
      ),
    ),
  );
}
