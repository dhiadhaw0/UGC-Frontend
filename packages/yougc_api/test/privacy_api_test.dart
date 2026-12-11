import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for PrivacyApi
void main() {
  final instance = YougcApi().getPrivacyApi();

  group(PrivacyApi, () {
    // Droit d'accès : toutes mes données personnelles en JSON (profil, scores, messages, adresses, historique...)
    //
    //Future<Object> callExport() async
    test('test callExport', () async {
      // TODO
    });

    // Droit à l'effacement : anonymise mon compte (refusé tant qu'un engagement est en cours) ; mot de passe requis
    //
    //Future erase(ErasureRequest erasureRequest) async
    test('test erase', () async {
      // TODO
    });

  });
}
