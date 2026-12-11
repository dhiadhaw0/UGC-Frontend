import 'package:yougc/app/routes.dart';
import 'package:yougc/core/auth/app_user.dart';

/// Écran vers lequel mène une notification, ou `null` si aucun écran ne
/// l'accueille encore (le tap marque seulement la notification comme lue).
///
/// Une notification porte un `type` et des identifiants dans `data`
/// (`bookingId`, `conversationId`…) : la même fonction sert au lien d'une
/// notification in-app et, plus tard, au tap sur une notification push.
/// Le `type` est une chaîne libre dans le contrat : un type inconnu ne mène
/// nulle part.
String? routeForNotification({
  required AppRole role,
  required String? type,
  required Map<String, Object>? data,
}) {
  String? id(String key) {
    final value = data?[key];
    return value is String && value.isNotEmpty ? value : null;
  }

  String? booking() {
    final bookingId = id('bookingId');
    if (bookingId == null) return null;
    return switch (role) {
      AppRole.brand => AppRoutes.brandBooking(bookingId),
      AppRole.creator => AppRoutes.creatorBooking(bookingId),
      AppRole.admin => null,
    };
  }

  String? creatorJob() {
    final jobId = id('jobId');
    return role == AppRole.creator && jobId != null
        ? AppRoutes.creatorJob(jobId)
        : null;
  }

  String? quote() {
    final quoteId = id('quoteId');
    if (quoteId == null) return null;
    return switch (role) {
      AppRole.brand => AppRoutes.brandQuote(quoteId),
      AppRole.creator => AppRoutes.creatorQuote(quoteId),
      AppRole.admin => null,
    };
  }

  return switch (type) {
    'NEW_MESSAGE' =>
      id('conversationId') == null
          ? booking()
          : AppRoutes.chatOf(id('conversationId')!),
    'BOOKING_INVITATION' =>
      role == AppRole.creator ? AppRoutes.creatorInvitations : booking(),
    'ALL_MEMBERS_ACCEPTED' ||
    'MEMBER_DECLINED' ||
    'BOOKING_CONFIRMED' ||
    'BOOKING_CANCELLED' ||
    'DELIVERABLE_TO_REVIEW' ||
    'DELIVERABLE_APPROVED' ||
    'REVISION_REQUESTED' ||
    'PAYMENT_RELEASED' ||
    'PAYMENT_REFUNDED' ||
    'DEADLINE_REMINDER' ||
    'DISPUTE_OPENED' ||
    'DISPUTE_RESOLVED' ||
    'REVIEW_RECEIVED' => booking(),
    'CREATOR_VERIFIED' || 'CREATOR_REJECTED' => AppRoutes.creator,
    'AGENCY_INVITATION' =>
      role == AppRole.creator ? AppRoutes.creatorAgency : null,
    'JOB_APPLICATION_RECEIVED' =>
      role == AppRole.brand && id('jobId') != null
          ? AppRoutes.brandJob(id('jobId')!)
          : null,
    'JOB_APPLICATION_ACCEPTED' => booking() ?? creatorJob(),
    'JOB_APPLICATION_REJECTED' => creatorJob(),
    'GIG_ORDER_RECEIVED' => booking(),
    'QUOTE_REQUESTED' ||
    'QUOTE_OFFERED' ||
    'QUOTE_ACCEPTED' ||
    'QUOTE_DECLINED' => quote(),
    _ => null,
  };
}
