import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/inline_async_view.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/auth/application/current_user.dart';
import 'package:yougc/features/content/application/content_providers.dart';
import 'package:yougc/features/content/presentation/content_body.dart';
import 'package:yougc/features/content/presentation/public_widgets.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Libellé d'une catégorie de FAQ (`PAYMENT`, `CREATORS`…) ; une catégorie
/// inconnue du client retombe sur « Général ».
String contentCategoryLabel(AppLocalizations l10n, String? category) =>
    switch (category?.toUpperCase()) {
      'PAYMENT' => l10n.contentCategoryPayment,
      'CREATORS' => l10n.contentCategoryCreators,
      'BRANDS' => l10n.contentCategoryBrands,
      'BOOKINGS' => l10n.contentCategoryBookings,
      'ACCOUNT' => l10n.contentCategoryAccount,
      _ => l10n.contentCategoryGeneral,
    };

/// Aide : questions fréquentes filtrables par catégorie, puis les textes
/// légaux. Les réponses sont ouvertes une à une.
class HelpPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<HelpPage> createState() => _HelpPageState();
}

class _HelpPageState extends ConsumerState<HelpPage> {
  String? _category;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final language = contentLanguageOf(context);
    // On charge tout et on filtre ici : une seule requête, des puces stables.
    final key = (kind: ContentKind.FAQ, language: language, category: null);
    final value = ref.watch(contentListProvider(key));
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.contentHelpTitle),
        leading: context.canPop()
            ? null
            : IconButton(
                icon: const Icon(Icons.home_outlined),
                tooltip: l10n.contentBack,
                onPressed: () => context.go(AppRoutes.splash),
              ),
      ),
      body: AsyncValueView<List<ContentPageSummary>>(
        value: value,
        onRetry: () => ref.invalidate(contentListProvider(key)),
        errorMessage: (e) => errorMessageOf(l10n, e),
        isEmpty: (list) => list.isEmpty,
        empty: EmptyView(
          message: l10n.contentEmpty,
          icon: Icons.help_outline_rounded,
        ),
        data: (list) {
          final categories = <String>{
            for (final p in list)
              if (p.category != null) p.category!,
          }.toList();
          final shown = list
              .where((p) => _category == null || p.category == _category)
              .toList();
          return PublicColumn(
            children: [
              Text(l10n.contentHelpSubtitle, style: context.text.bodyLarge),
              const SizedBox(height: AppSpacing.md),
              if (categories.length > 1)
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    ChoiceChip(
                      label: Text(l10n.contentCategoryAll),
                      selected: _category == null,
                      onSelected: (_) => setState(() => _category = null),
                    ),
                    for (final c in categories)
                      ChoiceChip(
                        label: Text(contentCategoryLabel(l10n, c)),
                        selected: _category == c,
                        onSelected: (_) => setState(() => _category = c),
                      ),
                  ],
                ),
              const SizedBox(height: AppSpacing.md),
              for (final p in shown) FaqTile(summary: p, language: language),
              const SizedBox(height: AppSpacing.lg),
              if (const [
                AppRole.brand,
                AppRole.creator,
              ].contains(ref.watch(currentRoleProvider)))
                AppButton(
                  label: l10n.supportContactTeam,
                  icon: Icons.support_agent_outlined,
                  expand: true,
                  onPressed: () => unawaited(context.push(AppRoutes.support)),
                ),
              const SizedBox(height: AppSpacing.md),
              const LegalLinks(),
            ],
          );
        },
      ),
    );
  }
}

/// Une question de la FAQ (aide et accueil public) : la réponse (le corps de la page) est lue à l'ouverture.
class FaqTile extends ConsumerStatefulWidget {
  const new({required this.summary, required this.language, super.key});

  final ContentPageSummary summary;
  final String language;

  @override
  ConsumerState<FaqTile> createState() => _FaqTileState();
}

class _FaqTileState extends ConsumerState<FaqTile> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final slug = widget.summary.slug ?? '';
    final key = (kind: ContentKind.FAQ, slug: slug, language: widget.language);
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.sm),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: ExpansionTile(
          title: Text(
            widget.summary.title ?? '',
            style: context.text.titleSmall,
          ),
          shape: const Border(),
          collapsedShape: const Border(),
          childrenPadding: const EdgeInsetsDirectional.fromSTEB(
            AppSpacing.lg,
            0,
            AppSpacing.lg,
            AppSpacing.lg,
          ),
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          onExpansionChanged: (open) => setState(() => _open = open),
          children: [
            if (_open)
              InlineAsyncView<ContentPageView>(
                value: ref.watch(contentPageProvider(key)),
                errorMessage: (e) => errorMessageOf(l10n, e),
                onRetry: () => ref.invalidate(contentPageProvider(key)),
                data: (page) => ContentBody(body: page.body ?? ''),
              ),
          ],
        ),
      ),
    );
  }
}
