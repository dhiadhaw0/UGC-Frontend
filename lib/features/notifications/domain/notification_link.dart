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

  String? retainer() {
    final retainerId = id('retainerId');
    if (retainerId == null) return null;
    return switch (role) {
      AppRole.brand => AppRoutes.brandRetainer(retainerId),
      AppRole.creator => AppRoutes.creatorRetainer(retainerId),
      AppRole.admin => null,
    };
  }

  String? project() {
    final bookingId = id('bookingId');
    if (bookingId == null) return null;
    final milestoneId = id('milestoneId');
    return switch (role) {
      AppRole.brand =>
        milestoneId == null
            ? AppRoutes.brandBookingProject(bookingId)
            : AppRoutes.brandMilestone(bookingId, milestoneId),
      AppRole.creator =>
        milestoneId == null
            ? AppRoutes.creatorBookingProject(bookingId)
            : AppRoutes.creatorMilestone(bookingId, milestoneId),
      AppRole.admin => null,
    };
  }

  String? projectFile() {
    final bookingId = id('bookingId');
    if (bookingId == null) return null;
    final fileId = id('fileId');
    return switch (role) {
      AppRole.brand =>
        fileId == null
            ? AppRoutes.brandProjectFiles(bookingId)
            : AppRoutes.brandProjectFile(bookingId, fileId),
      AppRole.creator =>
        fileId == null
            ? AppRoutes.creatorProjectFiles(bookingId)
            : AppRoutes.creatorProjectFile(bookingId, fileId),
      AppRole.admin => null,
    };
  }

  String? contract() {
    final bookingId = id('bookingId');
    if (bookingId == null) return null;
    final contractId = id('contractId');
    return switch (role) {
      AppRole.brand =>
        contractId == null
            ? AppRoutes.brandContracts(bookingId)
            : AppRoutes.brandContract(bookingId, contractId),
      AppRole.creator =>
        contractId == null
            ? AppRoutes.creatorContracts(bookingId)
            : AppRoutes.creatorContract(bookingId, contractId),
      AppRole.admin => null,
    };
  }

  String? meetings() {
    final bookingId = id('bookingId');
    if (bookingId == null) return null;
    return switch (role) {
      AppRole.brand => AppRoutes.brandMeetings(bookingId),
      AppRole.creator => AppRoutes.creatorMeetings(bookingId),
      AppRole.admin => null,
    };
  }

  return switch (type) {
    'MEETING_INVITED' ||
    'MEETING_UPDATED' ||
    'MEETING_CANCELLED' ||
    'MEETING_REMINDER' => meetings(),
    'CONTRACT_PROPOSED' ||
    'CONTRACT_SIGNED' ||
    'CONTRACT_DECLINED' => contract(),
    'PROJECT_FILE_UPLOADED' || 'FILE_COMMENT' => projectFile(),
    'MILESTONE_SUBMITTED' ||
    'MILESTONE_APPROVED' ||
    'MILESTONE_CHANGES_REQUESTED' ||
    'TASK_ASSIGNED' ||
    'PROJECT_REMINDER' => project(),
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
    'QUOTE_DECLINED' ||
    'QUOTE_EXPIRED' => quote(),
    'WITHDRAWAL_PAID' || 'WITHDRAWAL_REJECTED' =>
      role == AppRole.creator ? AppRoutes.creatorWalletHistory : null,
    'WITHDRAWAL_REQUESTED' =>
      role == AppRole.admin ? AppRoutes.adminWithdrawals : null,
    'GRATUITY_RECEIVED' => booking(),
    'SUPPORT_REPLY' =>
      id('ticketId') == null
          ? AppRoutes.support
          : AppRoutes.supportTicket(id('ticketId')!),
    'SUBSCRIPTION_ACTIVATED' ||
    'SUBSCRIPTION_EXPIRING' ||
    'SUBSCRIPTION_EXPIRED' =>
      role == AppRole.brand ? AppRoutes.brandSubscription : null,
    'REFERRAL_REWARDED' =>
      role == AppRole.brand ? AppRoutes.brandRewards : null,
    'RETAINER_PROPOSED' ||
    'RETAINER_ACCEPTED' ||
    'RETAINER_DECLINED' ||
    'RETAINER_ENDED' => retainer(),
    'RETAINER_CYCLE_DUE' => booking() ?? retainer(),
    _ => null,
  };
}
