import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for MeApi
void main() {
  final instance = YougcApi().getMeApi();

  group(MeApi, () {
    // Compte de l'utilisateur connecté
    //
    //Future<UserView> me() async
    test('test me', () async {
      // TODO
    });

    // Met à jour les informations du compte (nom, téléphone, avatar)
    //
    //Future<UserView> update1(UpdateMeRequest updateMeRequest) async
    test('test update1', () async {
      // TODO
    });

  });
}
