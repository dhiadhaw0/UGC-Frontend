import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for SubscriptionsApi
void main() {
  final instance = YougcApi().getSubscriptionsApi();

  group(SubscriptionsApi, () {
    // Toutes les formules, y compris désactivées
    //
    //Future<List<SubscriptionPlanView>> adminPlans() async
    test('test adminPlans', () async {
      // TODO
    });

    // Les abonnements des marques, du plus récent au plus ancien (filtre par statut)
    //
    //Future<PageResponseBrandSubscriptionRow> brandSubscriptions({ SubscriptionStatus status, int page, int size, List<String> sort }) async
    test('test brandSubscriptions', () async {
      // TODO
    });

    // Crée une formule (code unique, prix mensuel, taux de commission appliqué aux paiements de la marque abonnée)
    //
    //Future<SubscriptionPlanView> createSubscriptionPlan(SubscriptionPlanCreateRequest subscriptionPlanCreateRequest) async
    test('test createSubscriptionPlan', () async {
      // TODO
    });

    // Ma formule en cours, la période déjà payée d'avance et le taux de commission réellement appliqué (comparé au taux standard)
    //
    //Future<MySubscriptionView> mySubscription() async
    test('test mySubscription', () async {
      // TODO
    });

    // Les formules proposées aux marques (actives seulement) : prix mensuel et taux de commission appliqué
    //
    //Future<List<SubscriptionPlanView>> offeredPlans() async
    test('test offeredPlans', () async {
      // TODO
    });

    // Souscrit ou renouvelle une formule pour un mois et renvoie le client_secret — Idempotency-Key obligatoire
    //
    //Future<SubscriptionPayView> subscribeToPlan(SubscribeRequest subscribeRequest, { String idempotencyKey }) async
    test('test subscribeToPlan', () async {
      // TODO
    });

    // Une période d'abonnement : statut (ACTIVE quand le paiement est reçu) ; 404 pour une autre marque
    //
    //Future<SubscriptionView> subscriptionPeriod(String subscriptionId) async
    test('test subscriptionPeriod', () async {
      // TODO
    });

    // Modifie ou désactive une formule ; les périodes déjà payées gardent leur prix et leur taux
    //
    //Future<SubscriptionPlanView> updateSubscriptionPlan(String planId, SubscriptionPlanUpdateRequest subscriptionPlanUpdateRequest) async
    test('test updateSubscriptionPlan', () async {
      // TODO
    });

  });
}
