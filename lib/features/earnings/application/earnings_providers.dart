import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/core/pagination/paged_notifier.dart';
import 'package:yougc/features/earnings/data/earnings_repository.dart';
import 'package:yougc_api/yougc_api.dart';

/// Totaux par devise. `autoDispose` : disparaît à la déconnexion.
final FutureProvider<List<EarningsTotal>> earningsTotalsProvider =
    FutureProvider.autoDispose<List<EarningsTotal>>(
      (ref) => ref.watch(earningsRepositoryProvider).totals(),
    );

/// Parts du créateur, paginées.
class EarningItemsController extends PagedNotifier<EarningItem> {
  @override
  Future<PageChunk<EarningItem>> load(int page) =>
      ref.read(earningsRepositoryProvider).items(page: page);

  @override
  String? idOf(EarningItem item) => item.splitId;
}

final AsyncNotifierProvider<EarningItemsController, Paged<EarningItem>>
earningItemsProvider =
    AsyncNotifierProvider.autoDispose<
      EarningItemsController,
      Paged<EarningItem>
    >(EarningItemsController.new);
