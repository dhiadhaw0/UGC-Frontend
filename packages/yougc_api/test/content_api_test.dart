import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for ContentApi
void main() {
  final instance = YougcApi().getContentApi();

  group(ContentApi, () {
    // Toutes les pages de contenu, publiées ou non (filtrables par famille)
    //
    //Future<List<ContentPageView>> adminContentPages({ ContentKind kind }) async
    test('test adminContentPages', () async {
      // TODO
    });

    // Tous les témoignages, publiés ou non
    //
    //Future<List<TestimonialAdminView>> adminTestimonials() async
    test('test adminTestimonials', () async {
      // TODO
    });

    // Une page publiée (public) : langue demandée ou, à défaut, français ; 404 sinon
    //
    //Future<ContentPageView> contentPage(ContentKind kind, String slug, { String language }) async
    test('test contentPage', () async {
      // TODO
    });

    // Pages publiées d'une famille (public) : langue demandée ou, à défaut, français
    //
    //Future<List<ContentPageSummary>> contentPages(ContentKind kind, { String language, String category }) async
    test('test contentPages', () async {
      // TODO
    });

    // Crée une page (409 CONTENT_ALREADY_EXISTS pour une même famille, un même identifiant et une même langue)
    //
    //Future<ContentPageView> createContentPage(ContentPageRequest contentPageRequest) async
    test('test createContentPage', () async {
      // TODO
    });

    // Crée un témoignage (422 TESTIMONIAL_CONSENT_REQUIRED si publié sans accord confirmé ; 422 TESTIMONIAL_PHOTO_INVALID si la photo n'est pas un lien https)
    //
    //Future<TestimonialAdminView> createTestimonial(TestimonialRequest testimonialRequest) async
    test('test createTestimonial', () async {
      // TODO
    });

    // Supprime une page
    //
    //Future deleteContentPage(String pageId) async
    test('test deleteContentPage', () async {
      // TODO
    });

    // Supprime un témoignage
    //
    //Future deleteTestimonial(String testimonialId) async
    test('test deleteTestimonial', () async {
      // TODO
    });

    // Chiffres de confiance de l'accueil (public) : créateurs vérifiés, projets livrés, fonds passés par le séquestre par devise ; une valeur à zéro est omise
    //
    //Future<PublicStatsView> publicStats() async
    test('test publicStats', () async {
      // TODO
    });

    // Témoignages publiés (public) : langue demandée ou, à défaut, français ; 6 au plus
    //
    //Future<List<TestimonialView>> publicTestimonials({ String language }) async
    test('test publicTestimonials', () async {
      // TODO
    });

    // Modifie une page (famille, identifiant et langue ne changent pas)
    //
    //Future<ContentPageView> updateContentPage(String pageId, ContentPageRequest contentPageRequest) async
    test('test updateContentPage', () async {
      // TODO
    });

    // Modifie un témoignage (la langue ne change pas)
    //
    //Future<TestimonialAdminView> updateTestimonial(String testimonialId, TestimonialRequest testimonialRequest) async
    test('test updateTestimonial', () async {
      // TODO
    });

  });
}
