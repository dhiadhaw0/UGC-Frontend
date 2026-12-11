import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/idempotency.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/payments/payment_sheet_service.dart';
import 'package:yougc/features/booking/application/booking_list_controller.dart';
import 'package:yougc/features/booking/data/booking_repository.dart';
import 'package:yougc/features/chat/application/conversations_providers.dart';
import 'package:yougc/features/payment/data/payment_repository.dart';
import 'package:yougc/features/ugc/application/ugc_providers.dart';
import 'package:yougc/features/ugc/data/ugc_repository.dart';
import 'package:yougc_api/yougc_api.dart';

/// Ce qu'on paie : une réservation de production ou le dépôt d'une campagne
/// UGC. Les deux suivent exactement la même procédure.
enum PayKind { booking, campaign }

typedef PayTarget = ({PayKind kind, String id});

/// Où en est le paiement d'une réservation ou d'une campagne.
enum PayPhase {
  /// Rien en cours.
  idle,

  /// `POST /pay` en cours.
  starting,

  /// Feuille de paiement affichée.
  sheet,

  /// La feuille est fermée : on attend que le **serveur** confirme `ESCROWED`.
  confirming,

  /// Le serveur a confirmé : fonds en séquestre.
  succeeded,

  /// L'utilisateur a fermé la feuille sans payer.
  canceled,

  /// Paiement refusé (banque, Stripe) ou erreur.
  failed,

  /// La confirmation tarde : le paiement peut être passé, on ne le rejoue pas.
  timedOut,
}

class PayState {
  const new({this.phase = PayPhase.idle, this.failure});

  final PayPhase phase;
  final ApiFailure? failure;

  bool get isBusy =>
      phase == PayPhase.starting ||
      phase == PayPhase.sheet ||
      phase == PayPhase.confirming;
}

/// Attente de la confirmation du serveur après la feuille de paiement.
class PayPolling {
  const new({
    this.interval = const Duration(seconds: 2),
    this.timeout = const Duration(seconds: 60),
  });

  final Duration interval;
  final Duration timeout;
}

final Provider<PayPolling> payPollingProvider = Provider<PayPolling>(
  (ref) => const PayPolling(),
);

/// Paiement en séquestre d'une réservation ou d'une campagne (marque).
///
/// Règles :
/// - `Idempotency-Key` : **une par réservation**, gardée tant que le résultat
///   n'est pas connu (un nouvel essai après annulation ou coupure retrouve le
///   même PaymentIntent) ; libérée quand le serveur dit `ESCROWED` **ou**
///   `FAILED` (un paiement échoué exige une nouvelle clé) ;
/// - un paiement n'est « réussi » que si `GET /payment` dit `ESCROWED` : le
///   résultat de la feuille Stripe ne prouve rien ;
/// - jamais de nouvel appel pendant qu'un autre est en cours (bouton désactivé).
class PayController extends Notifier<PayState> {
  new(this.target);

  final PayTarget target;

  String get _id => target.id;

  String get _intent => 'pay:${target.kind.name}:${target.id}';

  @override
  PayState build() => const PayState();

  void _set(PayPhase phase, [ApiFailure? failure]) {
    if (ref.mounted) state = PayState(phase: phase, failure: failure);
  }

  /// Lance (ou reprend) le paiement.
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
    final keys = ref.read(idempotencyKeysProvider);
    final PayIntentView intent;
    try {
      final key = keys.keyFor(_intent);
      intent = switch (target.kind) {
        PayKind.booking =>
          await ref
              .read(paymentRepositoryProvider)
              .startPayment(_id, idempotencyKey: key),
        PayKind.campaign =>
          await ref.read(ugcRepositoryProvider).pay(_id, idempotencyKey: key),
      };
    } on ApiFailure catch (failure) {
      // Déjà payé (autre appareil, webhook arrivé) : on laisse le serveur dire.
      if (failure.code == 'PAYMENT_ALREADY_PROCESSED') {
        await _confirm();
        return;
      }
      _set(PayPhase.failed, failure);
      return;
    }
    if (!ref.mounted) return;

    if (intent.status == PaymentStatus.ESCROWED) {
      await _confirm();
      return;
    }
    final secret = intent.clientSecret;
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

  /// Relit le paiement jusqu'à `ESCROWED` ou `FAILED`, dans la limite du délai.
  Future<void> _confirm() async {
    _set(PayPhase.confirming);
    final polling = ref.read(payPollingProvider);
    final deadline = DateTime.now().add(polling.timeout);
    while (ref.mounted) {
      try {
        final status = await _readStatus();
        if (!ref.mounted) return;
        switch (status) {
          case PaymentStatus.ESCROWED:
          case PaymentStatus.PARTIALLY_RELEASED:
          case PaymentStatus.RELEASED:
            ref.read(idempotencyKeysProvider).complete(_intent);
            _refreshAfterPayment();
            _set(PayPhase.succeeded);
            return;
          case PaymentStatus.FAILED:
            // Un paiement échoué ne se rejoue pas avec la même clé.
            ref.read(idempotencyKeysProvider).complete(_intent);
            _refreshAfterPayment();
            _set(PayPhase.failed);
            return;
          case PaymentStatus.REFUNDED:
          case PaymentStatus.PENDING:
          case PaymentStatus.unknownDefaultOpenApi:
          case null:
            break;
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

  /// « Vérifier à nouveau » après un délai dépassé : relit sans repayer.
  Future<void> recheck() async {
    if (state.isBusy) return;
    await _confirm();
  }

  /// Statut du paiement lu **sur le serveur** (`null` : aucun paiement).
  Future<PaymentStatus?> _readStatus() async => switch (target.kind) {
    PayKind.booking =>
      (await ref.read(paymentRepositoryProvider).payment(_id))?.status,
    PayKind.campaign =>
      (await ref.read(ugcRepositoryProvider).payment(_id))?.status,
  };

  void _refreshAfterPayment() {
    switch (target.kind) {
      case PayKind.booking:
        ref
          ..invalidate(bookingByIdProvider(_id))
          ..invalidate(bookingPaymentProvider(_id))
          ..invalidate(bookingListProvider)
          ..invalidate(conversationsProvider);
      case PayKind.campaign:
        refreshCampaign(ref, _id);
        ref.invalidate(conversationsProvider);
    }
  }
}

// Le type d'un provider `family` n'est pas exporté : on le laisse inféré.
// ignore: specify_nonobvious_property_types
final payControllerProvider = NotifierProvider.autoDispose
    .family<PayController, PayState, PayTarget>(PayController.new);
