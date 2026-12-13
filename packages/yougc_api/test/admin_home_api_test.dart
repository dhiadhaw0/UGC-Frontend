import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for AdminHomeApi
void main() {
  final instance = YougcApi().getAdminHomeApi();

  group(AdminHomeApi, () {
    // Accueil de l'administrateur : alertes (SUPER), finance, modération ou support selon son rôle, et courbes de croissance
    //
    //Future<AdminHomeView> adminHome() async
    test('test adminHome', () async {
      // TODO
    });

  });
}
