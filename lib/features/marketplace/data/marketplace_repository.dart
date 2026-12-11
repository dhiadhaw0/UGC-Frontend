import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc_api/yougc_api.dart';

/// Place de marché : missions ouvertes et candidatures (`/jobs`), services au
/// forfait (`/gigs`) et offres sur mesure (`/quotes`).
///
/// Les trois chemins aboutissent à une réservation « directe » que l'on paie
/// ensuite par le parcours habituel (séquestre). L'app n'y calcule rien :
/// prix, frais et statuts viennent du serveur.
class MarketplaceRepository {
  new(this._jobs, this._gigs, this._quotes);

  final JobsApi _jobs;
  final GigsApi _gigs;
  final QuotesApi _quotes;

  static const _invalid = ApiFailure(
    kind: FailureKind.unknown,
    code: 'INVALID_RESPONSE',
  );

  Future<T> _data<T>(Future<Response<T>> call) async =>
      (await call).data ?? (throw _invalid);

  // ------------------------------------------------------------- missions

  /// Missions ouvertes (créateur) ; filtres optionnels.
  Future<PageChunk<JobView>> searchJobs({
    CreativeRole? role,
    String? query,
    int page = 0,
  }) => guardApi(() async {
    final b = await _data(
      _jobs.searchJobs(role: role, q: _blankToNull(query), page: page),
    );
    return PageChunk(
      items: b.content ?? const [],
      page: b.page ?? page,
      totalPages: b.totalPages ?? 0,
      totalElements: b.totalElements ?? 0,
    );
  });

  /// Missions publiées par la marque.
  Future<PageChunk<JobView>> myJobs({JobStatus? status, int page = 0}) =>
      guardApi(() async {
        final b = await _data(_jobs.myJobs(status: status, page: page));
        return PageChunk(
          items: b.content ?? const [],
          page: b.page ?? page,
          totalPages: b.totalPages ?? 0,
          totalElements: b.totalElements ?? 0,
        );
      });

  Future<JobView> job(String id) => guardApi(() => _data(_jobs.getJob(id: id)));

  Future<JobView> createJob(JobRequest request) =>
      guardApi(() => _data(_jobs.createJob(jobRequest: request)));

  Future<JobView> updateJob(String id, JobRequest request) =>
      guardApi(() => _data(_jobs.updateJob(id: id, jobRequest: request)));

  Future<JobView> closeJob(String id) =>
      guardApi(() => _data(_jobs.closeJob(id: id)));

  Future<JobView> reopenJob(String id) =>
      guardApi(() => _data(_jobs.reopenJob(id: id)));

  Future<JobView> cancelJob(String id) =>
      guardApi(() => _data(_jobs.cancelJob(id: id)));

  /// Candidatures reçues sur une mission (marque propriétaire).
  Future<List<ApplicationView>> jobApplications(String jobId) =>
      guardApi(() => _data(_jobs.listJobApplications(id: jobId)));

  Future<ApplicationView> apply(String jobId, ApplyRequest request) =>
      guardApi(() => _data(_jobs.applyToJob(id: jobId, applyRequest: request)));

  /// Mes candidatures (créateur).
  Future<PageChunk<ApplicationView>> myApplications({
    ApplicationStatus? status,
    int page = 0,
  }) => guardApi(() async {
    final b = await _data(_jobs.myJobApplications(status: status, page: page));
    return PageChunk(
      items: b.content ?? const [],
      page: b.page ?? page,
      totalPages: b.totalPages ?? 0,
      totalElements: b.totalElements ?? 0,
    );
  });

  Future<ApplicationView> withdrawApplication(String id) =>
      guardApi(() => _data(_jobs.withdrawJobApplication(id: id)));

  Future<ApplicationView> shortlistApplication(String id) =>
      guardApi(() => _data(_jobs.shortlistJobApplication(id: id)));

  Future<ApplicationView> rejectApplication(String id) =>
      guardApi(() => _data(_jobs.rejectJobApplication(id: id)));

  /// Retient une candidature : le serveur crée la réservation à payer.
  /// [idempotencyKey] est **obligatoire** (une clé par intention).
  Future<ApplicationView> hire(String id, {required String idempotencyKey}) =>
      guardApi(
        () => _data(
          _jobs.acceptJobApplication(id: id, idempotencyKey: idempotencyKey),
        ),
      );

  // ------------------------------------------------------------- services

  /// Catalogue public des services (`ACTIVE` seulement, côté serveur).
  Future<PageChunk<GigView>> browseGigs({
    CreativeRole? role,
    String? query,
    String? creatorId,
    int page = 0,
  }) => guardApi(() async {
    final b = await _data(
      _gigs.browseGigs(
        role: role,
        q: _blankToNull(query),
        creatorId: creatorId,
        page: page,
      ),
    );
    return PageChunk(
      items: b.content ?? const [],
      page: b.page ?? page,
      totalPages: b.totalPages ?? 0,
      totalElements: b.totalElements ?? 0,
    );
  });

  /// Mes services (créateur), tous statuts.
  Future<PageChunk<GigView>> myGigs({GigStatus? status, int page = 0}) =>
      guardApi(() async {
        final b = await _data(_gigs.myGigs(status: status, page: page));
        return PageChunk(
          items: b.content ?? const [],
          page: b.page ?? page,
          totalPages: b.totalPages ?? 0,
          totalElements: b.totalElements ?? 0,
        );
      });

  Future<GigView> gig(String id) => guardApi(() => _data(_gigs.getGig(id: id)));

  Future<GigView> createGig(GigRequest request) =>
      guardApi(() => _data(_gigs.createGig(gigRequest: request)));

  Future<GigView> updateGig(String id, GigRequest request) =>
      guardApi(() => _data(_gigs.updateGig(id: id, gigRequest: request)));

  Future<GigView> publishGig(String id) =>
      guardApi(() => _data(_gigs.publishGig(id: id)));

  Future<GigView> pauseGig(String id) =>
      guardApi(() => _data(_gigs.pauseGig(id: id)));

  Future<GigView> archiveGig(String id) =>
      guardApi(() => _data(_gigs.archiveGig(id: id)));

  /// Commande une formule : le serveur crée la réservation à payer.
  Future<GigOrderView> orderGig(
    String gigId, {
    required String packageId,
    required String idempotencyKey,
    String? requirements,
  }) => guardApi(
    () => _data(
      _gigs.orderGig(
        id: gigId,
        orderGigRequest: OrderGigRequest(
          packageId: packageId,
          requirements: _blankToNull(requirements),
        ),
        idempotencyKey: idempotencyKey,
      ),
    ),
  );

  // --------------------------------------------------------------- devis

  Future<PageChunk<QuoteView>> quotes({QuoteStatus? status, int page = 0}) =>
      guardApi(() async {
        final b = await _data(_quotes.listQuotes(status: status, page: page));
        return PageChunk(
          items: b.content ?? const [],
          page: b.page ?? page,
          totalPages: b.totalPages ?? 0,
          totalElements: b.totalElements ?? 0,
        );
      });

  Future<QuoteView> quote(String id) =>
      guardApi(() => _data(_quotes.getQuote(id: id)));

  Future<QuoteView> requestQuote(QuoteRequest request) =>
      guardApi(() => _data(_quotes.requestQuote(quoteRequest: request)));

  Future<QuoteView> offerQuote(String id, QuoteOfferRequest request) =>
      guardApi(
        () => _data(_quotes.offerQuote(id: id, quoteOfferRequest: request)),
      );

  /// Accepte l'offre : le serveur crée la réservation à payer.
  Future<QuoteView> acceptQuote(String id, {required String idempotencyKey}) =>
      guardApi(
        () =>
            _data(_quotes.acceptQuote(id: id, idempotencyKey: idempotencyKey)),
      );

  Future<QuoteView> declineQuote(String id) =>
      guardApi(() => _data(_quotes.declineQuote(id: id)));

  Future<QuoteView> withdrawQuote(String id) =>
      guardApi(() => _data(_quotes.withdrawQuote(id: id)));

  static String? _blankToNull(String? value) {
    final text = value?.trim() ?? '';
    return text.isEmpty ? null : text;
  }
}

final marketplaceRepositoryProvider = Provider<MarketplaceRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return MarketplaceRepository(JobsApi(dio), GigsApi(dio), QuotesApi(dio));
});
