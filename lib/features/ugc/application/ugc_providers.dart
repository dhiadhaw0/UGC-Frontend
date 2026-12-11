import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/core/pagination/paged_notifier.dart';
import 'package:yougc/features/ugc/data/ugc_repository.dart';
import 'package:yougc_api/yougc_api.dart';

// Les providers `family` ci-dessous n'ont pas de type exporté : on les laisse
// inférés. Tous sont `autoDispose` : ils disparaissent à la déconnexion.

/// Une campagne (marque).
// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore: specify_nonobvious_property_types
final campaignProvider = FutureProvider.autoDispose
    .family<CampaignView, String>(
      (ref, id) => ref.watch(ugcRepositoryProvider).get(id),
    );

/// Brief d'une campagne (`null` : pas encore écrit ni généré).
// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore: specify_nonobvious_property_types
final campaignBriefProvider = FutureProvider.autoDispose
    .family<UgcBriefView?, String>(
      (ref, id) => ref.watch(ugcRepositoryProvider).brief(id),
    );

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore: specify_nonobvious_property_types
final campaignDashboardProvider = FutureProvider.autoDispose
    .family<CampaignDashboardView, String>(
      (ref, id) => ref.watch(ugcRepositoryProvider).dashboard(id),
    );

/// Dépôt de la campagne (`null` : pas encore financée).
// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore: specify_nonobvious_property_types
final campaignPaymentProvider = FutureProvider.autoDispose
    .family<CampaignPaymentView?, String>(
      (ref, id) => ref.watch(ugcRepositoryProvider).payment(id),
    );

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore: specify_nonobvious_property_types
final campaignInsightsProvider = FutureProvider.autoDispose
    .family<CampaignInsightsView, String>(
      (ref, id) => ref.watch(ugcRepositoryProvider).insights(id),
    );

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore: specify_nonobvious_property_types
final shortlistProvider = FutureProvider.autoDispose
    .family<ShortlistView, String>(
      (ref, id) => ref.watch(ugcRepositoryProvider).shortlist(id),
    );

/// Contenus d'un créateur de campagne (clé : id du `campaignCreator`).
// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore: specify_nonobvious_property_types
final ugcDeliverablesProvider = FutureProvider.autoDispose
    .family<List<UgcDeliverableView>, String>(
      (ref, ccId) => ref.watch(ugcRepositoryProvider).deliverables(ccId),
    );

/// Une offre du créateur (clé : id du `campaignCreator`) ; `null` si elle est
/// introuvable.
// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore: specify_nonobvious_property_types
final myOfferProvider = FutureProvider.autoDispose.family<OfferView?, String>(
  (ref, ccId) => ref.watch(ugcRepositoryProvider).offer(ccId),
);

/// Litiges sur la part d'un créateur de campagne (clé : id du `campaignCreator`).
// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore: specify_nonobvious_property_types
final campaignCreatorDisputesProvider = FutureProvider.autoDispose
    .family<List<DisputeView>, String>(
      (ref, ccId) =>
          ref.watch(ugcRepositoryProvider).campaignCreatorDisputes(ccId),
    );

/// Envoi du produit d'un créateur de campagne (clé : id du `campaignCreator`).
// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore: specify_nonobvious_property_types
final shippingProvider = FutureProvider.autoDispose
    .family<ShippingView, String>(
      (ref, ccId) => ref.watch(ugcRepositoryProvider).shipping(ccId),
    );

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore: specify_nonobvious_property_types
final insightHistoryProvider = FutureProvider.autoDispose
    .family<List<InsightView>, String>(
      (ref, ccId) => ref.watch(ugcRepositoryProvider).insightHistory(ccId),
    );

/// Historique des statuts d'une campagne.
// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore: specify_nonobvious_property_types
final campaignHistoryProvider = FutureProvider.autoDispose
    .family<List<CampaignHistoryView>, String>(
      (ref, id) => ref.watch(ugcRepositoryProvider).history(id),
    );

/// Catégories et étiquettes proposées par le serveur.
final FutureProvider<TaxonomyView> taxonomyProvider =
    FutureProvider.autoDispose(
      (ref) => ref.watch(ugcRepositoryProvider).taxonomy(),
    );

/// Mon profil UGC (`null` : pas encore créé).
final FutureProvider<UgcProfileView?> ugcProfileProvider =
    FutureProvider.autoDispose(
      (ref) => ref.watch(ugcRepositoryProvider).myProfile(),
    );

/// Mes campagnes, filtrées par statut (`null` : toutes).
class CampaignListController extends PagedNotifier<CampaignSummaryView> {
  new(this.status);

  final CampaignStatus? status;

  @override
  Future<PageChunk<CampaignSummaryView>> load(int page) =>
      ref.read(ugcRepositoryProvider).list(status: status, page: page);

  @override
  String? idOf(CampaignSummaryView item) => item.id;
}

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore: specify_nonobvious_property_types
final campaignListProvider = AsyncNotifierProvider.autoDispose
    .family<
      CampaignListController,
      Paged<CampaignSummaryView>,
      CampaignStatus?
    >(CampaignListController.new);

/// Créateurs d'une campagne avec leur statut, prix et échéance.
class CampaignCreatorsController extends PagedNotifier<CampaignCreatorView> {
  new(this.campaignId);

  final String campaignId;

  @override
  Future<PageChunk<CampaignCreatorView>> load(int page) =>
      ref.read(ugcRepositoryProvider).creators(campaignId, page: page);

  @override
  String? idOf(CampaignCreatorView item) => item.id;
}

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore: specify_nonobvious_property_types
final campaignCreatorsProvider = AsyncNotifierProvider.autoDispose
    .family<CampaignCreatorsController, Paged<CampaignCreatorView>, String>(
      CampaignCreatorsController.new,
    );

/// Mes offres de campagne (créateur).
class MyOffersController extends PagedNotifier<OfferView> {
  @override
  Future<PageChunk<OfferView>> load(int page) =>
      ref.read(ugcRepositoryProvider).myOffers(page: page);

  @override
  String? idOf(OfferView item) => item.campaignCreatorId;
}

final AsyncNotifierProvider<MyOffersController, Paged<OfferView>>
myOffersProvider =
    AsyncNotifierProvider.autoDispose<MyOffersController, Paged<OfferView>>(
      MyOffersController.new,
    );

/// Relit tout ce qu'une action sur une campagne peut avoir changé.
void refreshCampaign(Ref ref, String campaignId) {
  ref
    ..invalidate(campaignProvider(campaignId))
    ..invalidate(campaignDashboardProvider(campaignId))
    ..invalidate(campaignPaymentProvider(campaignId))
    ..invalidate(campaignCreatorsProvider(campaignId))
    ..invalidate(campaignListProvider);
}
