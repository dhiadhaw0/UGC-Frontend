import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/async/action_state.dart';
import 'package:yougc/features/delivery/application/deliver_controller.dart';
import 'package:yougc/features/delivery/data/delivery_repository.dart';
import 'package:yougc/features/payment/data/payment_repository.dart';

/// Revue des livraisons par la marque : approuver (le serveur libère la part
/// du créateur) ou demander une révision.
///
/// Un seul appel à la fois (boutons désactivés). Après chaque action, réussie
/// ou refusée, on relit livraisons, réservation et paiement : le serveur est
/// seul juge des statuts et de l'argent libéré.
class DeliveryReviewController extends ActionNotifier {
  new(this.bookingId);

  final String bookingId;

  Future<bool> approve(String deliveryId) =>
      _act(() => ref.read(deliveryRepositoryProvider).approve(deliveryId));

  Future<bool> requestRevision(String deliveryId, String comment) => _act(
    () => ref
        .read(deliveryRepositoryProvider)
        .requestRevision(deliveryId, comment),
  );

  Future<bool> _act(Future<Object?> Function() call) async {
    try {
      return await run(() async {
        await call();
      });
    } finally {
      if (ref.mounted) {
        refreshDeliveryData(ref, bookingId);
        ref.invalidate(bookingPaymentProvider(bookingId));
      }
    }
  }
}

// Le type d'un provider `family` n'est pas exporté : on le laisse inféré.
// ignore: specify_nonobvious_property_types
final deliveryReviewProvider = NotifierProvider.autoDispose
    .family<DeliveryReviewController, ActionState, String>(
      DeliveryReviewController.new,
    );
