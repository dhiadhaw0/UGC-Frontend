import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';

/// Liste paginée côté serveur : les 4 états (chargement, vide, erreur avec
/// « Réessayer », données) et « Voir plus ».
///
/// [header] (filtres, recherche) reste au-dessus de la liste dans tous les
/// états : changer un filtre ne fait pas disparaître le champ de recherche.
class PagedListView<T> extends StatelessWidget {
  const new({
    required this.value,
    required this.itemBuilder,
    required this.onRetry,
    required this.onLoadMore,
    required this.emptyMessage,
    this.emptyTitle,
    this.emptyIcon = Icons.inbox_outlined,
    this.emptyActionLabel,
    this.onEmptyAction,
    this.header,
    super.key,
  });

  final AsyncValue<Paged<T>> value;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final VoidCallback onRetry;
  final VoidCallback onLoadMore;
  final String emptyMessage;
  final String? emptyTitle;
  final IconData emptyIcon;
  final String? emptyActionLabel;
  final VoidCallback? onEmptyAction;
  final Widget? header;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final list = AsyncValueView<Paged<T>>(
      value: value,
      onRetry: onRetry,
      errorMessage: (e) => errorMessageOf(l10n, e),
      isEmpty: (page) => page.items.isEmpty,
      empty: EmptyView(
        title: emptyTitle,
        message: emptyMessage,
        icon: emptyIcon,
        actionLabel: emptyActionLabel,
        onAction: onEmptyAction,
      ),
      data: (page) => ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppBreakpoints.contentMax,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (index, item) in page.items.indexed)
                    itemBuilder(context, item, index),
                  if (page.isLoadingMore)
                    const Padding(
                      padding: EdgeInsets.all(AppSpacing.lg),
                      child: Center(child: CircularProgressIndicator()),
                    )
                  else if (page.loadMoreFailure != null || page.hasMore)
                    Center(
                      child: AppButton(
                        label: page.loadMoreFailure != null
                            ? l10n.commonRetry
                            : l10n.brandHomeLoadMore,
                        variant: AppButtonVariant.text,
                        onPressed: onLoadMore,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
    final top = header;
    if (top == null) return list;
    return Column(
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppBreakpoints.contentMax,
            ),
            child: top,
          ),
        ),
        Expanded(child: list),
      ],
    );
  }
}
