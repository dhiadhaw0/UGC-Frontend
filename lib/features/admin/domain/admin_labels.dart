import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Libellés et tons des énumérations du back-office.
String disputeStatusLabel(AppLocalizations l10n, DisputeStatus s) =>
    switch (s) {
      DisputeStatus.OPEN => l10n.adminDisputeStatusOpen,
      DisputeStatus.UNDER_REVIEW => l10n.adminDisputeStatusReview,
      DisputeStatus.RESOLVED_BRAND => l10n.adminDisputeStatusBrand,
      DisputeStatus.RESOLVED_CREATOR => l10n.adminDisputeStatusCreator,
      DisputeStatus.SPLIT => l10n.adminDisputeStatusSplit,
      DisputeStatus.unknownDefaultOpenApi => l10n.verificationUnknown,
    };

StatusTone disputeStatusTone(DisputeStatus s) => switch (s) {
  DisputeStatus.OPEN => StatusTone.critical,
  DisputeStatus.UNDER_REVIEW => StatusTone.attention,
  DisputeStatus.RESOLVED_BRAND ||
  DisputeStatus.RESOLVED_CREATOR ||
  DisputeStatus.SPLIT => StatusTone.positive,
  DisputeStatus.unknownDefaultOpenApi => StatusTone.neutral,
};

bool isDisputeResolved(DisputeStatus s) =>
    s == DisputeStatus.RESOLVED_BRAND ||
    s == DisputeStatus.RESOLVED_CREATOR ||
    s == DisputeStatus.SPLIT;

String reportStatusLabel(AppLocalizations l10n, ReportStatus s) => switch (s) {
  ReportStatus.OPEN => l10n.adminReportStatusOpen,
  ReportStatus.ACTIONED => l10n.adminReportStatusActioned,
  ReportStatus.DISMISSED => l10n.adminReportStatusDismissed,
  ReportStatus.unknownDefaultOpenApi => l10n.verificationUnknown,
};

StatusTone reportStatusTone(ReportStatus s) => switch (s) {
  ReportStatus.OPEN => StatusTone.attention,
  ReportStatus.ACTIONED => StatusTone.positive,
  ReportStatus.DISMISSED => StatusTone.neutral,
  ReportStatus.unknownDefaultOpenApi => StatusTone.neutral,
};

String reportTargetLabel(AppLocalizations l10n, ReportTargetType t) =>
    switch (t) {
      ReportTargetType.MESSAGE => l10n.adminReportTargetMessage,
      ReportTargetType.PORTFOLIO_ITEM => l10n.adminReportTargetPortfolio,
      ReportTargetType.unknownDefaultOpenApi => l10n.verificationUnknown,
    };

String fileScanLabel(AppLocalizations l10n, FileScanStatus s) => switch (s) {
  FileScanStatus.PENDING => l10n.adminFileScanPending,
  FileScanStatus.CLEAN => l10n.adminFileScanClean,
  FileScanStatus.INFECTED => l10n.adminFileScanInfected,
  FileScanStatus.ERROR => l10n.adminFileScanError,
  FileScanStatus.unknownDefaultOpenApi => l10n.verificationUnknown,
};

StatusTone fileScanTone(FileScanStatus s) => switch (s) {
  FileScanStatus.PENDING => StatusTone.attention,
  FileScanStatus.CLEAN => StatusTone.positive,
  FileScanStatus.INFECTED => StatusTone.critical,
  FileScanStatus.ERROR => StatusTone.critical,
  FileScanStatus.unknownDefaultOpenApi => StatusTone.neutral,
};

String filePurposeLabel(AppLocalizations l10n, FilePurpose p) => switch (p) {
  FilePurpose.PORTFOLIO => l10n.adminFilePurposePortfolio,
  FilePurpose.DELIVERY => l10n.adminFilePurposeDelivery,
  FilePurpose.UGC_DELIVERABLE => l10n.adminFilePurposeUgc,
  FilePurpose.CHAT => l10n.adminFilePurposeChat,
  FilePurpose.PROJECT => l10n.adminFilePurposeProject,
  FilePurpose.unknownDefaultOpenApi => l10n.verificationUnknown,
};

StatusTone verificationTone(VerificationStatus s) => switch (s) {
  VerificationStatus.PENDING => StatusTone.attention,
  VerificationStatus.VERIFIED => StatusTone.positive,
  VerificationStatus.REJECTED => StatusTone.critical,
  VerificationStatus.unknownDefaultOpenApi => StatusTone.neutral,
};

/// Libellé d'un type d'utilisateur reçu comme clé du tableau de bord.
String? userTypeKeyLabel(AppLocalizations l10n, String key) => switch (key) {
  'BRAND' => l10n.userTypeBrand,
  'CREATOR' => l10n.userTypeCreator,
  'ADMIN' => l10n.userTypeAdmin,
  _ => null,
};

String userTypeLabel(AppLocalizations l10n, UserType t) => switch (t) {
  UserType.BRAND => l10n.userTypeBrand,
  UserType.CREATOR => l10n.userTypeCreator,
  UserType.ADMIN => l10n.userTypeAdmin,
  UserType.unknownDefaultOpenApi => l10n.verificationUnknown,
};

String accountStatusLabel(AppLocalizations l10n, AccountStatus s) =>
    switch (s) {
      AccountStatus.ACTIVE => l10n.adminUserStatusActive,
      AccountStatus.SUSPENDED => l10n.adminUserStatusSuspended,
      AccountStatus.DELETED => l10n.adminUserStatusDeleted,
      AccountStatus.unknownDefaultOpenApi => l10n.verificationUnknown,
    };

StatusTone accountStatusTone(AccountStatus s) => switch (s) {
  AccountStatus.ACTIVE => StatusTone.positive,
  AccountStatus.SUSPENDED => StatusTone.critical,
  AccountStatus.DELETED => StatusTone.neutral,
  AccountStatus.unknownDefaultOpenApi => StatusTone.neutral,
};

String adminRoleLabel(AppLocalizations l10n, AdminRole r) => switch (r) {
  AdminRole.SUPER => l10n.adminRoleSuper,
  AdminRole.SUPPORT => l10n.adminRoleSupport,
  AdminRole.FINANCE => l10n.adminRoleFinance,
  AdminRole.MODERATION => l10n.adminRoleModeration,
  AdminRole.unknownDefaultOpenApi => l10n.verificationUnknown,
};

String adminRoleDescription(AppLocalizations l10n, AdminRole r) => switch (r) {
  AdminRole.SUPER => l10n.adminRoleSuperDesc,
  AdminRole.SUPPORT => l10n.adminRoleSupportDesc,
  AdminRole.FINANCE => l10n.adminRoleFinanceDesc,
  AdminRole.MODERATION => l10n.adminRoleModerationDesc,
  AdminRole.unknownDefaultOpenApi => l10n.verificationUnknown,
};

/// Rôles proposables à la création ou au changement (hors valeur inconnue).
const List<AdminRole> assignableAdminRoles = [
  AdminRole.SUPER,
  AdminRole.SUPPORT,
  AdminRole.FINANCE,
  AdminRole.MODERATION,
];

/// Paramètres métier connus (`PUT /admin/settings/{key}`) : clé → libellé.
const List<String> knownSettingKeys = [
  'platform_fee_percent',
  'cancellation_processing_fee_percent',
  'invite_expiry_hours',
  'max_revisions_per_deliverable',
  'auto_approve_days',
  'deadline_reminder_hours',
  'login_max_failed_attempts',
  'login_lock_minutes',
  'bulk_offers_per_minute',
  'ai_enabled',
  'invoicing_enabled',
  'invoice_vat_percent',
  'invoice_issuer_name',
  'invoice_issuer_tax_id',
  'invoice_issuer_address',
  'withholding_enabled',
  'withholding_percent',
  'withholding_base',
  'wallet_min_withdrawal',
  'gratuity_commission_percent',
  'referral_reward_days',
  'referral_reward_percent',
];

String settingLabel(AppLocalizations l10n, String key) => switch (key) {
  'platform_fee_percent' => l10n.adminSettingPlatformFee,
  'cancellation_processing_fee_percent' => l10n.adminSettingCancellationFee,
  'invite_expiry_hours' => l10n.adminSettingInviteExpiry,
  'max_revisions_per_deliverable' => l10n.adminSettingMaxRevisions,
  'auto_approve_days' => l10n.adminSettingAutoApprove,
  'deadline_reminder_hours' => l10n.adminSettingDeadlineReminder,
  'login_max_failed_attempts' => l10n.adminSettingLoginAttempts,
  'login_lock_minutes' => l10n.adminSettingLoginLock,
  'bulk_offers_per_minute' => l10n.adminSettingBulkOffers,
  'ai_enabled' => l10n.adminSettingAiEnabled,
  'invoicing_enabled' => l10n.adminSettingInvoicingEnabled,
  'invoice_vat_percent' => l10n.adminSettingInvoiceVat,
  'invoice_issuer_name' => l10n.adminSettingInvoiceIssuerName,
  'invoice_issuer_tax_id' => l10n.adminSettingInvoiceIssuerTaxId,
  'invoice_issuer_address' => l10n.adminSettingInvoiceIssuerAddress,
  'withholding_enabled' => l10n.adminSettingWithholdingEnabled,
  'withholding_percent' => l10n.adminSettingWithholdingPercent,
  'withholding_base' => l10n.adminSettingWithholdingBase,
  'wallet_min_withdrawal' => l10n.adminSettingWalletMinWithdrawal,
  'gratuity_commission_percent' => l10n.adminSettingGratuityCommission,
  'referral_reward_days' => l10n.adminSettingReferralDays,
  'referral_reward_percent' => l10n.adminSettingReferralPercent,
  _ => key,
};
