import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for CreatorHomeApi
void main() {
  final instance = YougcApi().getCreatorHomeApi();

  group(CreatorHomeApi, () {
    // Accueil du créateur : marques ayant consulté son profil (anonyme, au-dessus d'un seuil) et délai habituel de validation
    //
    //Future<CreatorHomeView> creatorHome() async
    test('test creatorHome', () async {
      // TODO
    });

  });
}
