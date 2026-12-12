import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/async/action_state.dart';
import 'package:yougc/features/rewards/data/rewards_repository.dart';
import 'package:yougc/features/subscription/application/subscription_providers.dart';
import 'package:yougc_api/yougc_api.dart';

/// Mes avantages (marque) : taux appliqué aujourd'hui, remises accordées, mon
/// code de parrainage. `autoDispose` : propre à l'utilisateur.
final FutureProvider<MyRewardsView> myRewardsProvider =
    FutureProvider.autoDispose<MyRewardsView>(
      (ref) => ref.watch(rewardsRepositoryProvider).mine(),
    );

/// Tous les codes promo (admin).
final FutureProvider<List<PromoCodeView>> adminPromoCodesProvider =
    FutureProvider.autoDispose<List<PromoCodeView>>(
      (ref) => ref.watch(rewardsRepositoryProvider).promoCodes(),
    );

/// Les derniers parrainages (admin).
final FutureProvider<List<ReferralRow>> adminReferralsProvider =
    FutureProvider.autoDispose<List<ReferralRow>>(
      (ref) => ref.watch(rewardsRepositoryProvider).referrals(),
    );

/// Un seul contrôleur d'actions : après **chaque** action, réussie ou refusée,
/// on relit (le serveur est seul juge : code épuisé, déjà utilisé, parrainage
/// trop tardif…). Les écrans à formulaire appellent [reset] à l'ouverture.
class RewardsActions extends ActionNotifier {
  RewardsRepository get _repo => ref.read(rewardsRepositoryProvider);

  void reset() => state = const ActionState();

  Future<bool> _act(Future<void> Function() call) async {
    try {
      return await run(call);
    } finally {
      if (ref.mounted) {
        ref
          ..invalidate(myRewardsProvider)
          ..invalidate(adminPromoCodesProvider)
          ..invalidate(adminReferralsProvider)
          // le taux appliqué figure aussi sur « Mon abonnement »
          ..invalidate(mySubscriptionProvider);
      }
    }
  }

  Future<bool> redeem(String code) => _act(() async {
    await _repo.redeem(code);
  });

  Future<bool> applyReferral(String code) => _act(() async {
    await _repo.applyReferral(code);
  });

  Future<bool> createPromo(PromoCodeRequest body) => _act(() async {
    await _repo.createPromo(body);
  });

  Future<bool> updatePromo(String id, PromoCodeRequest body) => _act(() async {
    await _repo.updatePromo(id, body);
  });
}

final NotifierProvider<RewardsActions, ActionState> rewardsActionsProvider =
    NotifierProvider.autoDispose<RewardsActions, ActionState>(
      RewardsActions.new,
    );
