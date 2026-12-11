import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/features/review/data/review_repository.dart';
import 'package:yougc_api/yougc_api.dart';

/// Litiges d'une réservation, le plus récent d'abord (clé : id de la
/// réservation). `autoDispose` : disparaît à la déconnexion.
// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore: specify_nonobvious_property_types
final bookingDisputesProvider = FutureProvider.autoDispose
    .family<List<DisputeView>, String>(
      (ref, bookingId) =>
          ref.watch(reviewRepositoryProvider).disputes(bookingId),
    );

/// Avis que j'ai écrits ou reçus sur une réservation (clé : id de la réservation).
// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore: specify_nonobvious_property_types
final bookingReviewsProvider = FutureProvider.autoDispose
    .family<List<ReviewView>, String>(
      (ref, bookingId) =>
          ref.watch(reviewRepositoryProvider).reviews(bookingId),
    );
