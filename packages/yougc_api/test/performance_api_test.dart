import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for PerformanceApi
void main() {
  final instance = YougcApi().getPerformanceApi();

  group(PerformanceApi, () {
    // Performance de la marque : dépenses, historique mensuel, avis et comparaison des campagnes UGC (ROI, CPM, engagement)
    //
    //Future<BrandPerformanceView> brandPerformance() async
    test('test brandPerformance', () async {
      // TODO
    });

    // Performance du créateur : missions, gains nets par mois, avis et résultats de ses contenus de campagne
    //
    //Future<CreatorPerformanceView> creatorPerformance() async
    test('test creatorPerformance', () async {
      // TODO
    });

  });
}
