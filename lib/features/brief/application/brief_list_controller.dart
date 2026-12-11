import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/features/brief/data/brief_repository.dart';
import 'package:yougc_api/yougc_api.dart';

/// Briefs de la marque, les plus récents d'abord (accueil marque). La page
/// suivante se charge à la demande.
class BriefListController extends AsyncNotifier<Paged<BriefView>> {
  @override
  Future<Paged<BriefView>> build() async {
    final chunk = await ref.read(briefRepositoryProvider).list();
    return Paged(
      items: chunk.items,
      page: chunk.page,
      totalPages: chunk.totalPages,
      totalElements: chunk.totalElements,
    );
  }

  Future<void> fetchMore() async {
    final current = state.value;
    if (current == null || !current.hasMore || current.isLoadingMore) return;
    state = AsyncData(
      current.copyWith(isLoadingMore: true, clearFailure: true),
    );
    try {
      final chunk = await ref
          .read(briefRepositoryProvider)
          .list(page: current.page + 1);
      if (!ref.mounted) return;
      final known = {for (final b in current.items) b.id};
      state = AsyncData(
        current.copyWith(
          items: [
            ...current.items,
            for (final b in chunk.items)
              if (!known.contains(b.id)) b,
          ],
          page: chunk.page,
          totalPages: chunk.totalPages,
          totalElements: chunk.totalElements,
          isLoadingMore: false,
          clearFailure: true,
        ),
      );
    } on ApiFailure catch (failure) {
      if (!ref.mounted) return;
      state = AsyncData(
        current.copyWith(isLoadingMore: false, loadMoreFailure: failure),
      );
    }
  }
}

final AsyncNotifierProvider<BriefListController, Paged<BriefView>>
briefListControllerProvider =
    AsyncNotifierProvider.autoDispose<BriefListController, Paged<BriefView>>(
      BriefListController.new,
    );
