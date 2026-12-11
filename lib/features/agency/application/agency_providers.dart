import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/core/pagination/paged_notifier.dart';
import 'package:yougc/features/agency/data/agency_repository.dart';
import 'package:yougc_api/yougc_api.dart';

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore_for_file: specify_nonobvious_property_types

/// Mon agence (`null` : je n'en ai pas).
final myAgencyProvider = FutureProvider.autoDispose<AgencyView?>(
  (ref) => ref.watch(agencyRepositoryProvider).mine(),
);

/// Invitations à rejoindre une agence.
final agencyInvitationsProvider =
    FutureProvider.autoDispose<List<AgencyInvitationView>>(
      (ref) => ref.watch(agencyRepositoryProvider).invitations(),
    );

/// Agence d'un créateur, vue publique (`null` : il n'en a pas).
final creatorAgencyProvider = FutureProvider.autoDispose
    .family<AgencyPublicView?, String>(
      (ref, creatorId) =>
          ref.watch(agencyRepositoryProvider).ofCreator(creatorId),
    );

/// Ce que j'ai reçu en tant que membre d'une agence.
class AgencyPayoutsController extends PagedNotifier<AgencyPayoutView> {
  @override
  Future<PageChunk<AgencyPayoutView>> load(int page) =>
      ref.read(agencyRepositoryProvider).payouts(page: page);

  @override
  String? idOf(AgencyPayoutView item) => item.id;
}

final agencyPayoutsProvider =
    AsyncNotifierProvider.autoDispose<
      AgencyPayoutsController,
      Paged<AgencyPayoutView>
    >(AgencyPayoutsController.new);
