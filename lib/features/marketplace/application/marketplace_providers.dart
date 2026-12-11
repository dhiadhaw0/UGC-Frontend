import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/core/pagination/paged_notifier.dart';
import 'package:yougc/features/marketplace/data/marketplace_repository.dart';
import 'package:yougc_api/yougc_api.dart';

// Les types de providers `family` ne sont pas exportés : laissés inférés.
// ignore_for_file: specify_nonobvious_property_types

/// Critères de recherche des missions ouvertes (côté créateur).
@immutable
class JobSearch {
  const new({this.role, this.query = ''});

  final CreativeRole? role;
  final String query;

  @override
  bool operator ==(Object other) =>
      other is JobSearch && other.role == role && other.query == query;

  @override
  int get hashCode => Object.hash(role, query);
}

/// Missions ouvertes, filtrées.
class JobSearchController extends PagedNotifier<JobView> {
  new(this.search);

  final JobSearch search;

  @override
  Future<PageChunk<JobView>> load(int page) => ref
      .read(marketplaceRepositoryProvider)
      .searchJobs(role: search.role, query: search.query, page: page);

  @override
  String? idOf(JobView item) => item.id;
}

final jobSearchProvider = AsyncNotifierProvider.autoDispose
    .family<JobSearchController, Paged<JobView>, JobSearch>(
      JobSearchController.new,
    );

/// Missions publiées par la marque (`null` : tous les statuts).
class MyJobsController extends PagedNotifier<JobView> {
  new(this.status);

  final JobStatus? status;

  @override
  Future<PageChunk<JobView>> load(int page) => ref
      .read(marketplaceRepositoryProvider)
      .myJobs(status: status, page: page);

  @override
  String? idOf(JobView item) => item.id;
}

final myJobsProvider = AsyncNotifierProvider.autoDispose
    .family<MyJobsController, Paged<JobView>, JobStatus?>(MyJobsController.new);

final jobByIdProvider = FutureProvider.autoDispose.family<JobView, String>(
  (ref, id) => ref.watch(marketplaceRepositoryProvider).job(id),
);

/// Candidatures d'une mission (marque propriétaire).
final jobApplicationsProvider = FutureProvider.autoDispose
    .family<List<ApplicationView>, String>(
      (ref, jobId) =>
          ref.watch(marketplaceRepositoryProvider).jobApplications(jobId),
    );

/// Mes candidatures (créateur).
class MyApplicationsController extends PagedNotifier<ApplicationView> {
  new(this.status);

  final ApplicationStatus? status;

  @override
  Future<PageChunk<ApplicationView>> load(int page) => ref
      .read(marketplaceRepositoryProvider)
      .myApplications(status: status, page: page);

  @override
  String? idOf(ApplicationView item) => item.id;
}

final myApplicationsProvider = AsyncNotifierProvider.autoDispose
    .family<
      MyApplicationsController,
      Paged<ApplicationView>,
      ApplicationStatus?
    >(MyApplicationsController.new);

/// Critères du catalogue de services.
@immutable
class GigSearch {
  const new({this.role, this.query = '', this.creatorId});

  final CreativeRole? role;
  final String query;
  final String? creatorId;

  @override
  bool operator ==(Object other) =>
      other is GigSearch &&
      other.role == role &&
      other.query == query &&
      other.creatorId == creatorId;

  @override
  int get hashCode => Object.hash(role, query, creatorId);
}

/// Catalogue public des services.
class GigBrowseController extends PagedNotifier<GigView> {
  new(this.search);

  final GigSearch search;

  @override
  Future<PageChunk<GigView>> load(int page) => ref
      .read(marketplaceRepositoryProvider)
      .browseGigs(
        role: search.role,
        query: search.query,
        creatorId: search.creatorId,
        page: page,
      );

  @override
  String? idOf(GigView item) => item.id;
}

final gigBrowseProvider = AsyncNotifierProvider.autoDispose
    .family<GigBrowseController, Paged<GigView>, GigSearch>(
      GigBrowseController.new,
    );

/// Mes services (créateur), `null` : tous les statuts.
class MyGigsController extends PagedNotifier<GigView> {
  new(this.status);

  final GigStatus? status;

  @override
  Future<PageChunk<GigView>> load(int page) => ref
      .read(marketplaceRepositoryProvider)
      .myGigs(status: status, page: page);

  @override
  String? idOf(GigView item) => item.id;
}

final myGigsProvider = AsyncNotifierProvider.autoDispose
    .family<MyGigsController, Paged<GigView>, GigStatus?>(MyGigsController.new);

final gigByIdProvider = FutureProvider.autoDispose.family<GigView, String>(
  (ref, id) => ref.watch(marketplaceRepositoryProvider).gig(id),
);

/// Devis du compte (marque : ceux qu'elle a demandés ; créateur : reçus).
class QuotesController extends PagedNotifier<QuoteView> {
  new(this.status);

  final QuoteStatus? status;

  @override
  Future<PageChunk<QuoteView>> load(int page) => ref
      .read(marketplaceRepositoryProvider)
      .quotes(status: status, page: page);

  @override
  String? idOf(QuoteView item) => item.id;
}

final quotesProvider = AsyncNotifierProvider.autoDispose
    .family<QuotesController, Paged<QuoteView>, QuoteStatus?>(
      QuotesController.new,
    );

final quoteByIdProvider = FutureProvider.autoDispose.family<QuoteView, String>(
  (ref, id) => ref.watch(marketplaceRepositoryProvider).quote(id),
);
