import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc_api/yougc_api.dart';

/// Ce que le rôle peut faire sur une réservation (spec §7 : l'écran ne décide
/// jamais seul d'un bouton). Le serveur reste juge : un refus remonte en erreur.
class BookingPermissions {
  const new _({
    required this.canCancel,
    required this.canOpenChat,
    required this.pendingInvitation,
    required this.waitingForCreators,
    required this.allAccepted,
    required this.canPay,
    required this.showDeliveries,
    required this.canDeliver,
    required this.canReview,
    required this.canDispute,
    required this.canOpenProject,
    required this.showGratuities,
    required this.canTip,
  });

  factory of({
    required AppRole role,
    required BookingView booking,
    String? myCreatorId,
  }) {
    final status = booking.status ?? BookingStatus.unknownDefaultOpenApi;
    final members = booking.members ?? const <BookingMemberView>[];
    final active = [
      for (final m in members)
        if (_isActive(m)) m,
    ];

    BookingMemberView? mine;
    if (role == AppRole.creator && myCreatorId != null) {
      for (final m in members) {
        if (m.creatorId == myCreatorId &&
            m.inviteStatus == MemberInviteStatus.INVITED) {
          mine = m;
        }
      }
    }

    final allAccepted =
        status == BookingStatus.PENDING &&
        active.isNotEmpty &&
        (booking.unfilledRoles ?? const []).isEmpty &&
        active.every((m) => m.inviteStatus == MemberInviteStatus.ACCEPTED);

    // Participant : la marque, ou un créateur de l'équipe qui a accepté.
    final isParticipant =
        role == AppRole.brand ||
        (role == AppRole.creator &&
            myCreatorId != null &&
            members.any(
              (m) =>
                  m.creatorId == myCreatorId &&
                  _isActive(m) &&
                  m.inviteStatus == MemberInviteStatus.ACCEPTED,
            ));
    final producing =
        status == BookingStatus.CONFIRMED ||
        status == BookingStatus.IN_PROGRESS ||
        status == BookingStatus.DELIVERED;

    return BookingPermissions._(
      canCancel:
          role != AppRole.creator &&
          (status == BookingStatus.PENDING ||
              status == BookingStatus.CONFIRMED),
      // Le chat n'existe qu'une fois le booking confirmé (paiement en séquestre).
      canOpenChat: switch (status) {
        BookingStatus.CONFIRMED ||
        BookingStatus.IN_PROGRESS ||
        BookingStatus.DELIVERED ||
        BookingStatus.COMPLETED ||
        BookingStatus.DISPUTED => true,
        _ => false,
      },
      pendingInvitation: status == BookingStatus.PENDING ? mine : null,
      waitingForCreators:
          status == BookingStatus.PENDING &&
          active.any((m) => m.inviteStatus == MemberInviteStatus.INVITED),
      // Calcul d'affichage uniquement (`BookingView` n'expose pas `readyToPay`).
      allAccepted: allAccepted,
      // Seule la marque paie, une fois tout le monde d'accord ; le serveur
      // revérifie (`BOOKING_NOT_READY_FOR_PAYMENT`).
      canPay: role == AppRole.brand && allAccepted,
      // Les livraisons existent dès que le booking est confirmé.
      showDeliveries:
          isParticipant &&
          (producing ||
              status == BookingStatus.COMPLETED ||
              status == BookingStatus.DISPUTED),
      // Seul un créateur de l'équipe livre ; le serveur revérifie l'état de sa
      // livraison (`DELIVERY_NOT_OPEN`).
      canDeliver: role == AppRole.creator && isParticipant && producing,
      // Avis croisés, une fois le booking terminé.
      canReview: isParticipant && status == BookingStatus.COMPLETED,
      // Litige : depuis IN_PROGRESS ou DELIVERED uniquement.
      canDispute:
          isParticipant &&
          (status == BookingStatus.IN_PROGRESS ||
              status == BookingStatus.DELIVERED),
      // Tableau de projet : tout participant tant que la réservation n'est pas annulée.
      canOpenProject: isParticipant && status != BookingStatus.CANCELLED,
      // Pourboires et bonus : seulement une fois la réservation terminée ; la
      // marque en offre, chacun voit les siens. Le serveur revérifie
      // (`BOOKING_NOT_COMPLETED`).
      showGratuities: isParticipant && status == BookingStatus.COMPLETED,
      canTip: role == AppRole.brand && status == BookingStatus.COMPLETED,
    );
  }

  /// Annuler (marque : depuis PENDING ou CONFIRMED).
  final bool canCancel;

  /// Ouvrir la conversation du booking.
  final bool canOpenChat;

  /// Mon invitation à accepter ou refuser (créateur), sinon `null`.
  final BookingMemberView? pendingInvitation;

  /// Au moins une invitation est encore sans réponse.
  final bool waitingForCreators;

  /// Tous les membres actifs ont accepté.
  final bool allAccepted;

  /// La marque peut payer en séquestre.
  final bool canPay;

  /// La section « livraisons » a un sens (booking confirmé ou plus avancé).
  final bool showDeliveries;

  /// Le créateur peut déposer sa livraison.
  final bool canDeliver;

  /// Avis croisés ouverts (booking terminé).
  final bool canReview;

  /// Un litige peut être ouvert (gèle les fonds).
  final bool canDispute;

  /// Le tableau de projet (jalons, tâches) est accessible.
  final bool canOpenProject;

  /// La section « pourboires et bonus » est affichée (réservation terminée).
  final bool showGratuities;

  /// La marque peut offrir un pourboire ou un bonus.
  final bool canTip;

  /// Un membre remplacé ou ayant refusé ne compte plus.
  static bool _isActive(BookingMemberView m) =>
      m.replacedByMemberId == null &&
      m.inviteStatus != MemberInviteStatus.DECLINED &&
      m.inviteStatus != MemberInviteStatus.EXPIRED;
}
