import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/paged_list_view.dart';
import 'package:yougc/features/collections/application/collections_providers.dart';
import 'package:yougc/features/collections/presentation/collection_widgets.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Les créateurs d'une liste sauvegardée de la marque.
class CreatorListPage extends ConsumerWidget {
  const new({required this.listId, super.key});

  final String listId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final provider = listCreatorsProvider(listId);
    final lists = ref.watch(myCreatorListsProvider).value;
    final name = lists
        ?.where((l) => l.id == listId)
        .map((l) => l.name)
        .firstOrNull;

    return Scaffold(
      appBar: AppBar(title: Text(name ?? l10n.collectionsTabLists)),
      body: PagedListView<CreatorSummaryView>(
        value: ref.watch(provider),
        onRetry: () => ref.invalidate(provider),
        onLoadMore: () => unawaited(ref.read(provider.notifier).fetchMore()),
        emptyMessage: l10n.collectionsListEmptyMembers,
        emptyIcon: Icons.folder_open_outlined,
        itemBuilder: (context, creator, _) => creatorCollectionCard(
          context,
          creator,
          footer: Align(
            alignment: AlignmentDirectional.centerStart,
            child: AppButton(
              label: l10n.listRemoveCreator,
              icon: Icons.remove_circle_outline,
              variant: AppButtonVariant.text,
              onPressed: creator.id == null
                  ? null
                  : () => unawaited(
                      ref
                          .read(collectionsActionsProvider.notifier)
                          .removeFromList(listId, creator.id!),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
