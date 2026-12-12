import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc_api/yougc_api.dart';

/// Seul accès aux codes promo et au parrainage (`/brands/me/rewards`,
/// `/brands/me/promo-codes/redeem`, `/brands/me/referral/apply`,
/// `/admin/promo-codes`, `/admin/referrals`). Ce sont des remises de commission :
/// le taux appliqué, les remises et les compteurs viennent du serveur, l'app n'en
/// calcule aucun.
class RewardsRepository {
  new(this._api);

  final RewardsApi _api;

  static const _invalid = ApiFailure(
    kind: FailureKind.unknown,
    code: 'INVALID_RESPONSE',
  );

  Future<MyRewardsView> mine() => guardApi(() async {
    final r = await _api.myRewards();
    return r.data ?? (throw _invalid);
  });

  Future<MyRewardsView> redeem(String code) => guardApi(() async {
    final r = await _api.redeemPromoCode(
      promoRedeemRequest: PromoRedeemRequest(code: code),
    );
    return r.data ?? (throw _invalid);
  });

  Future<MyRewardsView> applyReferral(String code) => guardApi(() async {
    final r = await _api.applyReferralCode(
      referralApplyRequest: ReferralApplyRequest(code: code),
    );
    return r.data ?? (throw _invalid);
  });

  Future<List<PromoCodeView>> promoCodes() => guardApi(() async {
    final r = await _api.adminPromoCodes();
    return r.data ?? const [];
  });

  Future<PromoCodeView> createPromo(PromoCodeRequest body) =>
      guardApi(() async {
        final r = await _api.createPromoCode(promoCodeRequest: body);
        return r.data ?? (throw _invalid);
      });

  Future<PromoCodeView> updatePromo(String id, PromoCodeRequest body) =>
      guardApi(() async {
        final r = await _api.updatePromoCode(
          promoId: id,
          promoCodeRequest: body,
        );
        return r.data ?? (throw _invalid);
      });

  Future<List<ReferralRow>> referrals() => guardApi(() async {
    final r = await _api.adminReferrals();
    return r.data ?? const [];
  });
}

final rewardsRepositoryProvider = Provider<RewardsRepository>(
  (ref) => RewardsRepository(RewardsApi(ref.watch(dioProvider))),
);
