import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for BrandHomeApi
void main() {
  final instance = YougcApi().getBrandHomeApi();

  group(BrandHomeApi, () {
    // Accueil de la marque : ce qui l'attend, prochaine échéance, fonds en séquestre, campagne en cours et meilleur contenu
    //
    //Future<BrandHomeView> brandHome() async
    test('test brandHome', () async {
      // TODO
    });

  });
}
