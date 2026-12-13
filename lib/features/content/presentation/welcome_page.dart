import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/inline_async_view.dart';
import 'package:yougc/design_system/components/photo_widgets.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/content/application/content_providers.dart';
import 'package:yougc/features/content/presentation/landing_sections.dart';
import 'package:yougc/features/content/presentation/landing_trust.dart';
import 'package:yougc/features/content/presentation/public_widgets.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Accueil public, avant connexion : promesse et deux entrées (marque /
/// créateur), chiffres de confiance et témoignages (seulement s'il y en a),
/// parcours en trois étapes, métiers en photos, FAQ courte, ressources. Ouvert
/// à tous ; sur le web c'est la première page d'un visiteur sans compte.
class WelcomePage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final articles = (
      kind: ContentKind.ARTICLE,
      language: contentLanguageOf(context),
      category: null,
    );
    return Scaffold(
      body: SafeArea(
        child: LandingColumn(
          children: [
            const LandingHero(),
            const LandingTrustStrip(),
            const SizedBox(height: AppSpacing.xl),
            const LandingSteps(),
            const SizedBox(height: AppSpacing.xl),
            const LandingRoles(),
            const LandingTestimonials(),
            const SizedBox(height: AppSpacing.xl),
            const LandingFaq(),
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
            const SizedBox(height: AppSpacing.xl),
            const LandingFinalCta(),
            const SizedBox(height: AppSpacing.lg),
            const LegalLinks(),
          ],
        ),
      ),
    );
  }
}
