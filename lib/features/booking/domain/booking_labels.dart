import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Libellé, ton et (en F4) actions par rôle d'un statut de booking : un seul
/// endroit à corriger quand le backend change (spec §7).
String bookingStatusLabel(AppLocalizations l10n, BookingStatus status) =>
    switch (status) {
      BookingStatus.PENDING => l10n.bookingStatusPending,
      BookingStatus.CONFIRMED => l10n.bookingStatusConfirmed,
      BookingStatus.IN_PROGRESS => l10n.bookingStatusInProgress,
      BookingStatus.DELIVERED => l10n.bookingStatusDelivered,
      BookingStatus.COMPLETED => l10n.bookingStatusCompleted,
      BookingStatus.DISPUTED => l10n.bookingStatusDisputed,
      BookingStatus.CANCELLED => l10n.bookingStatusCancelled,
      BookingStatus.unknownDefaultOpenApi => l10n.bookingStatusUnknown,
    };

StatusTone bookingStatusTone(BookingStatus status) => switch (status) {
  BookingStatus.PENDING => StatusTone.neutral,
  BookingStatus.CONFIRMED => StatusTone.positive,
  BookingStatus.IN_PROGRESS => StatusTone.accent,
  BookingStatus.DELIVERED => StatusTone.attention,
  BookingStatus.COMPLETED => StatusTone.positive,
  BookingStatus.DISPUTED => StatusTone.critical,
  BookingStatus.CANCELLED => StatusTone.neutral,
  BookingStatus.unknownDefaultOpenApi => StatusTone.neutral,
};

String inviteStatusLabel(AppLocalizations l10n, MemberInviteStatus status) =>
    switch (status) {
      MemberInviteStatus.INVITED => l10n.inviteStatusInvited,
      MemberInviteStatus.ACCEPTED => l10n.inviteStatusAccepted,
      MemberInviteStatus.DECLINED => l10n.inviteStatusDeclined,
      MemberInviteStatus.EXPIRED => l10n.inviteStatusExpired,
      MemberInviteStatus.unknownDefaultOpenApi => l10n.inviteStatusUnknown,
    };

StatusTone inviteStatusTone(MemberInviteStatus status) => switch (status) {
  MemberInviteStatus.INVITED => StatusTone.attention,
  MemberInviteStatus.ACCEPTED => StatusTone.positive,
  MemberInviteStatus.DECLINED => StatusTone.critical,
  MemberInviteStatus.EXPIRED => StatusTone.neutral,
  MemberInviteStatus.unknownDefaultOpenApi => StatusTone.neutral,
};

/// Titre d'une réservation : l'intitulé de la mission, du service ou du devis
/// d'où elle vient (réservation directe), sinon le lieu du tournage, sinon un
/// titre générique.
String bookingDisplayTitle(AppLocalizations l10n, String? title, String place) {
  final named = title?.trim() ?? '';
  if (named.isNotEmpty) return named;
  return place.isEmpty ? l10n.bookingTitle : place;
}
