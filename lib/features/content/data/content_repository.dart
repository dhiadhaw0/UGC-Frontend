import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc_api/yougc_api.dart';

/// Contenu public (`/content/pages`, lisible sans compte) et son
/// administration (`/admin/content/pages`). Une page absente dans la langue
/// demandée est servie en français par le serveur : `language` dit celle qui
/// a réellement été renvoyée.
class ContentRepository {
  new(this._api);

  final ContentApi _api;

  static const _invalid = ApiFailure(
    kind: FailureKind.unknown,
    code: 'INVALID_RESPONSE',
  );

  Future<List<ContentPageSummary>> list(
    ContentKind kind, {
    required String language,
    String? category,
  }) => guardApi(() async {
    final r = await _api.contentPages(
      kind: kind,
      language: language,
      category: category,
    );
    return r.data ?? (throw _invalid);
  });

  Future<ContentPageView> page(
    ContentKind kind,
    String slug, {
    required String language,
  }) => guardApi(() async {
    final r = await _api.contentPage(
      kind: kind,
      slug: slug,
      language: language,
    );
    return r.data ?? (throw _invalid);
  });

  Future<List<ContentPageView>> adminList(ContentKind? kind) =>
      guardApi(() async {
        final r = await _api.adminContentPages(kind: kind);
        return r.data ?? (throw _invalid);
      });

  Future<ContentPageView> create(ContentPageRequest request) =>
      guardApi(() async {
        final r = await _api.createContentPage(contentPageRequest: request);
        return r.data ?? (throw _invalid);
      });

  Future<ContentPageView> update(String id, ContentPageRequest request) =>
      guardApi(() async {
        final r = await _api.updateContentPage(
          pageId: id,
          contentPageRequest: request,
        );
        return r.data ?? (throw _invalid);
      });

  Future<void> delete(String id) => guardApi(() async {
    await _api.deleteContentPage(pageId: id);
  });

  /// Chiffres de confiance de l'accueil (public). Une valeur absente = zéro
  /// côté serveur : l'écran n'affiche pas de chiffre vide.
  Future<PublicStatsView> stats() => guardApi(() async {
    final r = await _api.publicStats();
    return r.data ?? (throw _invalid);
  });

  /// Témoignages publiés (public), dans la langue demandée ou en français.
  Future<List<TestimonialView>> testimonials({required String language}) =>
      guardApi(() async {
        final r = await _api.publicTestimonials(language: language);
        return r.data ?? (throw _invalid);
      });

  Future<List<TestimonialAdminView>> adminTestimonials() => guardApi(() async {
    final r = await _api.adminTestimonials();
    return r.data ?? (throw _invalid);
  });

  Future<TestimonialAdminView> createTestimonial(TestimonialRequest request) =>
      guardApi(() async {
        final r = await _api.createTestimonial(testimonialRequest: request);
        return r.data ?? (throw _invalid);
      });

  Future<TestimonialAdminView> updateTestimonial(
    String id,
    TestimonialRequest request,
  ) => guardApi(() async {
    final r = await _api.updateTestimonial(
      testimonialId: id,
      testimonialRequest: request,
    );
    return r.data ?? (throw _invalid);
  });

  Future<void> deleteTestimonial(String id) => guardApi(() async {
    await _api.deleteTestimonial(testimonialId: id);
  });
}

final contentRepositoryProvider = Provider<ContentRepository>(
  (ref) => ContentRepository(ContentApi(ref.watch(dioProvider))),
);
