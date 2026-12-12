import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/auth/application/current_user.dart';
import 'package:yougc/features/content/application/content_providers.dart';
import 'package:yougc/features/content/presentation/content_body.dart';
import 'package:yougc/features/content/presentation/public_widgets.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Une page de contenu public : texte légal, ressource ou page de métier.
/// Une traduction manquante affiche la version française avec un avis.
class ContentDetailPage extends ConsumerWidget {
  const new({required this.kind, required this.slug, super.key});

  final ContentKind kind;
  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final language = contentLanguageOf(context);
    final key = (kind: kind, slug: slug, language: language);
    final value = ref.watch(contentPageProvider(key));
    return Scaffold(
      appBar: AppBar(
        title: Text(value.value?.title ?? l10n.contentHelpTitle),
        leading: context.canPop()
            ? null
            : IconButton(
                icon: const Icon(Icons.home_outlined),
                tooltip: l10n.contentBack,
                onPressed: () => context.go(AppRoutes.splash),
              ),
      ),
      body: AsyncValueView<ContentPageView>(
        value: value,
        onRetry: () => ref.invalidate(contentPageProvider(key)),
        errorMessage: (e) => errorMessageOf(l10n, e),
        data: (page) => PublicColumn(
          children: [
            Text(page.title ?? '', style: context.text.headlineSmall),
            if ((page.summary ?? '').isNotEmpty) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(
                page.summary!,
                style: context.text.bodyLarge?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ],
            if (page.kind == ContentKind.ARTICLE && page.publishedAt != null)
              Padding(
                padding: const EdgeInsetsDirectional.only(top: AppSpacing.sm),
                child: Text(
                  l10n.contentPublishedOn(
                    DateFormat.yMMMd(language).format(page.publishedAt!),
                  ),
                  style: context.text.labelMedium,
                ),
              ),
            if (page.language != null && page.language != language)
              Padding(
                padding: const EdgeInsetsDirectional.only(top: AppSpacing.md),
                child: Semantics(
                  liveRegion: true,
                  child: Text(
                    l10n.contentFallbackNotice,
                    style: context.text.bodySmall?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ContentBody(body: page.body ?? ''),
            if (page.kind == ContentKind.ROLE_PAGE)
              _RoleActions(slug: page.slug ?? slug),
          ],
        ),
      ),
    );
  }
}

/// Actions d'une page de métier : la marque cherche, le visiteur s'inscrit.
class _RoleActions extends ConsumerWidget {
  const new({required this.slug});

  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final role = ref.watch(currentRoleProvider);
    final Widget? button = switch (role) {
      null => AppButton(
        label: l10n.loginCreateAccount,
        onPressed: () => context.go(AppRoutes.register),
        expand: true,
      ),
      AppRole.brand => AppButton(
        label: l10n.contentFindCreators,
        onPressed: () => context.go(AppRoutes.brandCreators),
        expand: true,
      ),
      _ => null,
    };
    if (button == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: AppSpacing.xl),
      child: button,
    );
  }
}
