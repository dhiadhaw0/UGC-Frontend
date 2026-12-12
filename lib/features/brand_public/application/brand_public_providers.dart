import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/core/pagination/paged_notifier.dart';
import 'package:yougc/features/brand_public/data/brand_public_repository.dart';
import 'package:yougc_api/yougc_api.dart';

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore_for_file: specify_nonobvious_property_types

/// Page publique d'une marque (`autoDispose` : relue à chaque ouverture).
final brandPublicProvider = FutureProvider.autoDispose
    .family<BrandPublicView, String>(
      (ref, brandId) => ref.watch(brandPublicRepositoryProvider).page(brandId),
    );

/// Historique public des missions d'une marque, page par page.
class BrandPublicJobsController extends PagedNotifier<JobView> {
  new(this.brandId);

  final String brandId;

  @override
  Future<PageChunk<JobView>> load(int page) =>
      ref.read(brandPublicRepositoryProvider).jobs(brandId, page);

  @override
  String? idOf(JobView item) => item.id;
}

final brandPublicJobsProvider = AsyncNotifierProvider.autoDispose
    .family<BrandPublicJobsController, Paged<JobView>, String>(
      BrandPublicJobsController.new,
    );
