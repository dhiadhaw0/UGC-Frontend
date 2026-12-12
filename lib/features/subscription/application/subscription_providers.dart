import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/idempotency.dart';
import 'package:yougc/core/async/action_state.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/core/pagination/paged_notifier.dart';
import 'package:yougc/core/payments/payment_sheet_service.dart';
import 'package:yougc/features/payment/application/pay_controller.dart';
import 'package:yougc/features/subscription/data/subscription_repository.dart';
import 'package:yougc_api/yougc_api.dart';

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore_for_file: specify_nonobvious_property_types

/// Les formules proposées aux marques (actives seulement).
final FutureProvider<List<SubscriptionPlanView>> offeredPlansProvider =
    FutureProvider.autoDispose<List<SubscriptionPlanView>>(
      (ref) => ref.watch(subscriptionRepositoryProvider).offeredPlans(),
    );

/// Ma formule en cours, la période payée d'avance et les taux de commission
/// (appliqué / standard) calculés par le serveur.
final FutureProvider<MySubscriptionView> mySubscriptionProvider =
    FutureProvider.autoDispose<MySubscriptionView>(
      (ref) => ref.watch(subscriptionRepositoryProvider).mine(),
    );

/// Toutes les formules, y compris désactivées (admin).
final FutureProvider<List<SubscriptionPlanView>> adminPlansProvider =
    FutureProvider.autoDispose<List<SubscriptionPlanView>>(
      (ref) => ref.watch(subscriptionRepositoryProvider).adminPlans(),
    );

/// Les abonnements des marques, filtrés par statut (`null` = tous).
class AdminSubscriptionsController extends PagedNotifier<BrandSubscriptionRow> {
  new(this.status);

  final SubscriptionStatus? status;

  @override
  Future<PageChunk<BrandSubscriptionRow>> load(int page) => ref
      .read(subscriptionRepositoryProvider)
      .adminSubscriptions(status: status, page: page);

  @override
  String? idOf(BrandSubscriptionRow item) => item.id;
}

final adminSubscriptionsProvider = AsyncNotifierProvider.autoDispose
    .family<
      AdminSubscriptionsController,
      Paged<BrandSubscriptionRow>,
      SubscriptionStatus?
    >(AdminSubscriptionsController.new);

/// Catalogue des formules (admin). Un seul contrôleur ; après **chaque**
/// action, réussie ou refusée, on relit (le serveur est seul juge : code déjà
/// pris, montant trop précis…).
class SubscriptionActions extends ActionNotifier {
  SubscriptionRepository get _repo => ref.read(subscriptionRepositoryProvider);

  /// Remet l'état à zéro à l'ouverture d'un écran (état partagé).
  void reset() => state = const ActionState();

  Future<bool> _act(Future<void> Function() call) async {
    try {
      return await run(call);
    } finally {
      if (ref.mounted) {
        ref
          ..invalidate(adminPlansProvider)
          ..invalidate(offeredPlansProvider);
      }
    }
  }

  Future<bool> create(SubscriptionPlanCreateRequest body) => _act(() async {
    await _repo.createPlan(body);
  });

  Future<bool> update(String id, SubscriptionPlanUpdateRequest body) =>
      _act(() async {
        await _repo.updatePlan(id, body);
      });
}

final NotifierProvider<SubscriptionActions, ActionState>
subscriptionActionsProvider =
    NotifierProvider.autoDispose<SubscriptionActions, ActionState>(
      SubscriptionActions.new,
    );

/// Paiement d'un mois de formule (marque). Même procédure que
/// `GratuityPayController` : `POST` (clé gardée jusqu'à la réponse définitive)
/// → feuille de paiement → relecture de `GET /subscriptions/{id}` jusqu'à
/// `ACTIVE` ou `FAILED`. **Fermer la feuille ne prouve rien** : seul le serveur
/// dit « actif ». Pas de prélèvement automatique : chaque mois se paie à la main.
class SubscriptionPayController extends Notifier<PayState> {
  new(this.planId);

  final String planId;
  String? _subscriptionId;

  String get _intent => 'subscription:$planId';

  @override
  PayState build() => const PayState();

  void _set(PayPhase phase, [ApiFailure? failure]) {
    if (ref.mounted) state = PayState(phase: phase, failure: failure);
  }

  Future<void> pay() async {
    if (state.isBusy) return;
    final service = ref.read(paymentSheetServiceProvider);
    if (!service.isSupported) {
      _set(
        PayPhase.failed,
        const ApiFailure(
          kind: FailureKind.unknown,
          code: 'PAYMENT_UNSUPPORTED',
        ),
      );
      return;
    }
    _set(PayPhase.starting);
    final SubscriptionPayView started;
    try {
      started = await ref
          .read(subscriptionRepositoryProvider)
          .subscribe(
            planId,
            idempotencyKey: ref.read(idempotencyKeysProvider).keyFor(_intent),
          );
    } on ApiFailure catch (failure) {
      _set(PayPhase.failed, failure);
      return;
    }
    if (!ref.mounted) return;
    _subscriptionId = started.subscriptionId;
    final secret = started.clientSecret;
    if (secret == null || secret.isEmpty) {
      _set(
        PayPhase.failed,
        const ApiFailure(kind: FailureKind.unknown, code: 'INVALID_RESPONSE'),
      );
      return;
    }
    _set(PayPhase.sheet);
    final outcome = await service.present(clientSecret: secret);
    if (!ref.mounted) return;
    switch (outcome) {
      case PaymentSheetOutcome.canceled:
        _set(PayPhase.canceled);
      case PaymentSheetOutcome.failed:
        _set(PayPhase.failed);
      case PaymentSheetOutcome.completed:
        await _confirm();
    }
  }

  /// « Vérifier à nouveau » après un délai dépassé : relit sans repayer.
  Future<void> recheck() async {
    if (state.isBusy) return;
    await _confirm();
  }

  Future<void> _confirm() async {
    final id = _subscriptionId;
    if (id == null) return;
    _set(PayPhase.confirming);
    final polling = ref.read(payPollingProvider);
    final deadline = DateTime.now().add(polling.timeout);
    while (ref.mounted) {
      try {
        final status =
            (await ref.read(subscriptionRepositoryProvider).period(id)).status;
        if (!ref.mounted) return;
        if (status == SubscriptionStatus.ACTIVE) {
          ref.read(idempotencyKeysProvider).complete(_intent);
          _refresh();
          _set(PayPhase.succeeded);
          return;
        }
        if (status == SubscriptionStatus.FAILED ||
            status == SubscriptionStatus.EXPIRED) {
          // Un paiement échoué ne se rejoue pas avec la même clé.
          ref.read(idempotencyKeysProvider).complete(_intent);
          _refresh();
          _set(PayPhase.failed);
          return;
        }
      } on ApiFailure {
        // Coupure passagère : on réessaie jusqu'au délai.
      }
      if (DateTime.now().isAfter(deadline)) {
        _set(PayPhase.timedOut);
        return;
      }
      await Future<void>.delayed(polling.interval);
    }
  }

  void _refresh() {
    ref
      ..invalidate(mySubscriptionProvider)
      ..invalidate(offeredPlansProvider);
  }
}

final subscriptionPayControllerProvider = NotifierProvider.autoDispose
    .family<SubscriptionPayController, PayState, String>(
      SubscriptionPayController.new,
    );
