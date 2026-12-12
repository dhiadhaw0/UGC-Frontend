import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc_api/yougc_api.dart';

/// Seul accès aux formules d'abonnement des marques (`/subscription-plans`,
/// `/brands/me/subscription`, `/subscriptions/{id}`, `/admin/subscription-plans`,
/// `/admin/brand-subscriptions`). Prix, taux et statuts viennent du serveur :
/// l'app n'en calcule aucun.
class SubscriptionRepository {
  new(this._api);

  final SubscriptionsApi _api;

  static const _invalid = ApiFailure(
    kind: FailureKind.unknown,
    code: 'INVALID_RESPONSE',
  );

  /// Formules proposées aux marques (actives).
  Future<List<SubscriptionPlanView>> offeredPlans() => guardApi(() async {
    final response = await _api.offeredPlans();
    return response.data ?? const [];
  });

  /// Ma formule en cours, la période payée d'avance et les taux appliqués.
  Future<MySubscriptionView> mine() => guardApi(() async {
    final response = await _api.mySubscription();
    return response.data ?? (throw _invalid);
  });

  /// `POST /brands/me/subscription` : crée la période à payer et renvoie le
  /// `clientSecret`. [idempotencyKey] est **obligatoire**.
  Future<SubscriptionPayView> subscribe(
    String planId, {
    required String idempotencyKey,
  }) => guardApi(() async {
    final response = await _api.subscribeToPlan(
      subscribeRequest: SubscribeRequest(planId: planId),
      idempotencyKey: idempotencyKey,
    );
    return response.data ?? (throw _invalid);
  });

  Future<SubscriptionView> period(String id) => guardApi(() async {
    final response = await _api.subscriptionPeriod(subscriptionId: id);
    return response.data ?? (throw _invalid);
  });

  // ---------------------------------------------------------------- admin

  Future<List<SubscriptionPlanView>> adminPlans() => guardApi(() async {
    final response = await _api.adminPlans();
    return response.data ?? const [];
  });

  Future<SubscriptionPlanView> createPlan(SubscriptionPlanCreateRequest body) =>
      guardApi(() async {
        final response = await _api.createSubscriptionPlan(
          subscriptionPlanCreateRequest: body,
        );
        return response.data ?? (throw _invalid);
      });

  Future<SubscriptionPlanView> updatePlan(
    String id,
    SubscriptionPlanUpdateRequest body,
  ) => guardApi(() async {
    final response = await _api.updateSubscriptionPlan(
      planId: id,
      subscriptionPlanUpdateRequest: body,
    );
    return response.data ?? (throw _invalid);
  });

  Future<PageChunk<BrandSubscriptionRow>> adminSubscriptions({
    SubscriptionStatus? status,
    int page = 0,
  }) => guardApi(() async {
    final body = (await _api.brandSubscriptions(
      status: status,
      page: page,
    )).data;
    return PageChunk(
      items: body?.content ?? const [],
      page: body?.page ?? page,
      totalPages: body?.totalPages ?? 0,
      totalElements: body?.totalElements ?? 0,
    );
  });
}

final subscriptionRepositoryProvider = Provider<SubscriptionRepository>(
  (ref) => SubscriptionRepository(SubscriptionsApi(ref.watch(dioProvider))),
);
