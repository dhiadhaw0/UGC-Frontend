import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Libellés des énumérations de profil. Une valeur ajoutée par un backend
/// plus récent s'affiche « Autre » au lieu de faire planter l'écran.
String budgetTierLabel(AppLocalizations l10n, BudgetTier tier) =>
    switch (tier) {
      BudgetTier.BUDGET_FRIENDLY => l10n.budgetTierBudgetFriendly,
      BudgetTier.STANDARD => l10n.budgetTierStandard,
      BudgetTier.PREMIUM => l10n.budgetTierPremium,
      BudgetTier.unknownDefaultOpenApi => l10n.budgetTierUnknown,
    };

String creatorTierLabel(AppLocalizations l10n, CreatorTier tier) =>
    switch (tier) {
      CreatorTier.NANO => l10n.creatorTierNano,
      CreatorTier.MICRO => l10n.creatorTierMicro,
      CreatorTier.MID => l10n.creatorTierMid,
      CreatorTier.MACRO => l10n.creatorTierMacro,
      CreatorTier.CELEB => l10n.creatorTierCeleb,
      CreatorTier.unknownDefaultOpenApi => l10n.creatorTierUnknown,
    };

String verificationLabel(AppLocalizations l10n, VerificationStatus status) =>
    switch (status) {
      VerificationStatus.VERIFIED => l10n.verificationVerified,
      VerificationStatus.PENDING => l10n.verificationPending,
      VerificationStatus.REJECTED => l10n.verificationRejected,
      VerificationStatus.unknownDefaultOpenApi => l10n.verificationUnknown,
    };

String availabilityKindLabel(AppLocalizations l10n, AvailabilityKind kind) =>
    switch (kind) {
      AvailabilityKind.AVAILABLE => l10n.availabilityKindAvailable,
      AvailabilityKind.BLOCKED => l10n.availabilityKindBlocked,
      AvailabilityKind.unknownDefaultOpenApi => l10n.availabilityKindUnknown,
    };

String reportReasonLabel(AppLocalizations l10n, ReportReason reason) =>
    switch (reason) {
      ReportReason.SPAM => l10n.reportReasonSpam,
      ReportReason.HARASSMENT => l10n.reportReasonHarassment,
      ReportReason.INAPPROPRIATE => l10n.reportReasonInappropriate,
      ReportReason.ILLEGAL => l10n.reportReasonIllegal,
      ReportReason.OTHER => l10n.reportReasonOther,
      ReportReason.unknownDefaultOpenApi => l10n.reportReasonUnknown,
    };

/// Motifs proposables (sans la valeur « inconnue »).
final List<ReportReason> selectableReportReasons = [
  for (final r in ReportReason.values)
    if (r != ReportReason.unknownDefaultOpenApi) r,
];
