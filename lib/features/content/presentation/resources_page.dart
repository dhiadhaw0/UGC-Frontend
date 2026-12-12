import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/content/application/content_providers.dart';
import 'package:yougc/features/content/presentation/public_widgets.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Ressources : guides pratiques (articles), du plus récent au plus ancien
/// selon l'ordre donné par l'administrateur.
class ResourcesPage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final key = (
      kind: ContentKind.ARTICLE,
      language: contentLanguageOf(context),
      category: null,
    );
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.contentResourcesTitle),
        leading: context.canPop()
            ? null
            : IconButton(
                icon: const Icon(Icons.home_outlined),
                tooltip: l10n.contentBack,
                onPressed: () => context.go(AppRoutes.splash),
              ),
      ),
      body: AsyncValueView<List<ContentPageSummary>>(
        value: ref.watch(contentListProvider(key)),
        onRetry: () => ref.invalidate(contentListProvider(key)),
        errorMessage: (e) => errorMessageOf(l10n, e),
        isEmpty: (list) => list.isEmpty,
        empty: EmptyView(
          message: l10n.contentEmpty,
          icon: Icons.menu_book_outlined,
        ),
        data: (list) => PublicColumn(
          children: [
            Text(l10n.contentResourcesSubtitle, style: context.text.bodyLarge),
            const SizedBox(height: AppSpacing.lg),
            for (final (i, p) in list.indexed)
              ContentCard(
                page: p,
                index: i,
                onTap: () =>
                    unawaited(context.push(AppRoutes.resource(p.slug ?? ''))),
              ),
          ],
        ),
      ),
    );
  }
}
