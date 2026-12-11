import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for PayoutAccountApi
void main() {
  final instance = YougcApi().getPayoutAccountApi();

  group(PayoutAccountApi, () {
    // Crée le compte Stripe Connect si besoin et renvoie un lien d'onboarding (KYC) à ouvrir
    //
    //Future<OnboardingLinkView> startOnboarding() async
    test('test startOnboarding', () async {
      // TODO
    });

    // État du compte de paiement (rafraîchi depuis Stripe) : sans payoutsEnabled, le créateur ne peut pas être invité
    //
    //Future<PayoutAccountView> status() async
    test('test status', () async {
      // TODO
    });

  });
}
