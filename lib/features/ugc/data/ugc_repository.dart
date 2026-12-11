import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc_api/yougc_api.dart';

/// Campagnes UGC (`/ugc/…`), profil UGC du créateur et analyses.
///
/// Le serveur est la seule source de vérité : plan, prix, reach, budget et
/// scores viennent de lui, l'app n'en calcule aucun.
class UgcRepository {
  new(this._ugc, this._analytics, this._dio);

  final UgcApi _ugc;
  final AnalyticsApi _analytics;
  final Dio _dio;

  static const _invalid = ApiFailure(
    kind: FailureKind.unknown,
    code: 'INVALID_RESPONSE',
  );

  Future<T> _data<T>(Future<Response<T>> call) async =>
      (await call).data ?? (throw _invalid);

  // ------------------------------------------------------------ campagne

  /// `POST /ugc/campaigns/estimate` : complète créateurs, budget et reach à
  /// partir d'**une** de ces grandeurs (sans rien enregistrer).
  Future<PlanView> estimate(PlanRequest request) =>
      guardApi(() => _data(_ugc.estimate(planRequest: request)));

  Future<CampaignView> create(CampaignRequest request) =>
      guardApi(() => _data(_ugc.create(campaignRequest: request)));

  /// `PUT /ugc/campaigns/{id}` (statut `SETUP` seulement).
  Future<CampaignView> update(String id, CampaignRequest request) =>
      guardApi(() => _data(_ugc.update(id: id, campaignRequest: request)));

  Future<CampaignView> get(String id) =>
      guardApi(() => _data(_ugc.callGet(id: id)));

  Future<PageChunk<CampaignSummaryView>> list({
    CampaignStatus? status,
    int page = 0,
    int size = 20,
  }) => guardApi(() async {
    final body = await _data(_ugc.list(status: status, page: page, size: size));
    return PageChunk(
      items: body.content ?? const [],
      page: body.page ?? page,
      totalPages: body.totalPages ?? 0,
      totalElements: body.totalElements ?? 0,
    );
  });

  Future<CampaignView> cancel(String id, {String? reason}) => guardApi(
    () => _data(
      _ugc.cancel(
        id: id,
        cancelCampaignRequest: CancelCampaignRequest(reason: reason),
      ),
    ),
  );

  Future<List<CampaignHistoryView>> history(String id) => guardApi(() async {
    final response = await _ugc.history1(id: id);
    return response.data ?? const [];
  });

  Future<TaxonomyView> taxonomy() => guardApi(() => _data(_ugc.taxonomy()));

  // --------------------------------------------------------------- brief

  /// `GET …/brief` ; `null` tant qu'aucun brief n'existe (404).
  Future<UgcBriefView?> brief(String id) async {
    try {
      return await guardApi(() async => (await _ugc.brief(id: id)).data);
    } on ApiFailure catch (failure) {
      if (failure.status == 404) return null;
      rethrow;
    }
  }

  Future<UgcBriefView> generateBrief(String id) =>
      guardApi(() => _data(_ugc.generateBrief(id: id)));

  Future<UgcBriefView> updateBrief(String id, BriefUpdate update) =>
      guardApi(() => _data(_ugc.updateBrief(id: id, briefUpdate: update)));

  // ------------------------------------------------- shortlist et offres

  Future<ShortlistView> shortlist(String id, {int? limit}) =>
      guardApi(() => _data(_ugc.shortlist(id: id, limit: limit)));

  /// `POST …/shortlist/confirm` : la campagne passe en `MATCHING`.
  Future<List<CampaignCreatorView>> confirmShortlist(
    String id,
    List<String>? creatorIds,
  ) => guardApi(() async {
    final response = await _ugc.confirm(
      id: id,
      confirmShortlistRequest: ConfirmShortlistRequest(creatorIds: creatorIds),
    );
    return response.data ?? const [];
  });

  /// `POST …/offers` : met les offres en file (50 par minute côté serveur).
  Future<OffersView> sendOffers(
    String id, {
    List<String>? campaignCreatorIds,
  }) => guardApi(
    () => _data(
      _ugc.offers(
        id: id,
        offersRequest: OffersRequest(campaignCreatorIds: campaignCreatorIds),
      ),
    ),
  );

  Future<PageChunk<CampaignCreatorView>> creators(
    String id, {
    CreatorCampaignStatus? status,
    int page = 0,
    int size = 20,
  }) => guardApi(() async {
    final body = await _data(
      _ugc.creators(id: id, status: status, page: page, size: size),
    );
    return PageChunk(
      items: body.content ?? const [],
      page: body.page ?? page,
      totalPages: body.totalPages ?? 0,
      totalElements: body.totalElements ?? 0,
    );
  });

  Future<CampaignDashboardView> dashboard(String id) =>
      guardApi(() => _data(_ugc.dashboard(id: id)));

  // ------------------------------------------------------------- paiement

  /// `POST …/pay` : dépôt unique de la marque. `Idempotency-Key` obligatoire.
  Future<PayIntentView> pay(String id, {required String idempotencyKey}) =>
      guardApi(() => _data(_ugc.pay(id: id, idempotencyKey: idempotencyKey)));

  /// `GET …/payment` ; `null` tant que la campagne n'a pas été financée (404).
  Future<CampaignPaymentView?> payment(String id) async {
    try {
      return await guardApi(() async => (await _ugc.payment(id: id)).data);
    } on ApiFailure catch (failure) {
      if (failure.status == 404) return null;
      rethrow;
    }
  }

  // ------------------------------------------- contenus (livraisons UGC)

  Future<List<UgcDeliverableView>> deliverables(String campaignCreatorId) =>
      guardApi(() async {
        final response = await _ugc.deliverables(id: campaignCreatorId);
        return response.data ?? const [];
      });

  Future<PresignedUpload> presign(
    String campaignCreatorId,
    String contentType,
    int sizeBytes,
  ) => guardApi(
    () => _data(
      _ugc.presign(
        id: campaignCreatorId,
        presignRequest: PresignRequest(
          contentType: contentType,
          sizeBytes: sizeBytes,
        ),
      ),
    ),
  );

  Future<UgcDeliverableView> submitDeliverable(
    String campaignCreatorId, {
    required String storageKey,
    required DeliverableType type,
  }) => guardApi(
    () => _data(
      _ugc.submit(
        id: campaignCreatorId,
        ugcDeliverableRequest: UgcDeliverableRequest(
          storageKey: storageKey,
          type: type,
        ),
      ),
    ),
  );

  Future<UgcDeliverableView> approveDeliverable(String id) =>
      guardApi(() => _data(_ugc.approve(id: id)));

  Future<UgcDeliverableView> requestRevision(String id, String comment) =>
      guardApi(
        () => _data(
          _ugc.requestRevision(
            id: id,
            revisionRequest: RevisionRequest(comment: comment),
          ),
        ),
      );

  // ------------------------------------------------------ offres créateur

  Future<PageChunk<OfferView>> myOffers({
    CreatorCampaignStatus? status,
    int page = 0,
    int size = 20,
  }) => guardApi(() async {
    final body = await _data(
      _ugc.myOffers(status: status, page: page, size: size),
    );
    return PageChunk(
      items: body.content ?? const [],
      page: body.page ?? page,
      totalPages: body.totalPages ?? 0,
      totalElements: body.totalElements ?? 0,
    );
  });

  /// `GET /ugc/offers/{id}` : une de mes offres ; `null` si elle est
  /// introuvable (404 : ce n'est pas la mienne, ou elle n'est pas envoyée).
  Future<OfferView?> offer(String campaignCreatorId) async {
    try {
      return await guardApi(() async {
        final response = await _ugc.myOffer(id: campaignCreatorId);
        return response.data;
      });
    } on ApiFailure catch (failure) {
      if (failure.status == 404) return null;
      rethrow;
    }
  }

  Future<OfferView> acceptOffer(String campaignCreatorId) =>
      guardApi(() => _data(_ugc.accept(id: campaignCreatorId)));

  Future<OfferView> declineOffer(String campaignCreatorId) =>
      guardApi(() => _data(_ugc.decline(id: campaignCreatorId)));

  // ------------------------------------------------------ profil créateur

  /// `GET /creators/me/ugc-profile` ; `null` s'il n'est pas encore créé (404).
  Future<UgcProfileView?> myProfile() async {
    try {
      return await guardApi(() async => (await _ugc.myProfile()).data);
    } on ApiFailure catch (failure) {
      if (failure.status == 404) return null;
      rethrow;
    }
  }

  Future<UgcProfileView> saveProfile(UgcProfileUpdate update) =>
      guardApi(() => _data(_ugc.updateProfile(ugcProfileUpdate: update)));

  // ----------------------------------------------------------- analyses

  Future<CampaignInsightsView> insights(String id) =>
      guardApi(() => _data(_analytics.insights(id: id)));

  Future<List<InsightView>> insightHistory(String campaignCreatorId) =>
      guardApi(() async {
        final response = await _analytics.history(id: campaignCreatorId);
        return response.data ?? const [];
      });

  Future<InsightView> recordInsight(
    String campaignCreatorId,
    InsightRequest request,
  ) => guardApi(
    () => _data(
      _analytics.record(id: campaignCreatorId, insightRequest: request),
    ),
  );

  /// `GET …/report?format=pdf|csv` : octets du rapport.
  ///
  /// Exception assumée au client généré : il décode toute réponse en texte
  /// (`Response<String>`), ce qui corrompt un PDF. On lit donc les octets bruts.
  Future<Uint8List> report(String id, {required String format}) =>
      guardApi(() async {
        final response = await _dio.get<List<int>>(
          '/api/v1/ugc/campaigns/$id/report',
          queryParameters: {'format': format},
          options: Options(responseType: ResponseType.bytes),
        );
        return Uint8List.fromList(response.data ?? (throw _invalid));
      });

  // --------------------------------------------------------------- litige

  /// `POST …/campaign-creators/{id}/disputes` : litige sur la part d'**un**
  /// créateur (les autres continuent). Marque ou créateur concerné ; le
  /// serveur gèle la part (`CAMPAIGN_NOT_ACTIVE`, `NOTHING_IN_ESCROW`,
  /// `DISPUTE_ALREADY_OPEN` si ce n'est pas possible).
  Future<DisputeView> openDispute(String campaignCreatorId, String reason) =>
      guardApi(
        () => _data(
          _ugc.open(
            id: campaignCreatorId,
            openDisputeRequest: OpenDisputeRequest(reason: reason.trim()),
          ),
        ),
      );

  /// `GET …/campaign-creators/{id}/disputes` : litiges sur la part d'un
  /// créateur, le plus récent d'abord (marque, créateur concerné).
  Future<List<DisputeView>> campaignCreatorDisputes(String campaignCreatorId) =>
      guardApi(() async {
        final response = await _ugc.campaignCreatorDisputes(
          id: campaignCreatorId,
        );
        return response.data ?? const [];
      });

  // ------------------------------------------------------------- expédition

  /// `GET …/shipping` : statut et suivi ; l'adresse n'est visible que du
  /// créateur et de la marque.
  Future<ShippingView> shipping(String campaignCreatorId) =>
      guardApi(() => _data(_ugc.shipping(id: campaignCreatorId)));

  /// `PUT …/shipping`. Créateur : [address]. Marque : [carrier] +
  /// [trackingNumber] (envoi), ou [status] `DELIVERED` / `LOST`.
  Future<ShippingView> updateShipping(
    String campaignCreatorId, {
    String? address,
    String? carrier,
    String? trackingNumber,
    ShippingStatus? status,
  }) => guardApi(
    () => _data(
      _ugc.updateShipping(
        id: campaignCreatorId,
        shippingUpdate: ShippingUpdate(
          address: address,
          carrier: carrier,
          trackingNumber: trackingNumber,
          status: status,
        ),
      ),
    ),
  );

  /// `POST …/shipping/received` : le créateur confirme la réception ; le délai
  /// de livraison court à partir de ce moment.
  Future<ShippingView> confirmReceived(String campaignCreatorId) =>
      guardApi(() => _data(_ugc.received(id: campaignCreatorId)));
}

final ugcRepositoryProvider = Provider<UgcRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return UgcRepository(UgcApi(dio), AnalyticsApi(dio), dio);
});
