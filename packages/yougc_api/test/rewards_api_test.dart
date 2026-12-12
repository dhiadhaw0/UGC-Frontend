import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for RewardsApi
void main() {
  final instance = YougcApi().getRewardsApi();

  group(RewardsApi, () {
    // Tous les codes promo, avec leur nombre d'utilisations
    //
    //Future<List<PromoCodeView>> adminPromoCodes() async
    test('test adminPromoCodes', () async {
      // TODO
    });

    // Les 100 derniers parrainages (parrain, filleul, récompensé ou non)
    //
    //Future<List<ReferralRow>> adminReferrals() async
    test('test adminReferrals', () async {
      // TODO
    });

    // Déclare mon parrain avec son code, avant mon premier paiement ; une seule fois, jamais avec mon propre code
    //
    //Future<MyRewardsView> applyReferralCode(ReferralApplyRequest referralApplyRequest) async
    test('test applyReferralCode', () async {
      // TODO
    });

    // Crée un code promo (409 PROMO_CODE_TAKEN si le code existe)
    //
    //Future<PromoCodeView> createPromoCode(PromoCodeRequest promoCodeRequest) async
    test('test createPromoCode', () async {
      // TODO
    });

    // Mes avantages : taux de commission appliqué aujourd'hui, remises accordées, mon code de parrainage
    //
    //Future<MyRewardsView> myRewards() async
    test('test myRewards', () async {
      // TODO
    });

    // Active un code promo (remise de commission pour une durée) ; un code ne sert qu'une fois par marque
    //
    //Future<MyRewardsView> redeemPromoCode(PromoRedeemRequest promoRedeemRequest) async
    test('test redeemPromoCode', () async {
      // TODO
    });

    // Modifie ou désactive un code (jamais le code lui-même) ; les remises déjà accordées gardent leur taux
    //
    //Future<PromoCodeView> updatePromoCode(String promoId, PromoCodeRequest promoCodeRequest) async
    test('test updatePromoCode', () async {
      // TODO
    });

  });
}
