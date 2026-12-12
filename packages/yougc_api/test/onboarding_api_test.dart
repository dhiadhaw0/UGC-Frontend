import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for OnboardingApi
void main() {
  final instance = YougcApi().getOnboardingApi();

  group(OnboardingApi, () {
    // Checklist d'accueil du compte courant (étapes faites ou à faire, calculées par le serveur)
    //
    //Future<OnboardingChecklist> onboardingChecklist() async
    test('test onboardingChecklist', () async {
      // TODO
    });

  });
}
