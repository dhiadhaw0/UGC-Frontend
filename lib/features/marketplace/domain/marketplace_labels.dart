import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

String jobStatusLabel(AppLocalizations l10n, JobStatus status) =>
    switch (status) {
      JobStatus.OPEN => l10n.jobStatusOpen,
      JobStatus.CLOSED => l10n.jobStatusClosed,
      JobStatus.FILLED => l10n.jobStatusFilled,
      JobStatus.CANCELLED => l10n.jobStatusCancelled,
      JobStatus.unknownDefaultOpenApi => l10n.marketUnknownStatus,
    };

StatusTone jobStatusTone(JobStatus status) => switch (status) {
  JobStatus.OPEN => StatusTone.positive,
  JobStatus.CLOSED => StatusTone.attention,
  JobStatus.FILLED => StatusTone.info,
  JobStatus.CANCELLED => StatusTone.neutral,
  JobStatus.unknownDefaultOpenApi => StatusTone.neutral,
};

String applicationStatusLabel(
  AppLocalizations l10n,
  ApplicationStatus status,
) => switch (status) {
  ApplicationStatus.SUBMITTED => l10n.applicationStatusSubmitted,
  ApplicationStatus.SHORTLISTED => l10n.applicationStatusShortlisted,
  ApplicationStatus.ACCEPTED => l10n.applicationStatusAccepted,
  ApplicationStatus.REJECTED => l10n.applicationStatusRejected,
  ApplicationStatus.WITHDRAWN => l10n.applicationStatusWithdrawn,
  ApplicationStatus.unknownDefaultOpenApi => l10n.marketUnknownStatus,
};

StatusTone applicationStatusTone(ApplicationStatus status) => switch (status) {
  ApplicationStatus.SUBMITTED => StatusTone.info,
  ApplicationStatus.SHORTLISTED => StatusTone.accent,
  ApplicationStatus.ACCEPTED => StatusTone.positive,
  ApplicationStatus.REJECTED => StatusTone.critical,
  ApplicationStatus.WITHDRAWN => StatusTone.neutral,
  ApplicationStatus.unknownDefaultOpenApi => StatusTone.neutral,
};

String gigStatusLabel(AppLocalizations l10n, GigStatus status) =>
    switch (status) {
      GigStatus.DRAFT => l10n.gigStatusDraft,
      GigStatus.ACTIVE => l10n.gigStatusActive,
      GigStatus.PAUSED => l10n.gigStatusPaused,
      GigStatus.ARCHIVED => l10n.gigStatusArchived,
      GigStatus.unknownDefaultOpenApi => l10n.marketUnknownStatus,
    };

StatusTone gigStatusTone(GigStatus status) => switch (status) {
  GigStatus.DRAFT => StatusTone.neutral,
  GigStatus.ACTIVE => StatusTone.positive,
  GigStatus.PAUSED => StatusTone.attention,
  GigStatus.ARCHIVED => StatusTone.neutral,
  GigStatus.unknownDefaultOpenApi => StatusTone.neutral,
};

String gigTierLabel(AppLocalizations l10n, GigPackageTier tier) =>
    switch (tier) {
      GigPackageTier.BASIC => l10n.gigTierBasic,
      GigPackageTier.STANDARD => l10n.gigTierStandard,
      GigPackageTier.PREMIUM => l10n.gigTierPremium,
      GigPackageTier.unknownDefaultOpenApi => l10n.marketUnknownStatus,
    };

/// Les trois formules proposables, dans l'ordre d'affichage.
const List<GigPackageTier> gigTiers = [
  GigPackageTier.BASIC,
  GigPackageTier.STANDARD,
  GigPackageTier.PREMIUM,
];

String quoteStatusLabel(AppLocalizations l10n, QuoteStatus status) =>
    switch (status) {
      QuoteStatus.REQUESTED => l10n.quoteStatusRequested,
      QuoteStatus.OFFERED => l10n.quoteStatusOffered,
      QuoteStatus.ACCEPTED => l10n.quoteStatusAccepted,
      QuoteStatus.DECLINED => l10n.quoteStatusDeclined,
      QuoteStatus.WITHDRAWN => l10n.quoteStatusWithdrawn,
      QuoteStatus.EXPIRED => l10n.quoteStatusExpired,
      QuoteStatus.unknownDefaultOpenApi => l10n.marketUnknownStatus,
    };

StatusTone quoteStatusTone(QuoteStatus status) => switch (status) {
  QuoteStatus.REQUESTED => StatusTone.info,
  QuoteStatus.OFFERED => StatusTone.accent,
  QuoteStatus.ACCEPTED => StatusTone.positive,
  QuoteStatus.DECLINED => StatusTone.critical,
  QuoteStatus.WITHDRAWN => StatusTone.neutral,
  QuoteStatus.EXPIRED => StatusTone.attention,
  QuoteStatus.unknownDefaultOpenApi => StatusTone.neutral,
};
