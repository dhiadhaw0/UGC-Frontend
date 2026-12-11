import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/async/action_state.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/storage/upload_service.dart';
import 'package:yougc/core/storage/upload_source.dart';
import 'package:yougc/features/review/application/review_controllers.dart';
import 'package:yougc/features/ugc/application/ugc_providers.dart';
import 'package:yougc/features/ugc/data/ugc_repository.dart';
import 'package:yougc_api/yougc_api.dart';

/// Actions de la marque sur une campagne : brief, présélection, offres,
/// annulation et revue des contenus.
///
/// Un seul appel à la fois (boutons désactivés). Après chaque action, **réussie
/// ou refusée**, on relit la campagne, son tableau de bord, son paiement, ses
/// créateurs, son brief et sa présélection : le serveur est seul juge des
/// statuts et de l'argent.
class CampaignActionsController extends ActionNotifier {
  new(this.campaignId);

  final String campaignId;

  UgcRepository get _repo => ref.read(ugcRepositoryProvider);

  Future<bool> generateBrief() => _act(() => _repo.generateBrief(campaignId));

  Future<bool> saveBrief(BriefUpdate update) =>
      _act(() => _repo.updateBrief(campaignId, update));

  /// `creatorIds` `null` : le serveur choisit automatiquement les meilleurs.
  Future<bool> confirmShortlist(List<String>? creatorIds) =>
      _act(() => _repo.confirmShortlist(campaignId, creatorIds));

  /// Met les offres en file ; `null` : toutes celles qui ne sont pas parties.
  Future<bool> sendOffers([List<String>? campaignCreatorIds]) => _act(
    () => _repo.sendOffers(campaignId, campaignCreatorIds: campaignCreatorIds),
  );

  Future<bool> cancel(String? reason) =>
      _act(() => _repo.cancel(campaignId, reason: reason));

  Future<bool> approve(String deliverableId) =>
      _act(() => _repo.approveDeliverable(deliverableId));

  Future<bool> requestRevision(String deliverableId, String comment) =>
      _act(() => _repo.requestRevision(deliverableId, comment));

  Future<bool> _act(Future<Object?> Function() call) async {
    try {
      return await run(() async {
        await call();
      });
    } finally {
      if (ref.mounted) refreshCampaignData(ref, campaignId);
    }
  }
}

/// Relit tout ce qu'une action de campagne peut avoir changé.
void refreshCampaignData(Ref ref, String campaignId) {
  refreshCampaign(ref, campaignId);
  ref
    ..invalidate(campaignBriefProvider(campaignId))
    ..invalidate(shortlistProvider(campaignId))
    ..invalidate(campaignHistoryProvider(campaignId))
    ..invalidate(campaignInsightsProvider(campaignId))
    ..invalidate(ugcDeliverablesProvider);
}

// Le type d'un provider `family` n'est pas exporté : on le laisse inféré.
// ignore: specify_nonobvious_property_types
final campaignActionsProvider = NotifierProvider.autoDispose
    .family<CampaignActionsController, ActionState, String>(
      CampaignActionsController.new,
    );

// ------------------------------------------------------------------ créateur

/// Réponse du créateur à une offre : accepter ou refuser.
///
/// Après l'appel, réussi ou refusé (`OFFER_EXPIRED`, `OFFER_NOT_OPEN`…), on
/// relit la liste des offres : le serveur dit ce qu'elle est devenue.
class OfferActionsController extends ActionNotifier {
  Future<bool> accept(String campaignCreatorId) => _act(
    () => ref.read(ugcRepositoryProvider).acceptOffer(campaignCreatorId),
  );

  Future<bool> decline(String campaignCreatorId) => _act(
    () => ref.read(ugcRepositoryProvider).declineOffer(campaignCreatorId),
  );

  Future<bool> _act(Future<Object?> Function() call) async {
    try {
      return await run(() async {
        await call();
      });
    } finally {
      if (ref.mounted) {
        ref
          ..invalidate(myOffersProvider)
          ..invalidate(myOfferProvider);
      }
    }
  }
}

final NotifierProvider<OfferActionsController, ActionState>
offerActionsProvider =
    NotifierProvider.autoDispose<OfferActionsController, ActionState>(
      OfferActionsController.new,
    );

/// Enregistrement du profil UGC du créateur.
class UgcProfileController extends ActionNotifier {
  Future<bool> save(UgcProfileUpdate update) async {
    try {
      return await run(() async {
        await ref.read(ugcRepositoryProvider).saveProfile(update);
      });
    } finally {
      if (ref.mounted) ref.invalidate(ugcProfileProvider);
    }
  }
}

final NotifierProvider<UgcProfileController, ActionState>
ugcProfileControllerProvider =
    NotifierProvider.autoDispose<UgcProfileController, ActionState>(
      UgcProfileController.new,
    );

/// Saisie des performances d'un contenu publié (créateur ou marque).
class InsightRecorder extends ActionNotifier {
  new(this.campaignCreatorId);

  final String campaignCreatorId;

  Future<bool> record(InsightRequest request) async {
    try {
      return await run(() async {
        await ref
            .read(ugcRepositoryProvider)
            .recordInsight(campaignCreatorId, request);
      });
    } finally {
      if (ref.mounted) {
        ref
          ..invalidate(insightHistoryProvider(campaignCreatorId))
          ..invalidate(campaignInsightsProvider);
      }
    }
  }
}

// Le type d'un provider `family` n'est pas exporté : on le laisse inféré.
// ignore: specify_nonobvious_property_types
final insightRecorderProvider = NotifierProvider.autoDispose
    .family<InsightRecorder, ActionState, String>(InsightRecorder.new);

// -------------------------------------------------------- envoi d'un contenu

class UgcUploadState {
  const new({
    this.uploading = false,
    this.progress = 0,
    this.error,
    this.done = false,
  });

  final bool uploading;
  final double progress;

  /// [UploadFailure] ou [ApiFailure].
  final Object? error;

  /// Le contenu est enregistré côté serveur.
  final bool done;
}

/// Envoi d'**un** contenu (DRAFT, FINAL ou RAW) d'un créateur de campagne :
/// presign → PUT direct → enregistrement avec la `storageKey`.
///
/// Quitter l'écran annule l'envoi en cours (`autoDispose`). Une reprise repart
/// de zéro (nouvelle URL signée). Après l'appel, réussi ou refusé
/// (`DRAFT_AFTER_FINAL`, `DELIVERABLE_NOT_OPEN`, `PRODUCT_NOT_RECEIVED`…), on
/// relit les contenus : le serveur tranche.
class UgcUploadController extends Notifier<UgcUploadState> {
  new(this.campaignCreatorId);

  final String campaignCreatorId;
  CancelToken? _token;

  @override
  UgcUploadState build() {
    ref.onDispose(() => _token?.cancel());
    return const UgcUploadState();
  }

  Future<bool> upload(UploadSource source, DeliverableType type) async {
    if (state.uploading) return false;
    state = const UgcUploadState(uploading: true);
    final token = _token = CancelToken();
    final repository = ref.read(ugcRepositoryProvider);
    var ok = false;
    try {
      await ref
          .read(uploadServiceProvider)
          .upload<UgcDeliverableView>(
            source: source,
            cancelToken: token,
            presign: (contentType, size) =>
                repository.presign(campaignCreatorId, contentType, size),
            confirm: (key) => repository.submitDeliverable(
              campaignCreatorId,
              storageKey: key,
              type: type,
            ),
            onProgress: (p) {
              if (ref.mounted) {
                state = UgcUploadState(uploading: true, progress: p);
              }
            },
          );
      ok = true;
      if (ref.mounted) state = const UgcUploadState(done: true, progress: 1);
    } on UploadFailure catch (failure) {
      if (ref.mounted && !failure.isCancelled) {
        state = UgcUploadState(error: failure);
      }
    } on ApiFailure catch (failure) {
      if (ref.mounted) state = UgcUploadState(error: failure);
    } finally {
      _token = null;
      if (ref.mounted) {
        ref
          ..invalidate(ugcDeliverablesProvider(campaignCreatorId))
          ..invalidate(myOffersProvider)
          ..invalidate(myOfferProvider);
      }
    }
    return ok;
  }

  void reset() => state = const UgcUploadState();
}

// Le type d'un provider `family` n'est pas exporté : on le laisse inféré.
// ignore: specify_nonobvious_property_types
final ugcUploadProvider = NotifierProvider.autoDispose
    .family<UgcUploadController, UgcUploadState, String>(
      UgcUploadController.new,
    );

/// Expédition d'un produit : adresse et réception (créateur), transporteur,
/// suivi et incidents (marque).
///
/// Après chaque action, **réussie ou refusée** (`SHIPPING_CLOSED`,
/// `ADDRESS_MISSING`…), on relit l'envoi, les offres et les créateurs de la
/// campagne : le serveur seul dit où en est le colis.
class ShippingActionsController extends ActionNotifier {
  new(this.campaignCreatorId);

  final String campaignCreatorId;

  UgcRepository get _repo => ref.read(ugcRepositoryProvider);

  /// Créateur : renseigne son adresse (chiffrée côté serveur).
  Future<bool> saveAddress(String address) =>
      _act(() => _repo.updateShipping(campaignCreatorId, address: address));

  /// Marque : colis expédié (transporteur et numéro de suivi).
  Future<bool> ship({
    required String carrier,
    required String trackingNumber,
  }) => _act(
    () => _repo.updateShipping(
      campaignCreatorId,
      carrier: carrier,
      trackingNumber: trackingNumber,
    ),
  );

  /// Marque : signale le colis `DELIVERED` ou `LOST`.
  Future<bool> report(ShippingStatus status) =>
      _act(() => _repo.updateShipping(campaignCreatorId, status: status));

  /// Créateur : « J'ai reçu le produit » (le délai de livraison démarre).
  Future<bool> confirmReceived() =>
      _act(() => _repo.confirmReceived(campaignCreatorId));

  Future<bool> _act(Future<Object?> Function() call) async {
    try {
      return await run(() async {
        await call();
      });
    } finally {
      if (ref.mounted) {
        ref
          ..invalidate(shippingProvider(campaignCreatorId))
          ..invalidate(myOffersProvider)
          ..invalidate(myOfferProvider)
          ..invalidate(campaignCreatorsProvider);
      }
    }
  }
}

// Le type d'un provider `family` n'est pas exporté : on le laisse inféré.
// ignore: specify_nonobvious_property_types
final shippingActionsProvider = NotifierProvider.autoDispose
    .family<ShippingActionsController, ActionState, String>(
      ShippingActionsController.new,
    );

/// Litige sur la part d'un créateur de campagne : sa part est gelée, les
/// autres créateurs continuent. Après l'action, **réussie ou refusée**, on
/// relit tout ce qu'elle touche : le serveur tranche (`DISPUTE_ALREADY_OPEN`,
/// `NOTHING_IN_ESCROW`, `CAMPAIGN_NOT_ACTIVE`).
class OpenCampaignDisputeController extends DisputeOpener {
  new(this.campaignCreatorId);

  final String campaignCreatorId;

  @override
  Future<bool> open(String reason) async {
    try {
      return await run(() async {
        await ref
            .read(ugcRepositoryProvider)
            .openDispute(campaignCreatorId, reason);
      });
    } finally {
      if (ref.mounted) {
        ref
          ..invalidate(campaignCreatorsProvider)
          ..invalidate(campaignDashboardProvider)
          ..invalidate(campaignPaymentProvider)
          ..invalidate(campaignListProvider)
          ..invalidate(campaignProvider)
          ..invalidate(ugcDeliverablesProvider)
          ..invalidate(campaignCreatorDisputesProvider(campaignCreatorId))
          ..invalidate(myOffersProvider)
          ..invalidate(myOfferProvider);
      }
    }
  }
}

// Le type d'un provider `family` n'est pas exporté : on le laisse inféré.
// ignore: specify_nonobvious_property_types
final openCampaignDisputeProvider = NotifierProvider.autoDispose
    .family<OpenCampaignDisputeController, ActionState, String>(
      OpenCampaignDisputeController.new,
    );
