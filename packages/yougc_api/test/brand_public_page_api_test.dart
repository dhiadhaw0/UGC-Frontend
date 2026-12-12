import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for BrandPublicPageApi
void main() {
  final instance = YougcApi().getBrandPublicPageApi();

  group(BrandPublicPageApi, () {
    // Historique public des missions d'une marque (ouvertes et pourvues), de la plus récente à la plus ancienne
    //
    //Future<PageResponseJobView> brandPublicJobs(String brandId, { int page, int size, List<String> sort }) async
    test('test brandPublicJobs', () async {
      // TODO
    });

    // Page publique d'une marque : identité, note, missions publiées et délai moyen de paiement
    //
    //Future<BrandPublicView> brandPublicPage(String brandId) async
    test('test brandPublicPage', () async {
      // TODO
    });

  });
}
