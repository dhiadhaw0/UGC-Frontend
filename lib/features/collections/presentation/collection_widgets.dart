import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/admin/presentation/admin_dialogs.dart';
import 'package:yougc/features/collections/application/collections_providers.dart';
import 'package:yougc/features/matching/presentation/creator_search_page.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Carte d'un créateur dans une liste de la marque (même carte que la
/// recherche) ; [footer] porte l'action propre à l'écran (ex. « Retirer »).
Widget creatorCollectionCard(
  BuildContext context,
  CreatorSummaryView creator, {
  Widget? footer,
}) => Padding(
  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
  child: CreatorResultCard(
    creator: creator,
    locale: Localizations.localeOf(context).languageCode,
    onOpen: (c) {
      final id = c.id;
      if (id != null) unawaited(context.push(AppRoutes.creatorPublic(id)));
    },
    actionBuilder: footer == null ? null : (_, _) => footer,
  ),
);

/// Message d'échec de la dernière action, ou `null`.
String? _failureOf(WidgetRef ref, AppLocalizations l10n) {
  final failure = ref.read(collectionsActionsProvider).failure;
  return failure == null ? null : failureMessage(l10n, failure);
}

void _snack(BuildContext context, String message) =>
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));

/// Cœur « favori » d'un créateur. L'état vient du serveur
/// (`favoriteIdsProvider`) : on ne le devine pas.
class FavoriteToggleButton extends ConsumerWidget {
  const new({required this.creatorId, super.key});

  final String creatorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final ids = ref.watch(favoriteIdsProvider);
    final busy = ref.watch(collectionsActionsProvider).isSubmitting;
    final isFavorite = ids.value?.contains(creatorId) ?? false;

    Future<void> toggle() async {
      final ok = await ref
          .read(collectionsActionsProvider.notifier)
          .setFavorite(creatorId, favorite: !isFavorite);
      if (!context.mounted) return;
      _snack(
        context,
        ok
            ? (isFavorite ? l10n.favoriteRemoved : l10n.favoriteAdded)
            : _failureOf(ref, l10n) ?? l10n.errorUnexpected,
      );
    }

    return IconButton(
      tooltip: isFavorite ? l10n.favoriteRemove : l10n.favoriteAdd,
      isSelected: isFavorite,
      icon: const Icon(Icons.favorite_border),
      selectedIcon: const Icon(Icons.favorite),
      onPressed: ids.hasValue && !busy ? () => unawaited(toggle()) : null,
    );
  }
}

/// Feuille « Ajouter à une liste » : choisir une liste existante ou en créer
/// une.
Future<void> showAddToListSheet(BuildContext context, String creatorId) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      useSafeArea: true,
      builder: (_) => _AddToListSheet(creatorId: creatorId),
    );

class _AddToListSheet extends ConsumerWidget {
  const new({required this.creatorId});

  final String creatorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final lists = ref.watch(myCreatorListsProvider);
    final actions = ref.read(collectionsActionsProvider.notifier);

    Future<void> addTo(CreatorListView list) async {
      final id = list.id;
      if (id == null) return;
      final ok = await actions.addToList(id, creatorId);
      if (!context.mounted) return;
      Navigator.of(context).pop();
      _snack(
        context,
        ok
            ? l10n.listAdded(list.name ?? '')
            : _failureOf(ref, l10n) ?? l10n.errorUnexpected,
      );
    }

    Future<void> createAndAdd() async {
      final name = await showReasonDialog(
        context,
        title: l10n.collectionsNewList,
        label: l10n.collectionsListName,
        confirmLabel: l10n.collectionsCreate,
        requiredMessage: l10n.errorListNameRequired,
      );
      if (name == null) return;
      final ok = await actions.createList(name);
      if (!context.mounted) return;
      if (!ok) {
        _snack(context, _failureOf(ref, l10n) ?? l10n.errorUnexpected);
      }
    }

    return SingleChildScrollView(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.lg,
        0,
        AppSpacing.lg,
        AppSpacing.xl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(
              l10n.listAddToTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          lists.when(
            loading: () => const LinearProgressIndicator(),
            error: (e, _) => Text(errorMessageOf(l10n, e)),
            data: (items) => items.isEmpty
                ? Text(l10n.listPickEmpty)
                : Column(
                    children: [
                      for (final list in items)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.folder_outlined),
                          title: Text(list.name ?? ''),
                          subtitle: Text(
                            l10n.collectionsListCount(list.memberCount ?? 0),
                          ),
                          onTap: () => unawaited(addTo(list)),
                        ),
                    ],
                  ),
          ),
          const SizedBox(height: AppSpacing.sm),
          TextButton.icon(
            onPressed: () => unawaited(createAndAdd()),
            icon: const Icon(Icons.add),
            label: Text(l10n.collectionsNewList),
          ),
        ],
      ),
    );
  }
}
