import 'package:yougc_api/yougc_api.dart';

/// Familles de notifications proposées dans les réglages.
///
/// Le serveur enregistre un choix par couple (canal, type) ; l'écran en
/// regroupe plusieurs par famille pour rester lisible. Les types sont ceux de
/// l'énumération `NotificationType` du backend (chaînes libres dans le contrat).
enum NotificationGroup {
  messages(['NEW_MESSAGE']),
  bookings([
    'BOOKING_INVITATION',
    'ALL_MEMBERS_ACCEPTED',
    'MEMBER_DECLINED',
    'BOOKING_CONFIRMED',
    'BOOKING_CANCELLED',
    'DEADLINE_REMINDER',
  ]),
  deliveries([
    'DELIVERABLE_TO_REVIEW',
    'DELIVERABLE_APPROVED',
    'REVISION_REQUESTED',
  ]),
  payments([
    'PAYMENT_RELEASED',
    'PAYMENT_REFUNDED',
    'WITHDRAWAL_PAID',
    'WITHDRAWAL_REJECTED',
    'WITHDRAWAL_REQUESTED',
    'GRATUITY_RECEIVED',
    'SUBSCRIPTION_ACTIVATED',
    'SUBSCRIPTION_EXPIRING',
    'SUBSCRIPTION_EXPIRED',
    'REFERRAL_REWARDED',
  ]),
  campaigns([
    'UGC_OFFER',
    'UGC_OFFER_ACCEPTED',
    'UGC_OFFER_DECLINED',
    'UGC_CAMPAIGN_ACTIVE',
    'UGC_CAMPAIGN_CANCELLED',
    'UGC_PRODUCT_SHIPPED',
    'UGC_DELIVERABLE_SUBMITTED',
    'UGC_DELIVERABLE_APPROVED',
    'UGC_REVISION_REQUESTED',
    'UGC_CREATOR_REMOVED',
  ]),
  marketplace([
    'JOB_APPLICATION_RECEIVED',
    'JOB_APPLICATION_ACCEPTED',
    'JOB_APPLICATION_REJECTED',
    'GIG_ORDER_RECEIVED',
    'QUOTE_REQUESTED',
    'QUOTE_OFFERED',
    'QUOTE_ACCEPTED',
    'QUOTE_DECLINED',
    'QUOTE_EXPIRED',
    'RETAINER_PROPOSED',
    'RETAINER_ACCEPTED',
    'RETAINER_DECLINED',
    'RETAINER_ENDED',
    'RETAINER_CYCLE_DUE',
  ]),
  project([
    'MILESTONE_SUBMITTED',
    'MILESTONE_APPROVED',
    'MILESTONE_CHANGES_REQUESTED',
    'TASK_ASSIGNED',
    'PROJECT_REMINDER',
    'PROJECT_FILE_UPLOADED',
    'FILE_COMMENT',
    'CONTRACT_PROPOSED',
    'CONTRACT_SIGNED',
    'CONTRACT_DECLINED',
    'MEETING_INVITED',
    'MEETING_UPDATED',
    'MEETING_CANCELLED',
    'MEETING_REMINDER',
  ]),
  disputes(['DISPUTE_OPENED', 'DISPUTE_RESOLVED', 'REVIEW_RECEIVED']),
  account([
    'CREATOR_VERIFIED',
    'CREATOR_REJECTED',
    'FILE_REJECTED',
    'CONTENT_REMOVED',
    'REPORT_RESOLVED',
    'SOCIAL_CONNECTION_EXPIRED',
    'AGENCY_INVITATION',
    'SUPPORT_REPLY',
  ]);

  new(this.types);

  final List<String> types;
}

/// Canaux proposés, dans l'ordre d'affichage.
const List<NotificationChannel> preferenceChannels = [
  NotificationChannel.IN_APP,
  NotificationChannel.EMAIL,
  NotificationChannel.PUSH,
];

/// Choix **effectif** d'un couple (canal, type).
///
/// `GET /notifications/preferences` ne renvoie que les choix déjà enregistrés
/// par l'utilisateur ; sans enregistrement, le serveur applique son réglage par
/// défaut : tout est actif, sauf l'e-mail pour `NEW_MESSAGE`. Cette règle est
/// recopiée ici faute de lecture dans le contrat (voir `RESTE_A_FAIRE.md`).
bool preferenceEnabled(
  List<PreferenceItem> saved,
  NotificationChannel channel,
  String type,
) {
  for (final item in saved) {
    if (item.channel == channel && item.type == type) return item.enabled;
  }
  return !(type == 'NEW_MESSAGE' && channel == NotificationChannel.EMAIL);
}

/// Vrai si **tous** les types de [group] sont actifs sur [channel].
bool groupEnabled(
  List<PreferenceItem> saved,
  NotificationGroup group,
  NotificationChannel channel,
) => group.types.every((type) => preferenceEnabled(saved, channel, type));

/// Choix à envoyer pour mettre toute la famille [group] sur [enabled].
List<PreferenceItem> groupChange(
  NotificationGroup group,
  NotificationChannel channel, {
  required bool enabled,
}) => [
  for (final type in group.types)
    PreferenceItem(channel: channel, type: type, enabled: enabled),
];
