import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/confirm_dialog.dart';
import 'package:yougc/design_system/components/paged_list_view.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/admin/presentation/admin_dialogs.dart';
import 'package:yougc/features/collections/application/collections_providers.dart';
import 'package:yougc/features/collections/presentation/collection_widgets.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// « Mes créateurs » (marque) : recommandations, favoris, listes sauvegardées
/// et créateurs récemment vus.
class CreatorCollectionsPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<CreatorCollectionsPage> createState() =>
      _CreatorCollectionsPageState();
}

class _CreatorCollectionsPageState
    extends ConsumerState<CreatorCollectionsPage> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(collectionsActionsProvider.notifier).reset();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // Garde le contrôleur d'actions en vie tant que l'écran est ouvert.
    ref.watch(collectionsActionsProvider);
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.collectionsTitle),
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: [
              Tab(text: l10n.collectionsTabForYou),
              Tab(text: l10n.collectionsTabFavorites),
              Tab(text: l10n.collectionsTabLists),
              Tab(text: l10n.collectionsTabRecent),
            ],
          ),
        ),
        body: const TabBarView(
          children: [_ForYouTab(), _FavoritesTab(), _ListsTab(), _RecentTab()],
        ),
      ),
    );
  }
}

/// Liste de créateurs non paginée (recommandations, récents).
class _SimpleCreators extends StatelessWidget {
  const new({
    required this.value,
    required this.onRetry,
    required this.emptyMessage,
    this.header,
  });

  final AsyncValue<List<CreatorSummaryView>> value;
  final VoidCallback onRetry;
  final String emptyMessage;
  final String? header;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AsyncValueView<List<CreatorSummaryView>>(
      value: value,
      onRetry: onRetry,
      errorMessage: (e) => errorMessageOf(l10n, e),
      isEmpty: (items) => items.isEmpty,
      empty: EmptyView(
        message: emptyMessage,
        icon: Icons.person_search_outlined,
      ),
      data: (items) => ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          if (header != null)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: Text(header!, style: context.text.bodyMedium),
            ),
          for (final creator in items) creatorCollectionCard(context, creator),
        ],
      ),
    );
  }
}

class _ForYouTab extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return _SimpleCreators(
      value: ref.watch(recommendedCreatorsProvider),
      onRetry: () => ref.invalidate(recommendedCreatorsProvider),
      emptyMessage: l10n.collectionsForYouEmpty,
      header: l10n.collectionsForYouHint,
    );
  }
}

class _RecentTab extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return _SimpleCreators(
      value: ref.watch(recentlyViewedProvider),
      onRetry: () => ref.invalidate(recentlyViewedProvider),
      emptyMessage: l10n.collectionsRecentEmpty,
    );
  }
}

class _FavoritesTab extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return PagedListView<CreatorSummaryView>(
      value: ref.watch(favoriteCreatorsProvider),
      onRetry: () => ref.invalidate(favoriteCreatorsProvider),
      onLoadMore: () =>
          unawaited(ref.read(favoriteCreatorsProvider.notifier).fetchMore()),
      emptyMessage: l10n.collectionsFavoritesEmpty,
      emptyIcon: Icons.favorite_border,
      itemBuilder: (context, creator, _) => creatorCollectionCard(
        context,
        creator,
        footer: Align(
          alignment: AlignmentDirectional.centerStart,
          child: AppButton(
            label: l10n.favoriteRemove,
            icon: Icons.favorite,
            variant: AppButtonVariant.text,
            onPressed: creator.id == null
                ? null
                : () => unawaited(
                    ref
                        .read(collectionsActionsProvider.notifier)
                        .setFavorite(creator.id!, favorite: false),
                  ),
          ),
        ),
      ),
    );
  }
}

class _ListsTab extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final actions = ref.read(collectionsActionsProvider.notifier);

    Future<void> create() async {
      final name = await showReasonDialog(
        context,
        title: l10n.collectionsNewList,
        label: l10n.collectionsListName,
        confirmLabel: l10n.collectionsCreate,
        requiredMessage: l10n.errorListNameRequired,
      );
      if (name == null) return;
      final ok = await actions.createList(name);
      if (!ok && context.mounted) _showFailure(context, ref, l10n);
    }

    Future<void> rename(CreatorListView list) async {
      final id = list.id;
      if (id == null) return;
      final name = await showReasonDialog(
        context,
        title: l10n.collectionsRename,
        label: l10n.collectionsListName,
        initialValue: list.name,
        confirmLabel: l10n.commonSave,
        requiredMessage: l10n.errorListNameRequired,
      );
      if (name == null) return;
      final ok = await actions.renameList(id, name);
      if (!ok && context.mounted) _showFailure(context, ref, l10n);
    }

    Future<void> remove(CreatorListView list) async {
      final id = list.id;
      if (id == null) return;
      final ok = await showConfirmDialog(
        context,
        title: l10n.collectionsDeleteListTitle,
        body: l10n.collectionsDeleteListBody,
        confirmLabel: l10n.commonDelete,
        destructive: true,
      );
      if (ok) await actions.deleteList(id);
    }

    return AsyncValueView<List<CreatorListView>>(
      value: ref.watch(myCreatorListsProvider),
      onRetry: () => ref.invalidate(myCreatorListsProvider),
      errorMessage: (e) => errorMessageOf(l10n, e),
      isEmpty: (lists) => lists.isEmpty,
      empty: EmptyView(
        message: l10n.collectionsListsEmpty,
        icon: Icons.folder_open_outlined,
        actionLabel: l10n.collectionsNewList,
        onAction: () => unawaited(create()),
      ),
      data: (lists) => ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          for (final list in lists)
            Card(
              child: ListTile(
                leading: const Icon(Icons.folder_outlined),
                title: Text(list.name ?? ''),
                subtitle: Text(
                  l10n.collectionsListCount(list.memberCount ?? 0),
                ),
                onTap: list.id == null
                    ? null
                    : () => unawaited(
                        context.push(AppRoutes.brandCreatorList(list.id!)),
                      ),
                trailing: PopupMenuButton<String>(
                  tooltip: list.name,
                  onSelected: (action) => unawaited(
                    action == 'rename' ? rename(list) : remove(list),
                  ),
                  itemBuilder: (_) => [
                    PopupMenuItem(
                      value: 'rename',
                      child: Text(l10n.collectionsRename),
                    ),
                    PopupMenuItem(
                      value: 'delete',
                      child: Text(l10n.commonDelete),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: AppSpacing.sm),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: AppButton(
              label: l10n.collectionsNewList,
              icon: Icons.add,
              variant: AppButtonVariant.text,
              onPressed: () => unawaited(create()),
            ),
          ),
        ],
      ),
    );
  }
}

void _showFailure(BuildContext context, WidgetRef ref, AppLocalizations l10n) {
  final failure = ref.read(collectionsActionsProvider).failure;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        failure == null ? l10n.errorUnexpected : failureMessage(l10n, failure),
      ),
    ),
  );
}
