import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/idempotency.dart';
import 'package:yougc/core/async/action_state.dart';
import 'package:yougc/features/booking/application/booking_list_controller.dart';
import 'package:yougc/features/marketplace/application/marketplace_providers.dart';
import 'package:yougc/features/marketplace/data/marketplace_repository.dart';
import 'package:yougc_api/yougc_api.dart';

/// Actions de la place de marché (missions, services, devis). Un seul appel à
/// la fois : les boutons se désactivent pendant l'appel.
///
/// Le serveur est seul juge des statuts : après chaque action — réussie **ou
/// refusée** (mission déjà pourvue, offre expirée…) — on invalide et on relit.
///
/// Embaucher, commander et accepter une offre créent une réservation à payer :
/// chaque intention a sa `Idempotency-Key`, **gardée tant que le résultat
/// n'est pas confirmé** (coupure réseau = même clé, donc jamais deux
/// réservations) et rendue au succès.
class MarketplaceActions extends ActionNotifier {
  MarketplaceRepository get _repo => ref.read(marketplaceRepositoryProvider);
  IdempotencyKeys get _keys => ref.read(idempotencyKeysProvider);

  /// Remet l'état à zéro à l'ouverture d'un écran ou d'une boîte de dialogue.
  void reset() => state = const ActionState();

  Future<T?> _act<T>(
    Future<T> Function() call, {
    required void Function() refresh,
  }) async {
    T? result;
    try {
      final ok = await run(() async {
        result = await call();
      });
      return ok ? result : null;
    } finally {
      if (ref.mounted) refresh();
    }
  }

  // ------------------------------------------------------------- missions

  void _refreshJobs([String? jobId]) {
    ref
      ..invalidate(myJobsProvider)
      ..invalidate(jobSearchProvider)
      ..invalidate(myApplicationsProvider);
    if (jobId != null) {
      ref
        ..invalidate(jobByIdProvider(jobId))
        ..invalidate(jobApplicationsProvider(jobId));
    }
  }

  Future<JobView?> createJob(JobRequest request) =>
      _act(() => _repo.createJob(request), refresh: _refreshJobs);

  Future<JobView?> updateJob(String id, JobRequest request) =>
      _act(() => _repo.updateJob(id, request), refresh: () => _refreshJobs(id));

  Future<bool> closeJob(String id) async =>
      await _act(() => _repo.closeJob(id), refresh: () => _refreshJobs(id)) !=
      null;

  Future<bool> reopenJob(String id) async =>
      await _act(() => _repo.reopenJob(id), refresh: () => _refreshJobs(id)) !=
      null;

  Future<bool> cancelJob(String id) async =>
      await _act(() => _repo.cancelJob(id), refresh: () => _refreshJobs(id)) !=
      null;

  Future<ApplicationView?> apply(String jobId, ApplyRequest request) => _act(
    () => _repo.apply(jobId, request),
    refresh: () => _refreshJobs(jobId),
  );

  Future<bool> withdrawApplication(ApplicationView application) async =>
      await _act(
        () => _repo.withdrawApplication(application.id ?? ''),
        refresh: () => _refreshJobs(application.jobId),
      ) !=
      null;

  Future<bool> shortlistApplication(String jobId, String applicationId) async =>
      await _act(
        () => _repo.shortlistApplication(applicationId),
        refresh: () => _refreshJobs(jobId),
      ) !=
      null;

  Future<bool> rejectApplication(String jobId, String applicationId) async =>
      await _act(
        () => _repo.rejectApplication(applicationId),
        refresh: () => _refreshJobs(jobId),
      ) !=
      null;

  /// Retient la candidature. Renvoie la candidature mise à jour (elle porte
  /// `bookingId`, la réservation à payer), ou `null` en cas d'échec.
  Future<ApplicationView?> hire(String jobId, String applicationId) async {
    final intent = 'hire:$applicationId';
    final result = await _act(
      () => _repo.hire(applicationId, idempotencyKey: _keys.keyFor(intent)),
      refresh: () {
        _refreshJobs(jobId);
        ref.invalidate(bookingListProvider);
      },
    );
    if (result != null) _keys.complete(intent);
    return result;
  }

  // ------------------------------------------------------------- services

  void _refreshGigs([String? gigId]) {
    ref
      ..invalidate(myGigsProvider)
      ..invalidate(gigBrowseProvider);
    if (gigId != null) ref.invalidate(gigByIdProvider(gigId));
  }

  Future<GigView?> createGig(GigRequest request) =>
      _act(() => _repo.createGig(request), refresh: _refreshGigs);

  Future<GigView?> updateGig(String id, GigRequest request) =>
      _act(() => _repo.updateGig(id, request), refresh: () => _refreshGigs(id));

  Future<bool> publishGig(String id) async =>
      await _act(() => _repo.publishGig(id), refresh: () => _refreshGigs(id)) !=
      null;

  Future<bool> pauseGig(String id) async =>
      await _act(() => _repo.pauseGig(id), refresh: () => _refreshGigs(id)) !=
      null;

  Future<bool> archiveGig(String id) async =>
      await _act(() => _repo.archiveGig(id), refresh: () => _refreshGigs(id)) !=
      null;

  /// Commande une formule. Renvoie la commande (elle porte `bookingId`, la
  /// réservation à payer), ou `null` en cas d'échec.
  Future<GigOrderView?> orderGig(
    String gigId, {
    required String packageId,
    String? requirements,
  }) async {
    final intent = 'order:$gigId:$packageId:${requirements?.trim() ?? ''}';
    final result = await _act(
      () => _repo.orderGig(
        gigId,
        packageId: packageId,
        requirements: requirements,
        idempotencyKey: _keys.keyFor(intent),
      ),
      refresh: () {
        _refreshGigs(gigId);
        ref.invalidate(bookingListProvider);
      },
    );
    if (result != null) _keys.complete(intent);
    return result;
  }

  // --------------------------------------------------------------- devis

  void _refreshQuotes([String? quoteId]) {
    ref.invalidate(quotesProvider);
    if (quoteId != null) ref.invalidate(quoteByIdProvider(quoteId));
  }

  Future<QuoteView?> requestQuote(QuoteRequest request) =>
      _act(() => _repo.requestQuote(request), refresh: _refreshQuotes);

  Future<QuoteView?> offerQuote(String id, QuoteOfferRequest request) => _act(
    () => _repo.offerQuote(id, request),
    refresh: () => _refreshQuotes(id),
  );

  /// Accepte l'offre. Renvoie le devis mis à jour (il porte `bookingId`), ou
  /// `null` en cas d'échec (ex. `QUOTE_EXPIRED`).
  Future<QuoteView?> acceptQuote(String id) async {
    final intent = 'quote:$id';
    final result = await _act(
      () => _repo.acceptQuote(id, idempotencyKey: _keys.keyFor(intent)),
      refresh: () {
        _refreshQuotes(id);
        ref.invalidate(bookingListProvider);
      },
    );
    if (result != null) _keys.complete(intent);
    return result;
  }

  Future<bool> declineQuote(String id) async =>
      await _act(
        () => _repo.declineQuote(id),
        refresh: () => _refreshQuotes(id),
      ) !=
      null;

  Future<bool> withdrawQuote(String id) async =>
      await _act(
        () => _repo.withdrawQuote(id),
        refresh: () => _refreshQuotes(id),
      ) !=
      null;
}

final NotifierProvider<MarketplaceActions, ActionState>
marketplaceActionsProvider =
    NotifierProvider.autoDispose<MarketplaceActions, ActionState>(
      MarketplaceActions.new,
    );
