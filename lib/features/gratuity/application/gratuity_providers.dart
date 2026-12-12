import 'dart:async';

import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/idempotency.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/payments/payment_sheet_service.dart';
import 'package:yougc/features/earnings/application/earnings_providers.dart';
import 'package:yougc/features/gratuity/data/gratuity_repository.dart';
import 'package:yougc/features/payment/application/pay_controller.dart';
import 'package:yougc/features/wallet/application/wallet_providers.dart';
import 'package:yougc_api/yougc_api.dart';

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore_for_file: specify_nonobvious_property_types

/// Les pourboires et bonus d'une réservation (la marque les voit tous, un
/// créateur seulement les siens).
final bookingGratuitiesProvider = FutureProvider.autoDispose
    .family<List<GratuityView>, String>(
      (ref, bookingId) =>
          ref.watch(gratuityRepositoryProvider).ofBooking(bookingId),
    );

/// Ce que la marque veut offrir : une intention, donc une clé d'idempotence.
@immutable
class GratuityDraft {
  const new({
    required this.bookingId,
    required this.creatorId,
    required this.kind,
    required this.amount,
    this.message,
  });

  final String bookingId;
  final String creatorId;
  final GratuityKind kind;
  final num amount;
  final String? message;

  /// Texte stable décrivant la requête : deux pourboires différents n'ont
  /// jamais la même clé, un double appui retombe sur la même.
  String get intent =>
      'gratuity:$bookingId:$creatorId:${kind.name}:$amount:${message ?? ''}';

  @override
  bool operator ==(Object other) =>
      other is GratuityDraft && other.intent == intent;

  @override
  int get hashCode => intent.hashCode;
}

/// Paiement d'un pourboire ou d'un bonus (marque). Même procédure que
/// `PayController` : `POST` (clé gardée jusqu'à la réponse définitive du
/// serveur) → feuille de paiement → relecture de `GET /gratuities/{id}` jusqu'à
/// `PAID` ou `FAILED`. **Fermer la feuille ne prouve rien** : seul le serveur
/// dit « versé ».
class GratuityPayController extends Notifier<PayState> {
  new(this.draft);

  final GratuityDraft draft;
  String? _gratuityId;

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
    final GratuityPayView started;
    try {
      started = await ref
          .read(gratuityRepositoryProvider)
          .start(
            draft.bookingId,
            GratuityCreateRequest(
              creatorId: draft.creatorId,
              kind: draft.kind,
              amount: draft.amount,
              message: draft.message,
            ),
            idempotencyKey: ref
                .read(idempotencyKeysProvider)
                .keyFor(draft.intent),
          );
    } on ApiFailure catch (failure) {
      _set(PayPhase.failed, failure);
      return;
    }
    if (!ref.mounted) return;
    _gratuityId = started.gratuityId;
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
    final id = _gratuityId;
    if (id == null) return;
    _set(PayPhase.confirming);
    final polling = ref.read(payPollingProvider);
    final deadline = DateTime.now().add(polling.timeout);
    while (ref.mounted) {
      try {
        final status = (await ref.read(gratuityRepositoryProvider).byId(id))
            .status;
        if (!ref.mounted) return;
        if (status == GratuityStatus.PAID) {
          ref.read(idempotencyKeysProvider).complete(draft.intent);
          _refreshAfterPayment();
          _set(PayPhase.succeeded);
          return;
        }
        if (status == GratuityStatus.FAILED) {
          // Un paiement échoué ne se rejoue pas avec la même clé.
          ref.read(idempotencyKeysProvider).complete(draft.intent);
          _refreshAfterPayment();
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

  void _refreshAfterPayment() {
    ref
      ..invalidate(bookingGratuitiesProvider(draft.bookingId))
      ..invalidate(earningsTotalsProvider)
      ..invalidate(earningItemsProvider)
      ..invalidate(walletProvider)
      ..invalidate(walletEntriesProvider);
  }
}

final gratuityPayControllerProvider = NotifierProvider.autoDispose
    .family<GratuityPayController, PayState, GratuityDraft>(
      GratuityPayController.new,
    );
