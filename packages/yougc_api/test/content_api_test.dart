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

    // Supprime une page
    //
    //Future deleteContentPage(String pageId) async
    test('test deleteContentPage', () async {
      // TODO
    });

    // Modifie une page (famille, identifiant et langue ne changent pas)
    //
    //Future<ContentPageView> updateContentPage(String pageId, ContentPageRequest contentPageRequest) async
    test('test updateContentPage', () async {
      // TODO
    });

  });
}
