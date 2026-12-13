import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/storage/upload_service.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';

/// Message d'une erreur de chargement quelconque : un [ApiFailure] est traduit,
/// le reste devient un message générique.
String errorMessageOf(AppLocalizations l10n, Object error) =>
    error is ApiFailure ? failureMessage(l10n, error) : l10n.errorUnexpected;

/// Message localisé d'un échec d'API.
///
/// On part du `code` stable du backend, puis du statut HTTP, puis de la nature
/// de l'échec. Le `detail` du serveur (en anglais) n'est **jamais** affiché.
/// Chaque phase ajoute ici les codes de ses écrans (liste complète dans
/// `docs/BACKEND_API_NOTES.md`, section 2).
String failureMessage(AppLocalizations l10n, ApiFailure failure) {
  switch (failure.kind) {
    case FailureKind.network:
      return l10n.errorNetwork;
    case FailureKind.timeout:
      return l10n.errorTimeout;
    case FailureKind.unknown:
      return l10n.errorUnexpected;
    case FailureKind.server:
      break;
  }

  // Équipe refusée : on explique la première règle en cause (ex. créateur
  // indisponible) plutôt que le code général.
  if (failure.code == 'TEAM_INVALID' && failure.fieldErrors.isNotEmpty) {
    final first = failure.fieldErrors.first;
    if (first.code != null && first.code != 'TEAM_INVALID') {
      return failureMessage(
        l10n,
        ApiFailure(kind: FailureKind.server, status: 422, code: first.code),
      );
    }
  }

  final byCode = switch (failure.code) {
    'INVALID_CREDENTIALS' => l10n.authInvalidCredentials,
    'EMAIL_NOT_VERIFIED' => l10n.authEmailNotVerified,
    'ACCOUNT_LOCKED' => l10n.authAccountLocked,
    'ACCOUNT_INACTIVE' => l10n.authAccountInactive,
    'ACCOUNT_ERASED' => l10n.authAccountErased,
    'EMAIL_ALREADY_REGISTERED' => l10n.authEmailTaken,
    'INVALID_TOKEN' => l10n.authInvalidToken,
    'INVALID_REFRESH_TOKEN' ||
    'REFRESH_TOKEN_REUSED' ||
    'UNAUTHENTICATED' => l10n.errorSessionExpired,
    'USERNAME_TAKEN' => l10n.profileUsernameTaken,
    'PORTFOLIO_FULL' => l10n.errorPortfolioFull,
    'FILE_TOO_LARGE' => l10n.errorFileTooLarge,
    'UNSUPPORTED_MEDIA_TYPE' => l10n.errorUnsupportedMedia,
    'UPLOAD_NOT_FOUND' => l10n.errorUploadNotFound,
    'PORTFOLIO_ITEM_EXISTS' => l10n.errorPortfolioItemExists,
    'ALREADY_REPORTED' => l10n.errorAlreadyReported,
    'OWN_CONTENT' => l10n.errorOwnContent,
    'BRIEF_INVALID' => l10n.errorBriefInvalid,
    'BRIEF_NOT_EDITABLE' || 'BRIEF_LOCKED' => l10n.errorBriefNotEditable,
    'BRIEF_NOT_SUBMITTED' || 'BRIEF_NOT_MATCHED' => l10n.errorBriefNotReady,
    'BOOKING_MODE_MISMATCH' => l10n.errorBookingModeMismatch,
    'PROPOSAL_ALREADY_SELECTED' => l10n.errorProposalAlreadySelected,
    'PROPOSAL_NOT_SELECTED' => l10n.errorProposalNotSelected,
    'CREATOR_NOT_PAYABLE' => l10n.errorCreatorNotPayable,
    'CAMPAIGN_TEAM_UNAVAILABLE' => l10n.errorCampaignTeamUnavailable,
    'TEAM_SIZE_INVALID' => l10n.errorTeamSize,
    'DUPLICATE_MEMBER' => l10n.errorDuplicateMember,
    'ROLE_NOT_OFFERED' => l10n.errorRoleNotOffered,
    'CREATOR_NOT_VERIFIED' ||
    'CREATOR_NOT_FOUND' ||
    'CREATOR_UNAVAILABLE' => l10n.errorCreatorUnavailable,
    'TEAM_INVALID' ||
    'RATE_MISSING' ||
    'RATE_OUT_OF_RANGE' ||
    'RATE_RANGE_UNDEFINED' => l10n.errorTeamInvalid,
    'IDEMPOTENCY_IN_PROGRESS' => l10n.errorOperationInProgress,
    'IDEMPOTENCY_KEY_REUSED' ||
    'IDEMPOTENCY_KEY_REQUIRED' ||
    'IDEMPOTENCY_KEY_INVALID' => l10n.errorUnexpected,
    'INVITE_EXPIRED' => l10n.errorInviteExpired,
    'BOOKING_NOT_PENDING' => l10n.errorBookingNotPending,
    'PAYMENT_ALREADY_PROCESSED' => l10n.errorPaymentAlreadyProcessed,
    'BOOKING_NOT_READY_FOR_PAYMENT' ||
    'BOOKING_NOT_READY' => l10n.errorBookingNotReadyForPayment,
    'PAYMENTS_NOT_CONFIGURED' => l10n.errorPaymentsNotConfigured,
    'PAYMENT_PROVIDER_UNAVAILABLE' ||
    'PAYMENT_PROVIDER_ERROR' => l10n.errorPaymentProviderUnavailable,
    'PAYMENT_PROVIDER_REJECTED' => l10n.errorPaymentRejected,
    'PAYOUT_ACCOUNT_NOT_READY' => l10n.errorPayoutAccountNotReady,
    'PAYOUT_PROVIDER_MISMATCH' => l10n.errorPayoutProviderMismatch,
    'NO_PAYMENT' => l10n.errorNoPayment,
    'FUNDS_FROZEN' => l10n.errorFundsFrozen,
    'DELIVERY_NOT_OPEN' => l10n.errorDeliveryNotOpen,
    'BOOKING_NOT_ACTIVE' => l10n.errorBookingNotActive,
    'NOTHING_TO_REVIEW' => l10n.errorNothingToReview,
    'REVISION_LIMIT_REACHED' => l10n.errorRevisionLimit,
    'FILE_ALREADY_SUBMITTED' => l10n.errorFileAlreadySubmitted,
    'DISPUTE_ALREADY_OPEN' => l10n.errorDisputeAlreadyOpen,
    'BOOKING_NOT_COMPLETED' => l10n.errorBookingNotCompleted,
    'REVIEW_ALREADY_POSTED' => l10n.errorReviewAlreadyPosted,
    'CAMPAIGN_NOT_EDITABLE' => l10n.errorCampaignNotEditable,
    'CAMPAIGN_NOT_MATCHING' => l10n.errorCampaignNotMatching,
    'CAMPAIGN_NOT_ACTIVE' => l10n.errorCampaignNotActive,
    'CAMPAIGN_NOT_READY_FOR_PAYMENT' => l10n.errorCampaignNotReadyForPayment,
    'CREATORS_OUT_OF_RANGE' => l10n.errorCreatorsOutOfRange,
    'BUDGET_EXCEEDED' => l10n.errorUgcBudgetExceeded,
    'BRIEF_REQUIRED' => l10n.errorBriefRequired,
    'SHORTLIST_INVALID' => l10n.errorShortlistInvalid,
    'SHORTLIST_ALREADY_COMPLETE' => l10n.errorShortlistAlreadyComplete,
    'NOT_ENOUGH_CREATORS' ||
    'NO_ELIGIBLE_CREATOR' => l10n.errorNotEnoughCreators,
    'OFFER_NOT_OPEN' => l10n.errorOfferNotOpen,
    'OFFER_EXPIRED' => l10n.errorOfferExpired,
    'NOT_DELIVERABLE' => l10n.errorNotDeliverable,
    'DRAFT_AFTER_FINAL' => l10n.errorDraftAfterFinal,
    'DRAFT_NOT_APPROVED' => l10n.errorDraftNotApproved,
    'DELIVERABLE_NOT_OPEN' => l10n.errorDeliverableNotOpen,
    'RAW_NOT_REVIEWED' => l10n.errorRawNotReviewed,
    'PRODUCT_NOT_RECEIVED' => l10n.errorProductNotReceived,
    'JOB_NOT_OPEN' => l10n.errorJobNotOpen,
    'JOB_NOT_EDITABLE' => l10n.errorJobNotEditable,
    'JOB_NOT_HIRING' => l10n.errorJobNotHiring,
    'ALREADY_APPLIED' => l10n.errorAlreadyApplied,
    'APPLICATION_NOT_OPEN' => l10n.errorApplicationNotOpen,
    'ROLE_MISMATCH' => l10n.errorRoleMismatch,
    'GIG_NOT_AVAILABLE' => l10n.errorGigNotAvailable,
    'GIG_ARCHIVED' => l10n.errorGigArchived,
    'QUOTE_EXPIRED' => l10n.errorQuoteExpired,
    'QUOTE_NOT_OFFERED' => l10n.errorQuoteNotOffered,
    'ALREADY_IN_AGENCY' => l10n.errorAlreadyInAgency,
    'ALREADY_INVITED' => l10n.errorAlreadyInvited,
    'AGENCY_SHARES_INVALID' => l10n.errorAgencySharesInvalid,
    'AGENCY_MEMBER_NOT_PAYABLE' => l10n.errorAgencyMemberNotPayable,
    'AGENCY_OWNER_CANNOT_LEAVE' => l10n.errorAgencyOwnerCannotLeave,
    'CERTIFICATION_LIMIT_REACHED' => l10n.errorCertificationLimitReached,
    'CASE_STUDY_LIMIT_REACHED' => l10n.errorCaseStudyLimitReached,
    'FAVORITE_LIMIT_REACHED' => l10n.errorFavoriteLimitReached,
    'LIST_LIMIT_REACHED' => l10n.errorListLimitReached,
    'LIST_NAME_TAKEN' => l10n.errorListNameTaken,
    'LIST_FULL' => l10n.errorListFull,
    'LIST_NAME_REQUIRED' => l10n.errorListNameRequired,
    'PROJECT_FILE_NAME_TAKEN' => l10n.errorProjectFileNameTaken,
    'PROJECT_FILE_LIMIT_REACHED' => l10n.errorProjectFileLimitReached,
    'PROJECT_FILE_VERSION_LIMIT_REACHED' =>
      l10n.errorProjectFileVersionLimitReached,
    'TIMECODE_NOT_APPLICABLE' => l10n.errorTimecodeNotApplicable,
    'COMMENT_LIMIT_REACHED' => l10n.errorCommentLimitReached,
    'FOREIGN_STORAGE_KEY' => l10n.errorForeignStorageKey,
    'CONTRACT_ALREADY_EXISTS' => l10n.errorContractAlreadyExists,
    'CONTRACT_ALREADY_SIGNED' => l10n.errorContractAlreadySigned,
    'INVALID_CONTRACT_STATE' => l10n.errorInvalidContractState,
    'CONTRACT_TAMPERED' => l10n.errorContractTampered,
    'ACCEPTANCE_REQUIRED' => l10n.errorAcceptanceRequired,
    'CREATOR_NOT_IN_TEAM' => l10n.errorCreatorNotInTeam,
    'USAGE_DURATION_REQUIRED' => l10n.errorUsageDurationRequired,
    'DUPLICATE_TERRITORY' => l10n.errorDuplicateTerritory,
    'MEETING_IN_THE_PAST' => l10n.errorMeetingInThePast,
    'MEETING_TOO_FAR' => l10n.errorMeetingTooFar,
    'ATTENDEE_NOT_IN_TEAM' => l10n.errorAttendeeNotInTeam,
    'MEETING_NEEDS_GUESTS' => l10n.errorMeetingNeedsGuests,
    'MEETING_CANCELLED' => l10n.errorMeetingCancelled,
    'MEETING_LIMIT_REACHED' => l10n.errorMeetingLimitReached,
    'LAST_VERSION' => l10n.errorLastVersion,
    'PAGE_NOT_APPLICABLE' => l10n.errorPageNotApplicable,
    'PIN_NOT_APPLICABLE' => l10n.errorPinNotApplicable,
    'PIN_INCOMPLETE' => l10n.errorPinIncomplete,
    'ONE_POSITION_ONLY' => l10n.errorOnePositionOnly,
    'TEMPLATE_UNKNOWN_VARIABLE' => l10n.errorTemplateUnknownVariable,
    'TEMPLATE_ALREADY_EXISTS' => l10n.errorTemplateAlreadyExists,
    'CONTENT_ALREADY_EXISTS' => l10n.errorContentAlreadyExists,
    'SUPPORT_TICKET_CLOSED' => l10n.errorSupportTicketClosed,
    'SUPPORT_TICKET_LIMIT_REACHED' => l10n.errorSupportTicketLimit,
    'SUPPORT_TICKET_FULL' => l10n.errorSupportTicketFull,
    'PROMO_CODE_NOT_FOUND' => l10n.errorPromoCodeNotFound,
    'PROMO_CODE_NOT_AVAILABLE' => l10n.errorPromoCodeNotAvailable,
    'PROMO_CODE_ALREADY_USED' => l10n.errorPromoCodeUsed,
    'PROMO_CODE_EXHAUSTED' => l10n.errorPromoCodeExhausted,
    'PROMO_CODE_TAKEN' => l10n.errorPromoCodeTaken,
    'PROMO_WINDOW_INVALID' => l10n.errorPromoWindowInvalid,
    'REFERRAL_CODE_NOT_FOUND' => l10n.errorReferralCodeNotFound,
    'REFERRAL_OWN_CODE' => l10n.errorReferralOwnCode,
    'REFERRAL_ALREADY_APPLIED' => l10n.errorReferralAlreadyApplied,
    'REFERRAL_TOO_LATE' => l10n.errorReferralTooLate,
    'PRODUCTION_TYPE_NAME_TAKEN' => l10n.errorProductionTypeNameTaken,
    'PRODUCTION_TYPE_CAMPAIGN_FIXED' => l10n.errorProductionTypeCampaignFixed,
    'PRODUCTION_TYPE_CAMPAIGN_MODE' => l10n.errorProductionTypeCampaignMode,
    'PRODUCTION_TYPE_NEEDS_REQUIRED_ROLE' =>
      l10n.errorProductionTypeNeedsRequiredRole,
    'DUPLICATE_ROLE' => l10n.errorDuplicateRole,
    'CAMPAIGN_SIZE_RANGE_INVALID' => l10n.errorCampaignSizeRangeInvalid,
    'CAMPAIGN_SIZE_OVERLAP' => l10n.errorCampaignSizeOverlap,
    'ADMIN_SCOPE_FORBIDDEN' => l10n.errorAdminScopeForbidden,
    'ADMIN_TARGET_FORBIDDEN' => l10n.errorAdminTargetForbidden,
    'CANNOT_SUSPEND_SELF' => l10n.errorCannotSuspendSelf,
    'CANNOT_CHANGE_OWN_ROLE' => l10n.errorCannotChangeOwnRole,
    'NOT_AN_ADMINISTRATOR' => l10n.errorNotAnAdministrator,
    'LAST_SUPER_ADMIN' => l10n.errorLastSuperAdmin,
    'USER_ALREADY_SUSPENDED' => l10n.errorUserAlreadySuspended,
    'USER_NOT_SUSPENDED' => l10n.errorUserNotSuspended,
    'USER_DELETED' => l10n.errorUserDeleted,
    'USER_NOT_ACTIVE' => l10n.errorUserNotActive,
    'MEDIATION_NEEDS_BOOKING' => l10n.errorMediationNeedsBooking,
    'MEDIATION_ALREADY_OPEN' => l10n.errorMediationAlreadyOpen,
    'SUPPORT_FORBIDDEN' => l10n.errorSupportForbidden,
    'INVOICING_NOT_CONFIGURED' => l10n.errorInvoicingNotConfigured,
    'WITHHOLDING_NOT_CONFIGURED' => l10n.errorWithholdingNotConfigured,
    'WITHHOLDING_NEEDS_INVOICING' => l10n.errorWithholdingNeedsInvoicing,
    'PROJECT_CLOSED' => l10n.errorProjectClosed,
    'MILESTONE_LOCKED' => l10n.errorMilestoneLocked,
    'INVALID_MILESTONE_STATE' => l10n.errorInvalidMilestoneState,
    'PROJECT_FORBIDDEN' => l10n.errorProjectForbidden,
    'ASSIGNEE_NOT_IN_TEAM' => l10n.errorAssigneeNotInTeam,
    'MILESTONE_LIMIT_REACHED' => l10n.errorMilestoneLimitReached,
    'TASK_LIMIT_REACHED' => l10n.errorTaskLimitReached,
    'REVIEW_ALREADY_REPLIED' => l10n.errorReviewAlreadyReplied,
    'TESTIMONIAL_CONSENT_REQUIRED' => l10n.errTestimonialConsent,
    'TESTIMONIAL_PHOTO_INVALID' => l10n.errTestimonialPhoto,
    'CURRENCY_NOT_SUPPORTED' => l10n.errorCurrencyNotSupported,
    'AMOUNT_PRECISION_INVALID' => l10n.errorAmountPrecisionInvalid,
    'STRIPE_ACCOUNT_NOT_READY' => l10n.errorStripeAccountNotReady,
    'BANK_ACCOUNT_INVALID' => l10n.errorBankAccountInvalid,
    'BANK_ACCOUNT_REQUIRED' => l10n.errorBankAccountRequired,
    'WITHDRAWAL_BELOW_MINIMUM' => l10n.errorWithdrawalBelowMinimum,
    'INSUFFICIENT_BALANCE' => l10n.errorInsufficientBalance,
    'WITHDRAWAL_ALREADY_OPEN' => l10n.errorWithdrawalAlreadyOpen,
    'WITHDRAWAL_NOT_OPEN' => l10n.errorWithdrawalNotOpen,
    'CREATOR_NOT_IN_BOOKING' => l10n.errorCreatorNotInBooking,
    'RETAINER_START_IN_THE_PAST' => l10n.errorRetainerStartInThePast,
    'RETAINER_END_INVALID' => l10n.errorRetainerEndInvalid,
    'RETAINER_NOT_ENDABLE' => l10n.errorRetainerNotEndable,
    'RETAINER_NOT_PROPOSED' => l10n.errorRetainerNotProposed,
    'PLAN_CODE_TAKEN' => l10n.errorPlanCodeTaken,
    'PLAN_NOT_AVAILABLE' => l10n.errorPlanNotAvailable,
    'SUBSCRIPTION_ACTIVE' => l10n.errorSubscriptionActive,
    'SUBSCRIPTION_ALREADY_RENEWED' => l10n.errorSubscriptionAlreadyRenewed,
    'ACCOUNT_MANAGER_NOT_MEMBER' => l10n.errorAccountManagerNotMember,
    'INVALID_PASSWORD' => l10n.errorInvalidPassword,
    'NOTHING_IN_ESCROW' => l10n.errorNothingInEscrow,
    'REFUND_EXCEEDS_BALANCE' => l10n.errorRefundExceedsBalance,
    'REFUND_FAILED' => l10n.errorRefundFailed,
    'PAYMENT_NOT_REFUNDABLE' => l10n.errorPaymentNotRefundable,
    'PAYMENT_REFUNDED' => l10n.errorPaymentRefunded,
    'DISPUTE_RESOLVED' => l10n.errorDisputeResolved,
    'DISPUTE_UNDER_REVIEW' => l10n.errorDisputeUnderReview,
    'REPORT_ALREADY_RESOLVED' => l10n.errorReportAlreadyResolved,
    'CONTENT_REMOVED' => l10n.errorContentRemoved,
    'UGC_CREATOR_REFUNDED' => l10n.errorUgcCreatorRefunded,
    'ALREADY_REMOVED' => l10n.errorAlreadyRemoved,
    'INVALID_ARGUMENT' => l10n.errorInvalidArgument,
    'ADDRESS_MISSING' => l10n.errorAddressMissing,
    'SHIPPING_CLOSED' => l10n.errorShippingClosed,
    'SHIPPING_NOT_AVAILABLE' => l10n.errorShippingNotAvailable,
    'NO_SHIPPING_REQUIRED' => l10n.errorNoShippingRequired,
    'INCONSISTENT_METRICS' => l10n.errorInconsistentMetrics,
    'CONTENT_NOT_PUBLISHED' => l10n.errorContentNotPublished,
    'INVALID_AUDIENCE' ||
    'UNKNOWN_TAG' ||
    'UNKNOWN_CATEGORY' => l10n.errorUgcProfileInvalid,
    'FILE_NOT_SCANNED' => l10n.errorFileNotScanned,
    'FILE_INFECTED' || 'FILE_REJECTED' => l10n.errorFileRejected,
    'RATE_LIMITED' => l10n.errorRateLimited,
    'VALIDATION_FAILED' => l10n.errorValidation,
    'ACCESS_DENIED' => l10n.errorForbidden,
    'RESOURCE_NOT_FOUND' => l10n.errorNotFound,
    'CONCURRENT_MODIFICATION' ||
    'ILLEGAL_STATE_TRANSITION' => l10n.errorConflict,
    _ => null,
  };
  if (byCode != null) return byCode;

  final status = failure.status ?? 0;
  if (status == 429) return l10n.errorRateLimited;
  if (status == 401) return l10n.errorSessionExpired;
  if (status == 403) return l10n.errorForbidden;
  if (status == 404) return l10n.errorNotFound;
  if (status == 409) return l10n.errorConflict;
  if (status == 400 || status == 422) return l10n.errorValidation;
  if (status >= 500) return l10n.errorServer;
  return l10n.errorUnexpected;
}

/// Message localisé d'une erreur de champ renvoyée par le serveur.
///
/// Le serveur répond en anglais (messages Bean Validation) : on reconnaît les
/// règles connues, sinon on affiche un message générique plutôt que le texte
/// brut.
String fieldViolationMessage(AppLocalizations l10n, FieldViolation violation) {
  final message = violation.message.toLowerCase();
  if (message.contains('must not be blank') ||
      message.contains('must not be null') ||
      message.contains('is required')) {
    return l10n.fieldRequired;
  }
  if (message.contains('well-formed e-mail') ||
      message.contains('well-formed email')) {
    return l10n.fieldEmailInvalid;
  }
  if (message.contains('at least one letter and one digit')) {
    return l10n.fieldPasswordRule;
  }
  if (message.contains('valid phone number')) {
    return l10n.fieldPhoneInvalid;
  }
  if (message.contains('size must be between') ||
      message.contains('is limited to')) {
    return l10n.fieldTooLong;
  }
  return l10n.fieldInvalid;
}

/// Message d'un échec d'envoi de fichier : erreur de transfert
/// ([UploadFailure]) ou erreur d'API ([ApiFailure]).
String uploadErrorMessage(AppLocalizations l10n, Object error) {
  if (error is ApiFailure) return failureMessage(l10n, error);
  if (error is UploadFailure) {
    return switch (error.reason) {
      UploadFailureReason.unsupportedType => l10n.uploadErrorUnsupported,
      UploadFailureReason.tooLarge => l10n.uploadErrorTooLarge,
      UploadFailureReason.empty => l10n.uploadErrorEmpty,
      UploadFailureReason.rejected => l10n.uploadErrorRejected,
      UploadFailureReason.failed ||
      UploadFailureReason.cancelled => l10n.uploadErrorFailed,
    };
  }
  return l10n.errorUnexpected;
}
