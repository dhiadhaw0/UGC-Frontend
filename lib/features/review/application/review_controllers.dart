import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/async/action_state.dart';
import 'package:yougc/features/booking/application/booking_list_controller.dart';
import 'package:yougc/features/booking/data/booking_repository.dart';
import 'package:yougc/features/payment/data/payment_repository.dart';
import 'package:yougc/features/review/application/review_providers.dart';
import 'package:yougc/features/review/data/review_repository.dart';

typedef ReviewTarget = ({String bookingId, String? creatorId});

/// Un avis : la marque note un créateur (`creatorId`), le créateur note la
/// marque (`creatorId` nul). Un contrôleur par personne notée.
class PostReviewController extends ActionNotifier {
  new(this.target);

  final ReviewTarget target;

  /// L'avis est enregistré, ou l'était déjà (`REVIEW_ALREADY_POSTED` : le
  /// contrat ne permet pas de relire les avis, donc on ne le sait qu'ainsi).
  bool get done =>
      state.succeeded || state.failure?.code == 'REVIEW_ALREADY_POSTED';

  Future<bool> post({required int rating, String? comment}) => run(() async {
    await ref
        .read(reviewRepositoryProvider)
        .post(
          target.bookingId,
          rating: rating,
          comment: comment,
          creatorId: target.creatorId,
        );
  });
}

// Le type d'un provider `family` n'est pas exporté : on le laisse inféré.
// ignore: specify_nonobvious_property_types
final postReviewProvider = NotifierProvider.autoDispose
    .family<PostReviewController, ActionState, ReviewTarget>(
      PostReviewController.new,
    );

/// Ouverture d'un litige (réservation ou part d'un créateur de campagne) :
/// `DisputeSection` ne dépend que de ce contrat.
abstract class DisputeOpener extends ActionNotifier {
  /// `true` si le serveur a ouvert le litige.
  Future<bool> open(String reason);
}

/// Ouverture d'un litige : le booking passe `DISPUTED` et les fonds sont gelés.
class OpenDisputeController extends DisputeOpener {
  new(this.bookingId);

  final String bookingId;

  @override
  Future<bool> open(String reason) async {
    try {
      return await run(() async {
        await ref.read(reviewRepositoryProvider).openDispute(bookingId, reason);
      });
    } finally {
      // Succès ou refus (ex. litige déjà ouvert) : le serveur tranche.
      if (ref.mounted) {
        ref
          ..invalidate(bookingByIdProvider(bookingId))
          ..invalidate(bookingHistoryProvider(bookingId))
          ..invalidate(bookingPaymentProvider(bookingId))
          ..invalidate(bookingDisputesProvider(bookingId))
          ..invalidate(bookingListProvider);
      }
    }
  }
}

// Le type d'un provider `family` n'est pas exporté : on le laisse inféré.
// ignore: specify_nonobvious_property_types
final openDisputeProvider = NotifierProvider.autoDispose
    .family<OpenDisputeController, ActionState, String>(
      OpenDisputeController.new,
    );
