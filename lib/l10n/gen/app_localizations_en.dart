// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'YouGC';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonLoading => 'Loading';

  @override
  String get commonClose => 'Close';

  @override
  String get commonBack => 'Back';

  @override
  String get commonShowPassword => 'Show password';

  @override
  String get commonHidePassword => 'Hide password';

  @override
  String get errorTitle => 'Something went wrong';

  @override
  String get errorGenericMessage =>
      'Unable to load the data. Check your connection and try again.';

  @override
  String get errorNetwork =>
      'Cannot reach the server. Check your network and try again.';

  @override
  String get errorTimeout =>
      'The server is taking too long to respond. Try again in a moment.';

  @override
  String get errorServer =>
      'The service is temporarily unavailable. Try again later.';

  @override
  String get errorUnexpected => 'An unexpected error occurred. Try again.';

  @override
  String get errorRateLimited =>
      'Too many attempts. Wait a moment before trying again.';

  @override
  String get errorForbidden => 'You are not allowed to perform this action.';

  @override
  String get errorNotFound => 'Item not found.';

  @override
  String get errorConflict =>
      'This action is no longer possible in the current state. Refresh and try again.';

  @override
  String get errorValidation =>
      'Some fields are invalid. Fix them and try again.';

  @override
  String get errorSessionExpired => 'Your session has expired. Sign in again.';

  @override
  String get authInvalidCredentials => 'Incorrect e-mail address or password.';

  @override
  String get authEmailNotVerified => 'Your e-mail address is not verified yet.';

  @override
  String get authAccountLocked =>
      'Account locked after too many failed attempts. Try again in a few minutes.';

  @override
  String get authAccountInactive => 'This account is disabled.';

  @override
  String get authAccountErased => 'This account has been deleted.';

  @override
  String get authEmailTaken =>
      'An account already exists with this e-mail address.';

  @override
  String get authInvalidToken =>
      'This link is no longer valid. Request a new one.';

  @override
  String get authRoleUnsupported =>
      'This account type is not supported by the app.';

  @override
  String get fieldRequired => 'This field is required.';

  @override
  String get fieldInvalid => 'Invalid value.';

  @override
  String get fieldTooLong => 'Text too long.';

  @override
  String get fieldEmailInvalid => 'Invalid e-mail address.';

  @override
  String get fieldPasswordRule =>
      '8 to 72 characters, with at least one letter and one digit.';

  @override
  String get fieldPasswordMismatch => 'The passwords do not match.';

  @override
  String get fieldPhoneInvalid => 'Invalid phone number.';

  @override
  String get fieldEmail => 'E-mail address';

  @override
  String get fieldPassword => 'Password';

  @override
  String get fieldNewPassword => 'New password';

  @override
  String get fieldConfirmPassword => 'Confirm password';

  @override
  String get fieldFirstName => 'First name';

  @override
  String get fieldLastName => 'Last name';

  @override
  String get fieldPhone => 'Phone';

  @override
  String get fieldCompanyName => 'Company name';

  @override
  String get fieldDisplayName => 'Display name';

  @override
  String get fieldPrimaryRole => 'Main profession';

  @override
  String get fieldVerifyToken => 'Verification code';

  @override
  String fieldOptional(String label) {
    return '$label (optional)';
  }

  @override
  String get splashRestoring => 'Opening your session';

  @override
  String get loginTitle => 'Sign in';

  @override
  String get loginSubtitle => 'Pick up your productions and campaigns.';

  @override
  String get loginSubmit => 'Sign in';

  @override
  String get loginForgot => 'Forgot your password?';

  @override
  String get loginNoAccount => 'No account yet?';

  @override
  String get loginCreateAccount => 'Create an account';

  @override
  String get loginVerifyCta => 'Verify my e-mail address';

  @override
  String get registerTitle => 'Create an account';

  @override
  String get registerRoleQuestion => 'You are…';

  @override
  String get registerSubmit => 'Create my account';

  @override
  String get registerHaveAccount => 'Already have an account?';

  @override
  String get registerSignIn => 'Sign in';

  @override
  String get registerBrand => 'A brand';

  @override
  String get registerBrandHint => 'I order productions and campaigns.';

  @override
  String get registerCreator => 'A creator';

  @override
  String get registerCreatorHint => 'I offer my services and deliver content.';

  @override
  String get creativeRolePhotographer => 'Photographer';

  @override
  String get creativeRoleVideographer => 'Videographer';

  @override
  String get creativeRoleModel => 'Model';

  @override
  String get creativeRoleMua => 'Makeup artist';

  @override
  String get creativeRoleStylist => 'Stylist';

  @override
  String get creativeRoleDa => 'Art director';

  @override
  String get creativeRoleAudio => 'Sound engineer';

  @override
  String get creativeRoleEditor => 'Editor';

  @override
  String get creativeRoleProducer => 'Producer';

  @override
  String get creativeRoleUgcCreator => 'UGC creator';

  @override
  String get creativeRoleStudio => 'Studio';

  @override
  String get creativeRoleMarketingStrategist => 'Marketing strategist';

  @override
  String get creativeRoleCommunityManager => 'Community manager';

  @override
  String get creativeRoleCopywriter => 'Copywriter';

  @override
  String get creativeRoleGraphicDesigner => 'Graphic designer';

  @override
  String get creativeRoleMotionDesigner => 'Motion designer';

  @override
  String get creativeRoleSeoSpecialist => 'SEO specialist';

  @override
  String get creativeRolePaidAds => 'Paid ads specialist';

  @override
  String get creativeRolePrInfluence => 'PR and influence';

  @override
  String get creativeRoleUnknown => 'Other';

  @override
  String get verifyTitle => 'Verify your e-mail address';

  @override
  String verifySentTo(String email) {
    return 'We sent a confirmation link to $email.';
  }

  @override
  String get verifySentGeneric =>
      'Open the link you received by e-mail or paste the code below.';

  @override
  String get verifySubmit => 'Confirm';

  @override
  String get verifyChecking => 'Verifying';

  @override
  String get verifyResend => 'Resend the e-mail';

  @override
  String get verifyResent =>
      'If an account matches, a new e-mail has just been sent.';

  @override
  String get verifyDone => 'E-mail address confirmed. You can now sign in.';

  @override
  String get verifyGoLogin => 'Go to sign in';

  @override
  String get forgotTitle => 'Forgot your password';

  @override
  String get forgotBody =>
      'Enter your e-mail address: if an account exists, you will receive a reset link.';

  @override
  String get forgotSubmit => 'Send the link';

  @override
  String get forgotSent =>
      'If an account exists for this address, an e-mail has just been sent.';

  @override
  String get resetTitle => 'New password';

  @override
  String get resetSubmit => 'Save';

  @override
  String get resetDone => 'Password changed. Sign in again with the new one.';

  @override
  String get resetMissingToken =>
      'Invalid or incomplete link. Request a new one.';

  @override
  String get navHome => 'Home';

  @override
  String get navSettings => 'Settings';

  @override
  String get homeBrandTitle => 'Brand space';

  @override
  String get homeBrandBody =>
      'Your briefs, bookings and campaigns will appear here.';

  @override
  String get homeCreatorTitle => 'Creator space';

  @override
  String get homeCreatorBody =>
      'Your invitations, missions and payments will appear here.';

  @override
  String get homeAdminTitle => 'Administration';

  @override
  String get creatorPendingTitle => 'Profile under review';

  @override
  String get creatorPendingBody =>
      'Our team is reviewing your profile. You will be notified as soon as it is approved.';

  @override
  String get creatorRejectedTitle => 'Profile rejected';

  @override
  String get creatorRejectedBody =>
      'Your profile was not approved. Update it or contact support.';

  @override
  String get creatorRefresh => 'Refresh';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsAccount => 'Account';

  @override
  String get settingsSignOut => 'Sign out';

  @override
  String get userTypeBrand => 'Brand';

  @override
  String get userTypeCreator => 'Creator';

  @override
  String get userTypeAdmin => 'Administrator';

  @override
  String get emptyTitle => 'Nothing to show yet';

  @override
  String get offlineTitle => 'You are offline';

  @override
  String get offlineMessage =>
      'The last known data is shown read-only. Reconnect to continue.';

  @override
  String get homePlaceholderTitle => 'Welcome to YouGC';

  @override
  String get homePlaceholderBody =>
      'The app foundation is in place. Screens arrive in the next phases.';

  @override
  String homePlaceholderEnvironment(String environment) {
    return 'Environment: $environment';
  }

  @override
  String statusIconLabel(String label) {
    return 'Status: $label';
  }

  @override
  String get commonSave => 'Save';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonSaved => 'Changes saved.';

  @override
  String get commonAnyOption => 'Any';

  @override
  String get commonNone => 'None';

  @override
  String get commonOpen => 'Open';

  @override
  String get navCreators => 'Creators';

  @override
  String get navCatalog => 'Catalog';

  @override
  String get navProfile => 'Profile';

  @override
  String get fieldIndustry => 'Industry';

  @override
  String get fieldWebsite => 'Website';

  @override
  String get fieldDescription => 'Description';

  @override
  String get fieldLogoUrl => 'Logo address (URL)';

  @override
  String get fieldLocation => 'Location';

  @override
  String get fieldDefaultBudget => 'Default budget';

  @override
  String get fieldCurrency => 'Currency (TND or EUR)';

  @override
  String get fieldUsername => 'Username';

  @override
  String get fieldUsernameHelp => '3 to 30 characters: letters, digits, _ or .';

  @override
  String get fieldBio => 'About you';

  @override
  String get fieldSecondaryRoles => 'Other professions';

  @override
  String get fieldCountry => 'Country (2-letter code)';

  @override
  String get fieldBudgetTier => 'Rate tier';

  @override
  String get fieldRateMin => 'Minimum rate';

  @override
  String get fieldRateMax => 'Maximum rate';

  @override
  String get fieldAvailable => 'Available for new missions';

  @override
  String get fieldPortfolioUrl => 'External website or portfolio';

  @override
  String get fieldExperienceYears => 'Years of experience';

  @override
  String get fieldNumberInvalid => 'Invalid number (3 decimals at most).';

  @override
  String get fieldRateOrder => 'The minimum is above the maximum.';

  @override
  String get fieldUrlInvalid => 'Invalid web address (http or https).';

  @override
  String get fieldCountryInvalid => '2-letter country code.';

  @override
  String get fieldCurrencyInvalid => 'Accepted currencies: TND or EUR.';

  @override
  String get fieldUsernameInvalid =>
      '3 to 30 characters: letters, digits, _ or .';

  @override
  String get fieldExperienceInvalid => 'A number between 0 and 80.';

  @override
  String get profileUsernameTaken => 'This username is already taken.';

  @override
  String get budgetTierBudgetFriendly => 'Budget-friendly';

  @override
  String get budgetTierStandard => 'Standard';

  @override
  String get budgetTierPremium => 'Premium';

  @override
  String get budgetTierUnknown => 'Other';

  @override
  String get creatorTierNano => 'Nano';

  @override
  String get creatorTierMicro => 'Micro';

  @override
  String get creatorTierMid => 'Mid';

  @override
  String get creatorTierMacro => 'Macro';

  @override
  String get creatorTierCeleb => 'Celebrity';

  @override
  String get creatorTierUnknown => 'Other';

  @override
  String get verificationVerified => 'Profile verified';

  @override
  String get verificationPending => 'Pending review';

  @override
  String get verificationRejected => 'Profile rejected';

  @override
  String get verificationUnknown => 'Unknown status';

  @override
  String get availabilityKindAvailable => 'Available';

  @override
  String get availabilityKindBlocked => 'Unavailable';

  @override
  String get availabilityKindUnknown => 'Other';

  @override
  String get reportReasonSpam => 'Spam';

  @override
  String get reportReasonHarassment => 'Harassment';

  @override
  String get reportReasonInappropriate => 'Inappropriate content';

  @override
  String get reportReasonIllegal => 'Illegal content';

  @override
  String get reportReasonOther => 'Other';

  @override
  String get reportReasonUnknown => 'Other';

  @override
  String get brandProfileTitle => 'Brand profile';

  @override
  String get brandProfileCompanyHint =>
      'This information helps creators get to know you.';

  @override
  String get creatorProfileTitle => 'My profile';

  @override
  String get creatorProfileEditTitle => 'Edit my profile';

  @override
  String get creatorProfileRates => 'Rates';

  @override
  String get creatorProfileNoRates => 'Rates not provided';

  @override
  String get creatorProfileLinksPortfolio => 'Portfolio';

  @override
  String get creatorProfileLinksPortfolioHint =>
      'Photos and videos brands can see';

  @override
  String get creatorProfileLinksAvailability => 'Availability';

  @override
  String get creatorProfileLinksAvailabilityHint =>
      'Free or unavailable periods';

  @override
  String get creatorProfileIncomplete =>
      'Complete your profile and portfolio to get approved.';

  @override
  String get portfolioTitle => 'Portfolio';

  @override
  String get portfolioAdd => 'Add photos or videos';

  @override
  String get portfolioEmpty => 'Your portfolio is empty';

  @override
  String get portfolioEmptyHint =>
      'Add photos and videos: brands see them on your profile.';

  @override
  String portfolioCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String portfolioUploadingName(String name) {
    return 'Uploading $name';
  }

  @override
  String get portfolioQueued => 'Waiting';

  @override
  String get portfolioCancelUpload => 'Cancel upload';

  @override
  String get portfolioRetryUpload => 'Retry upload';

  @override
  String get portfolioDismiss => 'Dismiss';

  @override
  String get portfolioDeleteTitle => 'Delete this item?';

  @override
  String get portfolioDeleteBody =>
      'It will disappear from your public profile.';

  @override
  String portfolioDeleteItem(String title) {
    return 'Delete $title';
  }

  @override
  String get portfolioUntitled => 'Untitled';

  @override
  String get uploadErrorUnsupported =>
      'Unsupported format. Use JPEG, PNG, WebP, GIF, MP4, MOV or WebM.';

  @override
  String get uploadErrorTooLarge =>
      'File too large: 15 MB maximum for an image, 500 MB for a video.';

  @override
  String get uploadErrorEmpty => 'The file is empty.';

  @override
  String get uploadErrorRejected =>
      'The storage refused the upload (expired link?). Try again.';

  @override
  String get uploadErrorFailed => 'The upload failed. Try again.';

  @override
  String get errorPortfolioFull =>
      'Your portfolio is full: delete an item to add another.';

  @override
  String get errorFileTooLarge => 'File too large.';

  @override
  String get errorUnsupportedMedia => 'Unsupported file format.';

  @override
  String get errorUploadNotFound =>
      'The file did not reach the storage. Try again.';

  @override
  String get errorPortfolioItemExists =>
      'This file is already in your portfolio.';

  @override
  String get availabilityTitle => 'Availability';

  @override
  String get availabilityHelp =>
      'Add your free or unavailable periods: brands can filter on these dates.';

  @override
  String get availabilityAddPeriod => 'Add a period';

  @override
  String get availabilityEmpty => 'No period yet';

  @override
  String availabilityRange(String start, String end) {
    return '$start → $end';
  }

  @override
  String availabilityRemove(String range) {
    return 'Remove the period $range';
  }

  @override
  String get availabilityLimit => '100 periods at most.';

  @override
  String get availabilityPickKind => 'Period type';

  @override
  String get catalogTitle => 'Catalog';

  @override
  String get catalogTabProductions => 'Productions';

  @override
  String get catalogTabRates => 'Rates';

  @override
  String get catalogEmpty => 'The catalog is empty.';

  @override
  String get catalogCampaignBadge => 'Campaign';

  @override
  String get catalogComplexity => 'Complexity';

  @override
  String get catalogModes => 'Booking modes';

  @override
  String get catalogTeam => 'Typical team';

  @override
  String catalogRoleRequired(String role, int count) {
    return '$role × $count (required)';
  }

  @override
  String catalogRoleOptional(String role, int count) {
    return '$role × $count';
  }

  @override
  String get catalogCampaignSizes => 'Campaign sizes';

  @override
  String catalogSizeBudget(String range) {
    return 'Budget: $range';
  }

  @override
  String catalogSizePhotos(int min, int max) {
    return '$min to $max photos';
  }

  @override
  String catalogSizeVideos(int min, int max) {
    return '$min to $max videos';
  }

  @override
  String get catalogRateRanges => 'Rate ranges by profession';

  @override
  String get catalogRateHint => 'Indicative rates for each tier.';

  @override
  String get productionCategoryPhoto => 'Photo';

  @override
  String get productionCategoryVideo => 'Video';

  @override
  String get productionCategoryPodcast => 'Podcast and interview';

  @override
  String get productionCategoryUgc => 'UGC content';

  @override
  String get productionCategoryEvent => 'Event';

  @override
  String get productionCategoryCampaign => 'Campaign';

  @override
  String get productionCategoryUnknown => 'Other';

  @override
  String get complexitySimple => 'Simple';

  @override
  String get complexityStandard => 'Standard';

  @override
  String get complexityAdvanced => 'Advanced';

  @override
  String get complexityUnknown => 'Other';

  @override
  String get bookingModeBuild => 'Build my team';

  @override
  String get bookingModeSuggest => 'Suggested teams';

  @override
  String get bookingModeCurated => 'Tailor-made';

  @override
  String get bookingModeUnknown => 'Other';

  @override
  String get campaignSizeS => 'Small (S)';

  @override
  String get campaignSizeM => 'Medium (M)';

  @override
  String get campaignSizeL => 'Large (L)';

  @override
  String get campaignSizeUnknown => 'Other';

  @override
  String get creatorsTitle => 'Creators';

  @override
  String get creatorsSearchHint => 'Search a name, a city…';

  @override
  String get creatorsFilters => 'Filters';

  @override
  String creatorsFiltersActive(int count) {
    return 'Filters ($count)';
  }

  @override
  String get creatorsFiltersTitle => 'Filter creators';

  @override
  String get creatorsFiltersApply => 'Apply';

  @override
  String get creatorsFiltersReset => 'Reset';

  @override
  String get creatorsFilterRole => 'Profession';

  @override
  String get creatorsFilterTier => 'Rate tier';

  @override
  String get creatorsFilterCountry => 'Country (ISO code, e.g. FR)';

  @override
  String get creatorsFilterRateMin => 'Min. rate';

  @override
  String get creatorsFilterRateMax => 'Max. rate';

  @override
  String get creatorsFilterAvailableOnly => 'Available only';

  @override
  String get creatorsFilterDates => 'Available over a period';

  @override
  String get creatorsFilterDatesPick => 'Pick dates';

  @override
  String get creatorsFilterDatesClear => 'Clear dates';

  @override
  String get creatorsSort => 'Sort by';

  @override
  String get creatorsSortBestRated => 'Best rated';

  @override
  String get creatorsSortRateAscending => 'Rate, low to high';

  @override
  String get creatorsSortRateDescending => 'Rate, high to low';

  @override
  String get creatorsSortExperience => 'Experience';

  @override
  String creatorsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count creators',
      one: '1 creator',
      zero: 'No creators',
    );
    return '$_temp0';
  }

  @override
  String get creatorsEmptyTitle => 'No creator matches';

  @override
  String get creatorsEmptyHint => 'Widen your criteria or reset the filters.';

  @override
  String get creatorsLoadMoreError => 'Unable to load more.';

  @override
  String get creatorsAvailable => 'Available';

  @override
  String get creatorsUnavailable => 'Unavailable';

  @override
  String get creatorsNoRating => 'No reviews yet';

  @override
  String creatorsRatingValue(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviews',
      one: '1 review',
    );
    return '$rating ($_temp0)';
  }

  @override
  String creatorsRatingSemantics(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviews',
      one: '1 review',
    );
    return 'Rated $rating out of 5, $_temp0';
  }

  @override
  String get creatorPublicTitle => 'Creator profile';

  @override
  String get creatorPublicAbout => 'About';

  @override
  String creatorPublicExperience(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years years of experience',
      one: '1 year of experience',
      zero: 'Less than a year of experience',
    );
    return '$_temp0';
  }

  @override
  String get creatorPublicSecondaryRoles => 'Other professions';

  @override
  String get creatorPublicPortfolio => 'Portfolio';

  @override
  String get creatorPublicPortfolioEmpty => 'No media yet.';

  @override
  String get creatorPublicWebsite => 'External site';

  @override
  String get creatorPublicNotFound =>
      'This profile cannot be found or is not approved yet.';

  @override
  String get mediaPlayVideo => 'Play the video';

  @override
  String mediaOpenImage(String title) {
    return 'Enlarge the image $title';
  }

  @override
  String get mediaClose => 'Close the media';

  @override
  String get mediaVideoError => 'Unable to play this video.';

  @override
  String get reportAction => 'Report';

  @override
  String get reportTitle => 'Report this content';

  @override
  String get reportReason => 'Reason';

  @override
  String get reportDetails => 'Details (optional)';

  @override
  String get reportSend => 'Send the report';

  @override
  String get reportSent => 'Thank you, your report was sent to moderation.';

  @override
  String get errorAlreadyReported => 'You have already reported this content.';

  @override
  String get errorOwnContent => 'You cannot report your own content.';

  @override
  String get settingsMyProfile => 'My profile';

  @override
  String get commonContinue => 'Continue';

  @override
  String get briefNewTitle => 'New production';

  @override
  String get briefEditTitle => 'My brief';

  @override
  String get briefExit => 'Leave';

  @override
  String get briefDraftSaved =>
      'Draft saved: you can resume it from the home screen.';

  @override
  String briefStepProgress(int current, int total) {
    return 'Question $current of $total';
  }

  @override
  String get briefSuggestions => 'Answer ideas';

  @override
  String get briefTypeTitle => 'Which type of production?';

  @override
  String get briefTypeHint =>
      'Pick from the catalog. This choice cannot be changed for this brief.';

  @override
  String get briefTypeEmpty => 'No production type is available.';

  @override
  String get briefObjectiveTitle => 'What is the goal?';

  @override
  String get briefObjectiveHint => 'Say what this production should achieve.';

  @override
  String get fieldBriefObjective => 'Goal';

  @override
  String get briefObjective1 => 'Launch a new product';

  @override
  String get briefObjective2 => 'Feed our social media';

  @override
  String get briefObjective3 => 'Illustrate a seasonal campaign';

  @override
  String get briefObjective4 => 'Enrich our e-commerce catalog';

  @override
  String get briefObjective5 => 'Build awareness';

  @override
  String get briefStyleTitle => 'Which visual style?';

  @override
  String get briefStyleHint => 'Mood, references, desired tone.';

  @override
  String get fieldBriefStyle => 'Style';

  @override
  String get briefStyle1 => 'Minimalist and clean';

  @override
  String get briefStyle2 => 'Lifestyle and natural';

  @override
  String get briefStyle3 => 'Luxury and elegant';

  @override
  String get briefStyle4 => 'Raw and authentic';

  @override
  String get briefStyle5 => 'Colorful and playful';

  @override
  String get briefLocationTitle => 'Where does the production take place?';

  @override
  String get briefLocationHint =>
      'City, studio, outdoors… We suggest your usual location.';

  @override
  String get fieldBriefLocation => 'Location';

  @override
  String get briefDatesTitle => 'When?';

  @override
  String get briefDatesHint =>
      'The desired period for the production. We suggest two weeks from now.';

  @override
  String briefDatesRange(String start, String end) {
    return 'From $start to $end';
  }

  @override
  String get briefDatesPick => 'Change the period';

  @override
  String get briefBudgetTitle => 'What budget?';

  @override
  String get briefBudgetHint =>
      'The total budget for the whole team. The tier guides the choice of creators.';

  @override
  String get briefCampaignSize => 'Campaign size';

  @override
  String get briefBudgetTier => 'Rate tier';

  @override
  String get fieldBudgetAmount => 'Total budget';

  @override
  String get briefRecapTitle => 'Summary';

  @override
  String get briefRecapType => 'Production';

  @override
  String get briefRecapObjective => 'Goal';

  @override
  String get briefRecapStyle => 'Style';

  @override
  String get briefRecapLocation => 'Location';

  @override
  String get briefRecapDates => 'Dates';

  @override
  String get briefRecapTier => 'Tier';

  @override
  String get briefRecapSize => 'Size';

  @override
  String get briefRecapBudget => 'Budget';

  @override
  String get briefRecapEdit => 'Edit';

  @override
  String get briefModeTitle => 'How should the team be put together?';

  @override
  String get briefModeBuildHint => 'You pick each creator.';

  @override
  String get briefModeSuggestHint => 'We suggest teams, one per tier.';

  @override
  String get briefModeCuratedHint =>
      'Our team prepares a tailor-made proposal.';

  @override
  String get briefSubmitSuggest => 'See the proposals';

  @override
  String get briefSubmitBuild => 'Build my team';

  @override
  String get briefSubmitCurated => 'Send the brief';

  @override
  String get briefFixTitle => 'To fix before continuing';

  @override
  String get briefFixAction => 'Fix';

  @override
  String get briefViolationDatesInconsistent =>
      'The end date must come after the start date.';

  @override
  String get briefViolationDateInPast =>
      'The start date cannot be in the past.';

  @override
  String get briefViolationBudgetTooLow =>
      'Budget too low for this production type and tier. Increase it or pick a cheaper tier.';

  @override
  String get briefViolationBudgetTooHigh =>
      'Budget too high for this campaign size: pick a larger size.';

  @override
  String get briefViolationModeNotAllowed =>
      'This booking mode is not available for this production type.';

  @override
  String get briefViolationSizeNotApplicable =>
      'The campaign size does not apply to this production type.';

  @override
  String get briefViolationTypeUnavailable =>
      'This production type is no longer available.';

  @override
  String get briefStatusDraft => 'Draft';

  @override
  String get briefStatusSubmitted => 'Sent';

  @override
  String get briefStatusMatched => 'Proposals ready';

  @override
  String get briefStatusBooked => 'Booked';

  @override
  String get briefStatusCancelled => 'Cancelled';

  @override
  String get briefStatusUnknown => 'Unknown status';

  @override
  String get errorBriefInvalid => 'The brief has answers to fix.';

  @override
  String get errorBriefNotEditable => 'This brief can no longer be edited.';

  @override
  String get errorBriefNotReady => 'This brief is not ready for this action.';

  @override
  String get errorBookingModeMismatch =>
      'This brief uses another booking mode.';

  @override
  String get errorProposalAlreadySelected =>
      'A proposal was already chosen for this brief.';

  @override
  String get errorProposalNotSelected => 'Choose this proposal first.';

  @override
  String get errorCreatorNotPayable =>
      'A creator of this team has not finished setting up payments: they cannot be invited.';

  @override
  String get errorCampaignTeamUnavailable =>
      'The team of this campaign cannot be put together right now.';

  @override
  String get errorTeamSize => 'A team has 1 to 8 creators.';

  @override
  String get errorDuplicateMember =>
      'This creator is already in the team for this role.';

  @override
  String get errorRoleNotOffered => 'This creator does not offer this role.';

  @override
  String get errorCreatorUnavailable =>
      'This creator is unavailable or not approved yet.';

  @override
  String get errorTeamInvalid => 'This team cannot be saved as it is.';

  @override
  String get errorOperationInProgress =>
      'This operation is already in progress: wait a moment, then try again.';

  @override
  String get proposalsTitle => 'Proposals';

  @override
  String proposalsBudget(String budget) {
    return 'Your budget: $budget';
  }

  @override
  String get proposalsAlreadyBooked =>
      'A proposal was chosen: the booking is created.';

  @override
  String get proposalsEmptyTitle => 'No team fits your budget and dates';

  @override
  String get proposalsEmptyHint =>
      'Not enough approved, available creators ready to be paid for this brief. Create a brief with a larger budget or wider dates.';

  @override
  String get proposalsEmptyCurated =>
      'Your tailor-made proposal is being prepared';

  @override
  String get proposalsEmptyCuratedHint =>
      'Our team is selecting the creators for your brief. Come back here to see it.';

  @override
  String get proposalsRefresh => 'Refresh';

  @override
  String get proposalChosen => 'Chosen';

  @override
  String get proposalRejected => 'Not selected';

  @override
  String get proposalTier => 'Tier';

  @override
  String get proposalTotal => 'Total price';

  @override
  String get proposalDescription => 'Description';

  @override
  String get proposalTeam => 'Team';

  @override
  String get proposalDeliverables => 'Deliverables';

  @override
  String get proposalChoose => 'Choose this team';

  @override
  String get proposalChooseCampaign => 'Choose this proposal';

  @override
  String get proposalConfirmTitle => 'Confirm this choice?';

  @override
  String get proposalConfirmBody =>
      'The creators will be invited and can accept or decline. No payment is requested now: it opens once everyone has accepted.';

  @override
  String proposalConfirmTotal(String total) {
    return 'Total price: $total';
  }

  @override
  String get proposalConfirm => 'Confirm';

  @override
  String get buildTitle => 'Build my team';

  @override
  String get buildBasket => 'My team';

  @override
  String get buildBasketEmpty => 'Add creators from the list.';

  @override
  String get buildBudget => 'Budget';

  @override
  String get buildTotal => 'Total';

  @override
  String get buildRemaining => 'Budget left';

  @override
  String get buildWithin => 'Within budget';

  @override
  String get buildOver => 'Over budget';

  @override
  String get buildSyncing => 'Updating the total…';

  @override
  String get buildAdded => 'In the team';

  @override
  String buildAddNamed(String name) {
    return 'Add $name';
  }

  @override
  String buildRemove(String name) {
    return 'Remove $name';
  }

  @override
  String get buildRolePick => 'For which role?';

  @override
  String get buildFull => 'Team full: 8 creators at most.';

  @override
  String get buildValidate => 'Validate my team';

  @override
  String buildBasketSummary(int count, String total) {
    return 'Team ($count) · $total';
  }

  @override
  String get buildOpenBasket => 'View the team';

  @override
  String get bookingTitle => 'Booking';

  @override
  String get bookingTotal => 'Total';

  @override
  String get bookingTeam => 'Team';

  @override
  String bookingAnswerBefore(String date) {
    return 'Answer before $date';
  }

  @override
  String get bookingStatusPending => 'Waiting for creators';

  @override
  String get bookingStatusConfirmed => 'Confirmed';

  @override
  String get bookingStatusInProgress => 'In production';

  @override
  String get bookingStatusDelivered => 'Delivered';

  @override
  String get bookingStatusCompleted => 'Completed';

  @override
  String get bookingStatusDisputed => 'In dispute';

  @override
  String get bookingStatusCancelled => 'Cancelled';

  @override
  String get bookingStatusUnknown => 'Unknown status';

  @override
  String get inviteStatusInvited => 'Invited';

  @override
  String get inviteStatusAccepted => 'Accepted';

  @override
  String get inviteStatusDeclined => 'Declined';

  @override
  String get inviteStatusExpired => 'Expired';

  @override
  String get inviteStatusUnknown => 'Unknown';

  @override
  String get brandHomeTitle => 'My productions';

  @override
  String get brandHomeNewProduction => 'New production';

  @override
  String get brandHomeEmpty => 'No production yet';

  @override
  String get brandHomeEmptyHint =>
      'Create your first brief: five questions, under two minutes.';

  @override
  String get brandHomeUntitledProduction => 'Production';

  @override
  String get brandHomeResume => 'Resume';

  @override
  String get brandHomeSeeProposals => 'See the proposals';

  @override
  String get brandHomeOpen => 'Open';

  @override
  String get brandHomeLoadMore => 'Show more';

  @override
  String get catalogStartBrief => 'Create a brief with this type';

  @override
  String get navBookings => 'Bookings';

  @override
  String get navMessages => 'Messages';

  @override
  String get navMissions => 'Missions';

  @override
  String get bookingsTitle => 'My bookings';

  @override
  String get missionsTitle => 'My missions';

  @override
  String get bookingsFilterAll => 'All';

  @override
  String get bookingsEmpty => 'No bookings';

  @override
  String get bookingsEmptyBrand =>
      'Your bookings will appear here once you have chosen a team.';

  @override
  String get bookingsEmptyCreator =>
      'Your missions will appear here when a brand invites you.';

  @override
  String get bookingsEmptyFiltered => 'No bookings with this status.';

  @override
  String get brandHomeBrowseCatalog => 'Browse the catalog';

  @override
  String bookingCreatedOn(String date) {
    return 'Created on $date';
  }

  @override
  String bookingShootOn(String date) {
    return 'Shoot on $date';
  }

  @override
  String bookingMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count creators',
      one: '1 creator',
    );
    return '$_temp0';
  }

  @override
  String bookingPlatformFee(String amount) {
    return 'Platform fee: $amount';
  }

  @override
  String bookingMemberYou(String name) {
    return '$name (you)';
  }

  @override
  String get bookingMemberReplaced => 'replaced';

  @override
  String get bookingOpenChat => 'Open the chat';

  @override
  String get bookingHistory => 'History';

  @override
  String get bookingHistoryEmpty => 'No status change yet.';

  @override
  String bookingHistoryChange(String from, String to) {
    return '$from → $to';
  }

  @override
  String get bookingCancel => 'Cancel booking';

  @override
  String get bookingCancelTitle => 'Cancel this booking?';

  @override
  String get bookingCancelBody =>
      'Pending invitations will be cancelled. This cannot be undone.';

  @override
  String get bookingCancelReason => 'Reason (optional)';

  @override
  String get bookingCancelKeep => 'Keep it';

  @override
  String get bookingCancelConfirm => 'Yes, cancel';

  @override
  String get bookingNotePendingBrand =>
      'Some roles are not filled yet: a replacement is being sought.';

  @override
  String get bookingNoteWaiting =>
      'Waiting for the invited creators to answer.';

  @override
  String get bookingNoteAllAccepted =>
      'All creators accepted. You can now pay: funds stay in escrow until the delivery is approved.';

  @override
  String get bookingNotePendingCreator =>
      'You have already answered this invitation.';

  @override
  String get bookingNoteConfirmed => 'Booking confirmed: the chat is open.';

  @override
  String get bookingNoteCancelled => 'This booking has been cancelled.';

  @override
  String get bookingNoteDisputed => 'A dispute is open on this booking.';

  @override
  String get invitationsTitle => 'Invitations';

  @override
  String get invitationsEmpty => 'No pending invitation';

  @override
  String get invitationsEmptyHint =>
      'You will be notified when a brand invites you.';

  @override
  String invitationsPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pending invitations',
      one: '1 pending invitation',
    );
    return '$_temp0';
  }

  @override
  String get invitationsSeeAll => 'See my invitations';

  @override
  String get invitationReceived => 'Invitation received';

  @override
  String get invitationAccept => 'Accept';

  @override
  String get invitationDecline => 'Decline';

  @override
  String get invitationAcceptTitle => 'Accept the invitation?';

  @override
  String invitationAcceptBody(String role) {
    return 'You commit to take part as $role. The brand will be informed.';
  }

  @override
  String get invitationDeclineTitle => 'Decline the invitation?';

  @override
  String invitationDeclineBody(String role) {
    return 'You give up taking part as $role. Another creator will be sought for this place.';
  }

  @override
  String get chatListTitle => 'Messages';

  @override
  String get chatListEmpty => 'No conversation';

  @override
  String get chatListEmptyHint => 'The chat opens once a booking is confirmed.';

  @override
  String get chatTitle => 'Chat';

  @override
  String get chatTitleBooking => 'Booking';

  @override
  String get chatTitleCampaign => 'Campaign';

  @override
  String get chatNoMessageYet => 'No message yet';

  @override
  String chatUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unread messages',
      one: '1 unread message',
    );
    return '$_temp0';
  }

  @override
  String get chatEmpty => 'No messages';

  @override
  String get chatEmptyHint => 'Write the first message.';

  @override
  String get chatMessageHint => 'Your message';

  @override
  String get chatSend => 'Send';

  @override
  String get chatSending => 'Sending…';

  @override
  String get chatAttach => 'Attach a file';

  @override
  String get chatAttachment => 'Attachment';

  @override
  String get chatAttachmentOpen => 'Open the attachment';

  @override
  String get chatAttachmentScanning => 'Scanning the file…';

  @override
  String get chatAttachmentBlocked => 'File blocked by the security scan';

  @override
  String get chatMessageRemoved => 'Message removed by moderation';

  @override
  String get chatRead => 'Read';

  @override
  String get chatReportMessage => 'Report this message';

  @override
  String get chatDiscard => 'Delete';

  @override
  String get chatLoadOlder => 'Show earlier messages';

  @override
  String get chatConnecting => 'Connecting…';

  @override
  String get chatOffline =>
      'Offline: reconnecting. Missed messages will be reloaded.';

  @override
  String get chatNotAvailable => 'The chat is not open for this booking yet.';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsEmpty => 'No notifications';

  @override
  String get notificationsEmptyHint =>
      'Invitations, messages and booking updates appear here.';

  @override
  String get notificationsMarkAllRead => 'Mark all as read';

  @override
  String notificationsBellUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notifications, $count unread',
      one: 'Notifications, 1 unread',
    );
    return '$_temp0';
  }

  @override
  String get notificationUnread => 'Unread';

  @override
  String get notificationUntitled => 'Notification';

  @override
  String get errorInviteExpired => 'This invitation has expired.';

  @override
  String get errorBookingNotPending =>
      'This booking no longer awaits an answer.';

  @override
  String get errorFileNotScanned =>
      'This file is still being scanned; try again in a moment.';

  @override
  String get errorFileRejected =>
      'This file was rejected by the security scan.';

  @override
  String get payTitle => 'Secure payment';

  @override
  String get payEscrowExplain =>
      'Your payment is held in escrow: creators are only paid once the delivery is approved.';

  @override
  String payAction(String total) {
    return 'Pay $total';
  }

  @override
  String get payActionNoAmount => 'Pay into escrow';

  @override
  String get payResume => 'Resume payment';

  @override
  String get payRecheck => 'Check payment';

  @override
  String get payConfirming => 'Confirming your payment…';

  @override
  String get payCanceled => 'Payment canceled. Nothing was charged.';

  @override
  String get payFailed => 'The payment failed. You can try again.';

  @override
  String get payTimedOut =>
      'Confirmation is taking longer than expected. Check again in a moment: do not pay a second time.';

  @override
  String get payUnsupported =>
      'Payment is not available on the web. Pay from the mobile app.';

  @override
  String get payConfirmTitle => 'Confirm payment';

  @override
  String payConfirmAmount(String total) {
    return 'Total: $total';
  }

  @override
  String payConfirmFee(String fee) {
    return 'Including service fee: $fee';
  }

  @override
  String get payConfirmBody =>
      'Funds are held in escrow and released to creators once the delivery is approved.';

  @override
  String get payConfirmAction => 'Pay';

  @override
  String get paymentTitle => 'Payment';

  @override
  String get paymentAmount => 'Amount paid';

  @override
  String get paymentFee => 'Service fee';

  @override
  String get paymentEscrowBalance => 'Escrow balance';

  @override
  String get paymentPaidOn => 'Paid on';

  @override
  String get paymentShares => 'Creator shares';

  @override
  String get paymentYourShare => 'Your share';

  @override
  String paymentReleasedOn(String date) {
    return 'Released on $date';
  }

  @override
  String get paymentRefunds => 'Refunds';

  @override
  String get paymentStatusPending => 'Pending';

  @override
  String get paymentStatusEscrowed => 'In escrow';

  @override
  String get paymentStatusPartiallyReleased => 'Partially released';

  @override
  String get paymentStatusReleased => 'Released';

  @override
  String get paymentStatusRefunded => 'Refunded';

  @override
  String get paymentStatusFailed => 'Failed';

  @override
  String get paymentStatusUnknown => 'Unknown status';

  @override
  String get splitStatusPending => 'In escrow';

  @override
  String get splitStatusReleased => 'Released';

  @override
  String get splitStatusRefunded => 'Refunded';

  @override
  String get refundStatusPending => 'In progress';

  @override
  String get refundStatusSucceeded => 'Completed';

  @override
  String get refundStatusFailed => 'Failed';

  @override
  String get payoutTitle => 'Payout account';

  @override
  String get payoutHeadline => 'Get paid';

  @override
  String get payoutReadyBody =>
      'Your account is ready: your earnings can be paid out.';

  @override
  String get payoutNotReadyBody =>
      'Set up your payout account to be invited to productions and receive your earnings.';

  @override
  String get payoutCheckDetails => 'Details submitted';

  @override
  String get payoutCheckCharges => 'Account verified';

  @override
  String get payoutCheckPayouts => 'Payouts enabled';

  @override
  String get payoutStart => 'Set up my account';

  @override
  String get payoutContinue => 'Continue setup';

  @override
  String get payoutRefresh => 'Refresh';

  @override
  String get payoutOpened =>
      'The setup page has opened. Come back here afterwards to refresh the status.';

  @override
  String get payoutStatusNotStarted => 'Not set up';

  @override
  String get payoutStatusPending => 'In progress';

  @override
  String get payoutStatusComplete => 'Active';

  @override
  String get payoutStatusRestricted => 'Restricted';

  @override
  String get payoutBannerTitle => 'Payout account to set up';

  @override
  String get payoutBannerBody =>
      'Without an active payout account you cannot be invited or paid.';

  @override
  String get payoutBannerAction => 'Set up';

  @override
  String get errorPaymentAlreadyProcessed =>
      'This payment has already been made.';

  @override
  String get errorBookingNotReadyForPayment =>
      'All creators must accept before you can pay.';

  @override
  String get errorPaymentsNotConfigured =>
      'Payments are not configured yet. Try again later.';

  @override
  String get errorPaymentProviderUnavailable =>
      'The payment service is temporarily unavailable. Try again in a moment.';

  @override
  String get errorPaymentRejected =>
      'The payment was declined. Check your payment method.';

  @override
  String get errorPayoutAccountNotReady =>
      'A creator\'s payout account is not ready.';

  @override
  String get errorNoPayment => 'There is no payment for this booking.';

  @override
  String get errorFundsFrozen => 'Funds are frozen during the dispute.';

  @override
  String get deliveryTitle => 'Deliveries';

  @override
  String get deliveryNone => 'No delivery yet.';

  @override
  String get deliveryStatusPending => 'To deliver';

  @override
  String get deliveryStatusUnderReview => 'Under review';

  @override
  String get deliveryStatusApproved => 'Approved';

  @override
  String get deliveryStatusRevision => 'Revision requested';

  @override
  String get deliveryStatusUnknown => 'Unknown status';

  @override
  String get deliverableDraft => 'Draft';

  @override
  String get deliverableFinal => 'Final';

  @override
  String get deliverableRaw => 'Raw';

  @override
  String get deliverableUnknown => 'File';

  @override
  String deliverySummaryBrand(int approved, int total) {
    return '$approved of $total deliveries approved';
  }

  @override
  String deliverySummaryToReview(int count) {
    return '$count to review';
  }

  @override
  String get deliveryViewAll => 'View deliveries';

  @override
  String deliverySubmittedOn(String date) {
    return 'Delivered on $date';
  }

  @override
  String deliveryRevisionCount(int used, int max) {
    return 'Revisions used: $used of $max';
  }

  @override
  String deliveryYourComment(String comment) {
    return 'Your request: $comment';
  }

  @override
  String get deliveryNoVisibleFile => 'No visible file yet.';

  @override
  String get deliveryWaitingCreator => 'Waiting for the creator\'s delivery.';

  @override
  String get deliveryScanPending =>
      'Files are being scanned: you can approve once they are clean.';

  @override
  String get deliveryRevisionLimit =>
      'Revision limit reached: approve, negotiate with the creator or report a problem.';

  @override
  String get deliveryApprove => 'Approve';

  @override
  String get deliveryApproveTitle => 'Approve this delivery?';

  @override
  String deliveryApproveBody(String name) {
    return 'You approve $name\'s work. Their share of the payment will be released and this cannot be undone.';
  }

  @override
  String get deliveryRequestRevision => 'Request a revision';

  @override
  String get deliveryRevisionTitle => 'Request a revision';

  @override
  String get deliveryRevisionHint => 'What needs to change';

  @override
  String get deliveryRevisionRequired => 'Explain what needs to change.';

  @override
  String get deliveryRevisionSend => 'Send request';

  @override
  String deliveryFileOpen(String type) {
    return 'Open the $type file';
  }

  @override
  String get deliveryFileScanning => 'Scanning the file…';

  @override
  String get deliveryFileBlocked => 'File blocked: it failed the scan.';

  @override
  String get deliverTitle => 'My delivery';

  @override
  String get deliverMyDelivery => 'Delivery';

  @override
  String get deliverNone => 'No delivery is expected yet.';

  @override
  String get deliverAction => 'Deliver my files';

  @override
  String get deliverViewMine => 'View my delivery';

  @override
  String get deliverTypesHelp =>
      'Draft: for feedback. Final: the finished work. Raw: source files, visible to the brand once your share is released. Add at least one draft or final.';

  @override
  String get deliverAddFiles => 'Add files';

  @override
  String get deliverRemove => 'Remove file';

  @override
  String get deliverUploaded => 'Uploaded';

  @override
  String get deliverWaitUploads =>
      'Wait for the uploads to finish before submitting.';

  @override
  String get deliverNeedsReviewable =>
      'Add at least one Draft or Final file: raw files alone cannot be reviewed.';

  @override
  String deliverTooMany(int max) {
    return 'At most $max files per delivery.';
  }

  @override
  String get deliverSubmit => 'Submit delivery';

  @override
  String get deliverSubmitTitle => 'Submit the delivery?';

  @override
  String get deliverSubmitBody =>
      'The brand will be able to review your files. You cannot add more until they answer.';

  @override
  String get deliverUnderReview =>
      'Your delivery is being reviewed by the brand.';

  @override
  String get deliverApproved => 'Your delivery is approved.';

  @override
  String get deliverRevisionAsked => 'The brand requests a revision';

  @override
  String get reviewTitle => 'Leave a review';

  @override
  String get reviewOpenAction => 'Leave a review';

  @override
  String get reviewBrand => 'The brand';

  @override
  String get reviewBrandIntro => 'Rate the creators of this production.';

  @override
  String get reviewCreatorIntro => 'Rate your collaboration with the brand.';

  @override
  String reviewStars(int count) {
    return '$count out of 5';
  }

  @override
  String get reviewRatingRequired => 'Choose a rating from 1 to 5.';

  @override
  String get reviewComment => 'Comment (optional)';

  @override
  String get reviewSend => 'Send review';

  @override
  String get reviewDone => 'Review sent, thank you.';

  @override
  String get reviewAlready => 'You already left a review.';

  @override
  String get disputeOpenAction => 'Report a problem';

  @override
  String get disputeTitle => 'Open a dispute';

  @override
  String get disputeBody =>
      'A dispute freezes the funds until the YouGC team decides. Try to discuss it in the chat first.';

  @override
  String get disputeReason => 'Describe the problem';

  @override
  String get disputeReasonRequired => 'Describe the problem to open a dispute.';

  @override
  String get disputeSubmit => 'Open the dispute';

  @override
  String get disputeBack => 'Back';

  @override
  String get errorDeliveryNotOpen => 'This delivery no longer accepts files.';

  @override
  String get errorBookingNotActive => 'This booking is no longer active.';

  @override
  String get errorNothingToReview => 'Add at least one Draft or Final file.';

  @override
  String get errorRevisionLimit => 'The included revisions have been used.';

  @override
  String get errorFileAlreadySubmitted => 'This file was already submitted.';

  @override
  String get errorDisputeAlreadyOpen =>
      'A dispute is already open on this booking.';

  @override
  String get errorBookingNotCompleted =>
      'Reviews open once the booking is completed.';

  @override
  String get errorReviewAlreadyPosted => 'You already left a review.';

  @override
  String get ugcObjectiveAwareness => 'Awareness';

  @override
  String get ugcObjectiveAwarenessHint =>
      'Make the brand known to as many people as possible.';

  @override
  String get ugcObjectiveUgcCreation => 'Content creation';

  @override
  String get ugcObjectiveUgcCreationHint =>
      'Get authentic videos to reuse in your ads.';

  @override
  String get ugcObjectiveConversions => 'Sales';

  @override
  String get ugcObjectiveConversionsHint => 'Drive visits and purchases.';

  @override
  String get ugcObjectiveEvent => 'Event';

  @override
  String get ugcObjectiveEventHint =>
      'Announce or cover a launch, an opening or an event.';

  @override
  String get ugcObjectiveSeeding => 'Product seeding';

  @override
  String get ugcObjectiveSeedingHint =>
      'Send your products to creators who talk about them.';

  @override
  String get ugcObjectiveUnknown => 'Unknown objective';

  @override
  String get ugcStatusSetup => 'Setting up';

  @override
  String get ugcStatusMatching => 'Choosing creators';

  @override
  String get ugcStatusActive => 'In progress';

  @override
  String get ugcStatusReviewing => 'Reviewing content';

  @override
  String get ugcStatusCompleted => 'Completed';

  @override
  String get ugcStatusCancelled => 'Cancelled';

  @override
  String get ugcStatusUnknown => 'Unknown status';

  @override
  String get ugcCreatorPending => 'Offer sent';

  @override
  String get ugcCreatorAccepted => 'Accepted';

  @override
  String get ugcCreatorDeclined => 'Declined';

  @override
  String get ugcCreatorReplaced => 'Replaced';

  @override
  String get ugcCreatorDelivered => 'Content delivered';

  @override
  String get ugcCreatorPaid => 'Paid';

  @override
  String get ugcCreatorRemoved => 'Removed';

  @override
  String get ugcCreatorUnknown => 'Unknown status';

  @override
  String get ugcDeliverablePending => 'To review';

  @override
  String get ugcDeliverableRevision => 'Revision requested';

  @override
  String get ugcDeliverableApproved => 'Approved';

  @override
  String get ugcWizardTitleNew => 'New UGC campaign';

  @override
  String get ugcWizardTitleEdit => 'Edit campaign';

  @override
  String get ugcWizardExit => 'Leave the wizard';

  @override
  String ugcWizardProgress(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get ugcWizardBack => 'Back';

  @override
  String get ugcWizardContinue => 'Continue';

  @override
  String get ugcCreate => 'Create campaign';

  @override
  String get ugcSave => 'Save';

  @override
  String get ugcAdd => 'Add';

  @override
  String get ugcStepObjectiveTitle => 'What is your goal?';

  @override
  String get ugcStepObjectiveHint =>
      'Name the campaign and choose what you want to achieve.';

  @override
  String get ugcFieldName => 'Campaign name';

  @override
  String get ugcStepProductTitle => 'Which product are you promoting?';

  @override
  String get ugcStepProductHint => 'Creators will read this description.';

  @override
  String get ugcFieldProductType => 'Product type';

  @override
  String get ugcFieldProductDescription => 'Description (optional)';

  @override
  String get ugcFieldShips => 'I ship the product to creators';

  @override
  String get ugcFieldShipsHint => 'Turns on shipping and receipt tracking.';

  @override
  String get ugcStepPlatformsTitle => 'Where to publish?';

  @override
  String get ugcStepPlatformsHint => 'Choose at least one network.';

  @override
  String get ugcFieldFormats => 'Formats';

  @override
  String get ugcFormatAdd => 'Add a format';

  @override
  String get ugcStepToneTitle => 'Tone and target countries';

  @override
  String get ugcStepToneHint => 'Optional: helps find the right creators.';

  @override
  String get ugcFieldTone => 'Tone';

  @override
  String get ugcFieldCountries => 'Target countries';

  @override
  String get ugcStepDatesTitle => 'Dates';

  @override
  String get ugcStepDatesHint => 'Optional: the publishing period you want.';

  @override
  String ugcDatesRange(String start, String end) {
    return 'From $start to $end';
  }

  @override
  String get ugcDatesNone => 'No dates';

  @override
  String get ugcDatesPick => 'Choose the period';

  @override
  String get ugcDatesClear => 'Remove dates';

  @override
  String get ugcStepSizeTitle => 'How big is the campaign?';

  @override
  String get ugcStepSizeHint =>
      'Give one figure only: the server works out the other two.';

  @override
  String get ugcSizeCreators => 'Number of creators';

  @override
  String get ugcSizeBudget => 'Total budget';

  @override
  String get ugcSizeReach => 'Target reach';

  @override
  String get ugcEstimate => 'Estimate';

  @override
  String get ugcPlanTitle => 'Estimated plan';

  @override
  String get ugcPlanCreators => 'Creators';

  @override
  String get ugcPlanBudget => 'Budget';

  @override
  String get ugcPlanReach => 'Estimated reach';

  @override
  String get ugcPlanAvgPrice => 'Average price per video';

  @override
  String get ugcPlanAvgViews => 'Average views per video';

  @override
  String get ugcPlanPool => 'Estimate based on the platform\'s creators.';

  @override
  String get ugcPlanDefault => 'Indicative estimate: few creators match yet.';

  @override
  String get ugcStepRecapTitle => 'Summary';

  @override
  String get ugcStepRecapHint =>
      'Check before creating. You can still edit until the campaign is launched.';

  @override
  String get ugcRecapObjective => 'Objective';

  @override
  String get ugcCampaignsTitle => 'My UGC campaigns';

  @override
  String get ugcCampaignNew => 'New UGC campaign';

  @override
  String get ugcCampaignsEmpty => 'No campaign';

  @override
  String get ugcCampaignsEmptyHint =>
      'Start a campaign to receive videos from creators.';

  @override
  String get ugcCampaignUnnamed => 'Unnamed campaign';

  @override
  String get ugcCampaignTitle => 'Campaign';

  @override
  String get ugcCampaignOpen => 'View campaign';

  @override
  String ugcCreatorsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count creators',
      one: '1 creator',
    );
    return '$_temp0';
  }

  @override
  String get ugcStepEditAnswers => 'Edit my answers';

  @override
  String get ugcStatCommitted => 'Committed amount';

  @override
  String get ugcStatEscrowed => 'Funds in escrow';

  @override
  String get ugcStatReleased => 'Released to creators';

  @override
  String get ugcStatTargetReach => 'Target reach';

  @override
  String get ugcStatOffersQueued => 'Offers waiting to be sent';

  @override
  String get ugcStatOffersSent => 'Offers sent';

  @override
  String get ugcStatToReview => 'Content to review';

  @override
  String ugcStatProgress(int percent) {
    return '$percent%';
  }

  @override
  String get ugcCreatorsTitle => 'Creators';

  @override
  String get ugcCreatorsEmpty => 'No creators yet.';

  @override
  String ugcDeadline(String date) {
    return 'Due $date';
  }

  @override
  String get ugcHistoryTitle => 'History';

  @override
  String ugcHistoryChange(String from, String to) {
    return '$from → $to';
  }

  @override
  String get ugcCancel => 'Cancel campaign';

  @override
  String get ugcCancelTitle => 'Cancel this campaign?';

  @override
  String get ugcCancelBody =>
      'Pending offers are withdrawn. Any deposit is refunded by the server, minus processing fees.';

  @override
  String get ugcCancelReason => 'Reason (optional)';

  @override
  String get ugcCancelConfirm => 'Cancel campaign';

  @override
  String get ugcOffersTitle => 'Send offers';

  @override
  String get ugcOffersBody =>
      'The chosen creators receive their offer; they go out in waves.';

  @override
  String ugcOffersQueued(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count offers waiting to be sent',
      one: '1 offer waiting to be sent',
    );
    return '$_temp0';
  }

  @override
  String get ugcOffersSend => 'Send offers';

  @override
  String get ugcPayWaiting =>
      'Payment opens as soon as at least one creator accepts their offer.';

  @override
  String get ugcBriefTitle => 'Campaign brief';

  @override
  String get ugcBriefIntro =>
      'The brief is what creators read before accepting. Let AI draft it from your answers, then adjust it.';

  @override
  String get ugcBriefGenerate => 'Generate with AI';

  @override
  String get ugcBriefWrite => 'Write it myself';

  @override
  String get ugcBriefRegenerate => 'Regenerate with AI';

  @override
  String get ugcBriefRegenerateTitle => 'Regenerate the brief?';

  @override
  String get ugcBriefRegenerateBody =>
      'The current brief will be replaced by a new version.';

  @override
  String get ugcBriefByAi => 'Drafted by AI, editable.';

  @override
  String get ugcBriefManual => 'Written by you.';

  @override
  String get ugcBriefLocked =>
      'Offers have gone out: the brief can no longer be edited.';

  @override
  String get ugcBriefText => 'Brief text';

  @override
  String get ugcBriefGuidelines => 'Guidelines';

  @override
  String get ugcBriefDeliverables => 'Expected content';

  @override
  String get ugcBriefAddDeliverable => 'Add a content item';

  @override
  String get ugcBriefRemoveDeliverable => 'Remove this item';

  @override
  String get ugcBriefFormat => 'Format (e.g. vertical video)';

  @override
  String get ugcBriefCount => 'Count';

  @override
  String get ugcBriefDuration => 'Duration (seconds)';

  @override
  String get ugcBriefSaved => 'Brief saved.';

  @override
  String get ugcBriefContinue => 'Continue to creator selection';

  @override
  String get ugcShortlistTitle => 'Creator selection';

  @override
  String ugcShortlistTarget(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count creators',
      one: '1 creator',
    );
    return 'Goal: $_temp0';
  }

  @override
  String get ugcShortlistByAi => 'Ranked by AI for fit with your brand.';

  @override
  String get ugcShortlistByRules => 'Ranked by fit with your brand.';

  @override
  String get ugcShortlistDone => 'The selection is already confirmed.';

  @override
  String get ugcShortlistEmpty => 'No creator available';

  @override
  String get ugcShortlistEmptyHint =>
      'Change your criteria (networks, countries) to widen the search.';

  @override
  String ugcShortlistConfirm(int count) {
    return 'Confirm my selection ($count)';
  }

  @override
  String get ugcShortlistAuto => 'Pick the best automatically';

  @override
  String ugcAvgViews(String views) {
    return '$views average views';
  }

  @override
  String ugcEngagement(String rate) {
    return '$rate engagement';
  }

  @override
  String ugcPricePerVideo(String price) {
    return '$price per video';
  }

  @override
  String ugcBrandFit(String score) {
    return 'Brand fit: $score';
  }

  @override
  String get ugcContentsTitle => 'Content';

  @override
  String get ugcContentsNone => 'No content uploaded yet.';

  @override
  String get ugcContentsNoneYet => 'You haven\'t uploaded anything yet.';

  @override
  String get ugcApproveTitle => 'Approve this content?';

  @override
  String get ugcApproveDraftBody =>
      'The creator can then upload the final version. Nothing is paid at this step.';

  @override
  String get ugcUploadTitle => 'Upload content';

  @override
  String get ugcUploadHint =>
      'Draft for approval, then the final version. Raw files stay hidden from the brand until your share is released.';

  @override
  String get ugcUploadPick => 'Choose a file';

  @override
  String get ugcUploading => 'Uploading';

  @override
  String get ugcUploadDone => 'Content uploaded.';

  @override
  String get ugcInsightsTitle => 'Results';

  @override
  String get ugcInsightsOverview => 'Overview';

  @override
  String get ugcInsightsEmpty => 'No statistics entered yet.';

  @override
  String get ugcInsightsEstimated =>
      'CPM, media value and ROI are server estimates.';

  @override
  String get ugcInsightsRanking => 'Creator ranking';

  @override
  String get ugcInsightReporting => 'Creators who reported results';

  @override
  String ugcInsightReportingValue(int reporting, int total) {
    return '$reporting of $total';
  }

  @override
  String get ugcInsightViews => 'Views';

  @override
  String get ugcInsightLikes => 'Likes';

  @override
  String get ugcInsightComments => 'Comments';

  @override
  String get ugcInsightShares => 'Shares';

  @override
  String get ugcInsightSaves => 'Saves';

  @override
  String get ugcInsightEngagement => 'Engagement';

  @override
  String get ugcInsightSpend => 'Reported spend';

  @override
  String get ugcInsightCpm => 'CPM';

  @override
  String get ugcInsightBenchmarkCpm => 'Benchmark CPM';

  @override
  String get ugcInsightMediaValue => 'Estimated media value';

  @override
  String get ugcInsightRoi => 'Estimated ROI';

  @override
  String get ugcInsightReachAchieved => 'Reach achieved';

  @override
  String ugcInsightViewsCount(String count) {
    return '$count views';
  }

  @override
  String ugcInsightCpmValue(String value) {
    return 'CPM $value';
  }

  @override
  String get ugcInsightRecord => 'Enter statistics';

  @override
  String get ugcInsightHistory => 'Statistics history';

  @override
  String get ugcInsightFormTitle => 'Published content statistics';

  @override
  String get ugcInsightFormHint =>
      'Give the link to the post and its current figures.';

  @override
  String get ugcInsightPostUrl => 'Post link';

  @override
  String get ugcInsightSave => 'Save';

  @override
  String get ugcReportTitle => 'Campaign report';

  @override
  String get ugcReportPdf => 'Download PDF';

  @override
  String get ugcReportCsv => 'Download CSV';

  @override
  String get ugcReportSaved => 'Report saved.';

  @override
  String get ugcOffersMineTitle => 'My campaign offers';

  @override
  String get ugcOffersEmpty => 'No offers';

  @override
  String get ugcOffersEmptyHint =>
      'Complete your UGC profile to receive offers from brands.';

  @override
  String get ugcOfferTitle => 'Campaign offer';

  @override
  String get ugcOfferNotFound => 'This offer could not be found.';

  @override
  String get ugcOfferBrand => 'Brand';

  @override
  String get ugcOfferPrice => 'Your pay';

  @override
  String get ugcOfferDeadline => 'Deliver by';

  @override
  String get ugcOfferExpires => 'Offer valid until';

  @override
  String ugcOfferExpiresOn(String date) {
    return 'Valid until $date';
  }

  @override
  String get ugcOfferShips => 'The brand will ship you the product.';

  @override
  String get ugcOfferAccept => 'Accept offer';

  @override
  String get ugcOfferDecline => 'Decline';

  @override
  String get ugcOfferDeclineTitle => 'Decline this offer?';

  @override
  String get ugcOfferDeclineBody =>
      'This is final: the brand will offer the spot to another creator.';

  @override
  String get ugcProfileTitle => 'UGC profile';

  @override
  String get ugcProfileLinkHint => 'Network, audience and price per video';

  @override
  String get ugcProfileIntro =>
      'This information is used to match you with the right campaigns. Your tier and scores are calculated by the platform.';

  @override
  String get ugcProfileHandle => 'Account handle';

  @override
  String get ugcProfileAvgViews => 'Average views per video';

  @override
  String get ugcProfileEngagement => 'Engagement rate (%)';

  @override
  String get ugcProfileEngagementHint => 'For example 4.5';

  @override
  String get ugcProfileFrequency => 'Posts per week (optional)';

  @override
  String get ugcProfilePrice => 'Price per video';

  @override
  String get ugcProfileAcceptsPaid => 'I accept paid missions';

  @override
  String get ugcProfileAcceptsGifted => 'I accept gifted products';

  @override
  String get ugcProfileAcceptsGiftedHint =>
      'A product in exchange for content.';

  @override
  String get ugcProfileCategories => 'Categories (up to 5)';

  @override
  String get ugcProfileTags => 'Styles and formats (up to 15)';

  @override
  String get ugcProfileSaved => 'UGC profile saved.';

  @override
  String ugcProfileTier(String tier) {
    return 'Tier: $tier';
  }

  @override
  String ugcProfileScore(String score) {
    return 'Performance score: $score';
  }

  @override
  String ugcProfileReliability(String score) {
    return 'Reliability: $score';
  }

  @override
  String ugcProfileDeliveryDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    return 'Average delivery time: $_temp0';
  }

  @override
  String get errorCampaignNotEditable =>
      'The campaign can no longer be edited.';

  @override
  String get errorCampaignNotMatching =>
      'The campaign is not at the creator selection step.';

  @override
  String get errorCampaignNotActive => 'The campaign is not active.';

  @override
  String get errorCampaignNotReadyForPayment =>
      'No creator has accepted yet: payment is not possible.';

  @override
  String get errorCreatorsOutOfRange =>
      'The number of creators is outside the allowed range.';

  @override
  String get errorUgcBudgetExceeded => 'The budget would be exceeded.';

  @override
  String get errorBriefRequired =>
      'Write or generate the brief before continuing.';

  @override
  String get errorShortlistInvalid =>
      'This selection is no longer valid: a creator is no longer available.';

  @override
  String get errorShortlistAlreadyComplete =>
      'The selection is already confirmed.';

  @override
  String get errorNotEnoughCreators =>
      'Not enough creators are available for this campaign.';

  @override
  String get errorOfferNotOpen => 'This offer is no longer open.';

  @override
  String get errorOfferExpired => 'This offer has expired.';

  @override
  String get errorNotDeliverable =>
      'This offer is not accepting content right now.';

  @override
  String get errorDraftAfterFinal =>
      'A draft can no longer be uploaded after the final version.';

  @override
  String get errorDraftNotApproved =>
      'The draft must be approved before the final version.';

  @override
  String get errorDeliverableNotOpen =>
      'This content is not waiting for a new version.';

  @override
  String get errorRawNotReviewed => 'Raw files are not reviewed.';

  @override
  String get errorProductNotReceived =>
      'You can deliver once the product is received.';

  @override
  String get errorInconsistentMetrics =>
      'These figures are inconsistent: please check them.';

  @override
  String get errorContentNotPublished => 'The content is not published yet.';

  @override
  String get errorUgcProfileInvalid =>
      'Invalid profile: unknown category, style or audience.';

  @override
  String get shippingTitle => 'Product shipping';

  @override
  String get shippingStatusToShip => 'To ship';

  @override
  String get shippingStatusShipped => 'Shipped';

  @override
  String get shippingStatusDelivered => 'Delivered';

  @override
  String get shippingStatusReceived => 'Received';

  @override
  String get shippingStatusLost => 'Lost';

  @override
  String get shippingAddressLabel => 'Delivery address';

  @override
  String get shippingAddressHint => 'Name, street, postcode, city, country';

  @override
  String get shippingAddressPrivacy =>
      'Your address is only visible to the brand.';

  @override
  String get shippingAddressSave => 'Save my address';

  @override
  String get shippingAddressSaved => 'Address saved.';

  @override
  String get shippingAddressRequired => 'Enter your address.';

  @override
  String get shippingWaitingAddress =>
      'The creator has not provided an address yet.';

  @override
  String get shippingWaitingProduct => 'The brand will send you the product.';

  @override
  String get shippingCarrier => 'Carrier';

  @override
  String get shippingTracking => 'Tracking number';

  @override
  String get shippingFieldsRequired =>
      'Enter the carrier and the tracking number.';

  @override
  String get shippingShipAction => 'Mark as shipped';

  @override
  String get shippingMarkDelivered => 'Mark as delivered';

  @override
  String get shippingMarkLost => 'Report as lost';

  @override
  String get shippingLostTitle => 'Report the parcel as lost?';

  @override
  String get shippingLostBody =>
      'The parcel will be marked as lost for this creator.';

  @override
  String get shippingReceivedAction => 'I received the product';

  @override
  String get shippingReceivedHint =>
      'The delivery deadline starts when you confirm receipt.';

  @override
  String get shippingLostCreator =>
      'The parcel is reported lost. Message the brand.';

  @override
  String shippingTrackingLine(String carrier, String tracking) {
    return '$carrier · tracking $tracking';
  }

  @override
  String shippingShippedOn(String date) {
    return 'Shipped on $date';
  }

  @override
  String shippingReceivedOn(String date) {
    return 'Received on $date';
  }

  @override
  String get shippingUploadLocked =>
      'Content upload opens once the product is received.';

  @override
  String get errorAddressMissing =>
      'The creator has not provided an address yet.';

  @override
  String get errorShippingClosed =>
      'Shipping is closed and can no longer be changed.';

  @override
  String get errorShippingNotAvailable =>
      'This shipping step is not possible right now.';

  @override
  String get errorNoShippingRequired =>
      'This campaign does not involve shipping a product.';

  @override
  String get navAdminPayments => 'Payments';

  @override
  String get navAdminDisputes => 'Disputes';

  @override
  String get navAdminMore => 'More';

  @override
  String get adminFilterAll => 'All';

  @override
  String get adminReasonRequired => 'Enter a reason.';

  @override
  String get adminDashboardUsers => 'Users';

  @override
  String get adminDashboardPendingCreators => 'Creators to review';

  @override
  String get adminDashboardOpenDisputes => 'Open disputes';

  @override
  String get adminDashboardEscrowed => 'Funds in escrow';

  @override
  String get adminDashboardReleased => 'Funds released';

  @override
  String get adminDashboardRevenue => 'Platform revenue';

  @override
  String get adminDashboardRefunded => 'Refunded amounts';

  @override
  String get adminDashboardBookings => 'Bookings by status';

  @override
  String get adminDashboardPayments => 'Payments by status';

  @override
  String adminCount(String label, int count) {
    return '$label: $count';
  }

  @override
  String get adminCreatorsEmpty => 'No creators in this state.';

  @override
  String get adminCreatorApprove => 'Approve';

  @override
  String get adminCreatorReject => 'Reject';

  @override
  String get adminCreatorApproveTitle => 'Approve this creator?';

  @override
  String get adminCreatorApproveBody =>
      'They will be able to receive invitations and offers.';

  @override
  String get adminCreatorRejectTitle => 'Reject this creator?';

  @override
  String get adminCreatorRejectReason => 'Reason for rejection';

  @override
  String adminCreatorSubtitle(String username, String role) {
    return '@$username · $role';
  }

  @override
  String get adminPaymentsEmpty => 'No payments.';

  @override
  String adminPaymentBooking(String id) {
    return 'Booking $id';
  }

  @override
  String get adminPaymentAmount => 'Amount';

  @override
  String get adminPaymentFee => 'Platform fee';

  @override
  String get adminPaymentBalance => 'Left in escrow';

  @override
  String adminPaymentPaidOn(String date) {
    return 'Paid on $date';
  }

  @override
  String get adminRefundAction => 'Refund';

  @override
  String get adminRefundTitle => 'Refund the brand';

  @override
  String get adminRefundBody =>
      'Leave the amount empty to refund everything left in escrow. The server checks the balance.';

  @override
  String get adminRefundAmount => 'Amount (optional)';

  @override
  String get adminRefundAmountInvalid => 'Invalid amount.';

  @override
  String get adminRefundReason => 'Reason (optional)';

  @override
  String get adminRefundConfirm => 'Confirm refund';

  @override
  String adminRefundResult(String status, String amount) {
    return 'Refund $status: $amount';
  }

  @override
  String get adminDisputesEmpty => 'No disputes.';

  @override
  String get adminDisputeFilterOpen => 'In progress';

  @override
  String get adminDisputeFilterResolved => 'Resolved';

  @override
  String get adminDisputeStatusOpen => 'Open';

  @override
  String get adminDisputeStatusReview => 'Under review';

  @override
  String get adminDisputeStatusBrand => 'Resolved: brand';

  @override
  String get adminDisputeStatusCreator => 'Resolved: creator';

  @override
  String get adminDisputeStatusSplit => 'Split';

  @override
  String get adminDisputeTake => 'Take on';

  @override
  String get adminDisputeResolve => 'Resolve';

  @override
  String get adminDisputeResolveTitle => 'Resolve the dispute';

  @override
  String get adminDisputeDecisionBrand => 'Refund the brand';

  @override
  String get adminDisputeDecisionCreator => 'Release to the creator';

  @override
  String get adminDisputeDecisionSplit => 'Split between both';

  @override
  String get adminDisputeShare => 'Brand share (%)';

  @override
  String get adminDisputeShareHint =>
      'Between 0.01 and 99.99; the rest goes to the creator.';

  @override
  String get adminDisputeShareInvalid => 'Invalid share (0.01 to 99.99).';

  @override
  String get adminDisputeResolution => 'Reasoned decision';

  @override
  String get adminDisputeWarning =>
      'Final decision: the server refunds or releases the funds.';

  @override
  String get adminDisputeConfirm => 'Confirm decision';

  @override
  String adminDisputeReasonLine(String reason) {
    return 'Reason: $reason';
  }

  @override
  String adminDisputeResolutionLine(String text) {
    return 'Decision: $text';
  }

  @override
  String get adminDisputeTargetCampaign => 'UGC campaign';

  @override
  String get adminRemoveCreator => 'Remove creator and refund';

  @override
  String get adminRemoveTitle => 'Remove this creator from the campaign?';

  @override
  String get adminRemoveBody =>
      'Their share is fully refunded to the brand, without fees. This is final.';

  @override
  String get adminRemoveReason => 'Reason for removal';

  @override
  String get adminRemoveConfirm => 'Remove and refund';

  @override
  String adminRemoveResult(String status, String amount) {
    return 'Creator removed. Refund $status: $amount';
  }

  @override
  String get adminMoreTitle => 'More';

  @override
  String get adminMoreCurated => 'Curated briefs';

  @override
  String get adminMoreCuratedHint => 'Build a team for a curated-mode brief.';

  @override
  String get adminMoreCatalog => 'Rate ranges';

  @override
  String get adminMoreCatalogHint => 'Rates per role and budget tier.';

  @override
  String get adminMoreSettings => 'Business settings';

  @override
  String get adminMoreSettingsHint => 'Commission, deadlines, limits…';

  @override
  String get adminMoreReports => 'Reports';

  @override
  String get adminMoreReportsHint => 'Reported messages and portfolios.';

  @override
  String get adminMoreFiles => 'Files';

  @override
  String get adminMoreFilesHint => 'Antivirus scan status.';

  @override
  String get adminMoreAudit => 'Audit log';

  @override
  String get adminMoreAuditHint => 'Sensitive actions, read-only.';

  @override
  String get adminCuratedTitle => 'Curated briefs';

  @override
  String get adminCuratedEmpty => 'No briefs to handle.';

  @override
  String get adminCuratedCreate => 'Create a team';

  @override
  String get adminTeamTitle => 'Curated team';

  @override
  String get adminTeamName => 'Team name';

  @override
  String get adminTeamNameRequired => 'Give the team a name.';

  @override
  String get adminTeamDescription => 'Description';

  @override
  String get adminTeamMoodboard => 'Moodboard link';

  @override
  String get adminTeamMembers => 'Members';

  @override
  String get adminTeamNoMembers => 'No members yet.';

  @override
  String get adminTeamNeedMembers => 'Add at least one creator.';

  @override
  String get adminTeamAddMember => 'Add a creator';

  @override
  String get adminTeamPickTitle => 'Pick a creator';

  @override
  String get adminTeamPickEmpty => 'No verified creators.';

  @override
  String get adminTeamRemoveMember => 'Remove this member';

  @override
  String get adminTeamSave => 'Create the team';

  @override
  String get adminTeamCreated => 'Team created.';

  @override
  String get adminCatalogTitle => 'Rate ranges';

  @override
  String get adminCatalogHint => 'One range per role and budget tier.';

  @override
  String get adminCatalogMin => 'Minimum';

  @override
  String get adminCatalogMax => 'Maximum';

  @override
  String get adminCatalogSave => 'Save this role';

  @override
  String get adminCatalogSaved => 'Ranges saved.';

  @override
  String get adminCatalogInvalid =>
      'Check the amounts: the minimum must not exceed the maximum.';

  @override
  String get adminSettingsTitle => 'Business settings';

  @override
  String get adminSettingsHint =>
      'The server does not expose current values: enter the new value. Every change is audited.';

  @override
  String get adminSettingKey => 'Setting';

  @override
  String get adminSettingOther => 'Other setting (exact key)';

  @override
  String get adminSettingOtherKey => 'Setting key';

  @override
  String get adminSettingValue => 'New value';

  @override
  String get adminSettingValueRequired => 'Enter a value.';

  @override
  String get adminSettingKeyRequired => 'Enter the setting key.';

  @override
  String get adminSettingSave => 'Save the setting';

  @override
  String adminSettingSaved(String key, String value) {
    return 'Setting “$key” saved: $value.';
  }

  @override
  String get adminSettingInviteExpiry => 'Invitation validity (hours)';

  @override
  String get adminSettingMaxRevisions => 'Maximum revisions per deliverable';

  @override
  String get adminSettingAutoApprove => 'Automatic approval (days)';

  @override
  String get adminSettingPlatformFee => 'Platform fee (%)';

  @override
  String get adminSettingCancellationFee => 'Cancellation processing fee (%)';

  @override
  String get adminSettingDeadlineReminder => 'Reminder before deadline (hours)';

  @override
  String get adminSettingLoginAttempts => 'Login attempts before lockout';

  @override
  String get adminSettingLoginLock => 'Lockout duration (minutes)';

  @override
  String get adminSettingBulkOffers => 'Offers sent per minute';

  @override
  String get adminSettingAiEnabled => 'AI assistant enabled (true or false)';

  @override
  String get adminReportsTitle => 'Reports';

  @override
  String get adminReportsEmpty => 'No reports.';

  @override
  String get adminReportStatusOpen => 'Open';

  @override
  String get adminReportStatusActioned => 'Actioned';

  @override
  String get adminReportStatusDismissed => 'Dismissed';

  @override
  String get adminReportTargetMessage => 'Message';

  @override
  String get adminReportTargetPortfolio => 'Portfolio item';

  @override
  String get adminReportDismiss => 'Dismiss';

  @override
  String get adminReportRemove => 'Remove the content';

  @override
  String get adminReportDismissTitle => 'Dismiss this report?';

  @override
  String get adminReportRemoveTitle => 'Remove the reported content?';

  @override
  String get adminReportNote => 'Note';

  @override
  String get adminReportNoteRequired =>
      'A reason is required to remove content.';

  @override
  String adminReportNoteLine(String note) {
    return 'Note: $note';
  }

  @override
  String get adminFilesTitle => 'Files';

  @override
  String get adminFilesEmpty => 'No files.';

  @override
  String get adminFileScanPending => 'Pending';

  @override
  String get adminFileScanClean => 'Clean';

  @override
  String get adminFileScanInfected => 'Infected';

  @override
  String get adminFileScanError => 'Scan error';

  @override
  String get adminFileRescan => 'Rescan';

  @override
  String get adminFilePurposePortfolio => 'Portfolio';

  @override
  String get adminFilePurposeDelivery => 'Delivery';

  @override
  String get adminFilePurposeUgc => 'UGC content';

  @override
  String get adminFilePurposeChat => 'Chat';

  @override
  String adminFileSizeKb(String value) {
    return '$value KB';
  }

  @override
  String adminFileSizeMb(String value) {
    return '$value MB';
  }

  @override
  String adminFileAttempts(int count) {
    return 'Scan attempts: $count';
  }

  @override
  String get adminAuditTitle => 'Audit log';

  @override
  String get adminAuditEmpty => 'No entries.';

  @override
  String get adminAuditEntityType => 'Entity type';

  @override
  String get adminAuditEntityId => 'Entity id';

  @override
  String get adminAuditFilter => 'Filter';

  @override
  String get adminAuditClear => 'Clear filter';

  @override
  String get adminAuditBefore => 'Before';

  @override
  String get adminAuditAfter => 'After';

  @override
  String adminAuditActor(String id) {
    return 'Actor $id';
  }

  @override
  String get errorNothingInEscrow => 'Nothing is left in escrow to refund.';

  @override
  String get errorRefundExceedsBalance =>
      'The amount exceeds what is left in escrow.';

  @override
  String get errorRefundFailed => 'The refund failed at the payment provider.';

  @override
  String get errorPaymentNotRefundable => 'This payment cannot be refunded.';

  @override
  String get errorPaymentRefunded => 'This payment is already refunded.';

  @override
  String get errorDisputeResolved => 'This dispute is already resolved.';

  @override
  String get errorDisputeUnderReview =>
      'This dispute is already being reviewed.';

  @override
  String get errorReportAlreadyResolved => 'This report is already handled.';

  @override
  String get errorContentRemoved => 'This content has already been removed.';

  @override
  String get errorUgcCreatorRefunded =>
      'This creator has already been refunded.';

  @override
  String get errorAlreadyRemoved =>
      'This creator is already removed from the campaign.';

  @override
  String get errorInvalidArgument => 'The request is invalid.';

  @override
  String get settingsPreferences => 'Display';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageSystem => 'System language';

  @override
  String get settingsLanguageFr => 'Français';

  @override
  String get settingsLanguageEn => 'English';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsMyAccount => 'My details';

  @override
  String get settingsMyAccountHint => 'First name, last name and phone.';

  @override
  String get settingsData => 'My data';

  @override
  String get settingsExport => 'Download my data';

  @override
  String get settingsExportHint => 'A JSON file with all your personal data.';

  @override
  String get settingsExportDone => 'File saved.';

  @override
  String get settingsDanger => 'Danger zone';

  @override
  String get settingsDelete => 'Delete my account';

  @override
  String get settingsDeleteTitle => 'Delete your account?';

  @override
  String get settingsDeleteBody =>
      'Your account will be anonymised: this is final. It is refused while bookings, campaigns or funds are still in progress.';

  @override
  String get settingsDeletePassword => 'Password to confirm';

  @override
  String get settingsDeleteConfirm => 'Delete permanently';

  @override
  String get settingsDeleteBlocked => 'Deletion is not possible right now:';

  @override
  String get accountObligationBookings => 'Some bookings are in progress.';

  @override
  String get accountObligationCampaigns => 'Some campaigns are in progress.';

  @override
  String get accountObligationFunds => 'Some funds are still in escrow.';

  @override
  String get accountObligationUnknown => 'A commitment is in progress.';

  @override
  String get accountTitle => 'My details';

  @override
  String get accountFirstName => 'First name';

  @override
  String get accountLastName => 'Last name';

  @override
  String get accountPhone => 'Phone';

  @override
  String get accountSaved => 'Details saved.';

  @override
  String get errorInvalidPassword => 'Incorrect password.';

  @override
  String get notifPrefsTitle => 'Notifications';

  @override
  String get notifPrefsIntro =>
      'Choose how you are notified for each kind of event. E-mails and push notifications reach you even when the app is closed.';

  @override
  String get notifGroupMessages => 'Messages';

  @override
  String get notifGroupMessagesHint => 'New message in a conversation.';

  @override
  String get notifGroupBookings => 'Bookings';

  @override
  String get notifGroupBookingsHint =>
      'Invitations, team replies, confirmation, cancellation and deadline reminders.';

  @override
  String get notifGroupDeliveries => 'Deliveries';

  @override
  String get notifGroupDeliveriesHint =>
      'Files to review, approved or to be revised.';

  @override
  String get notifGroupPayments => 'Payments';

  @override
  String get notifGroupPaymentsHint => 'Funds released or refunded.';

  @override
  String get notifGroupCampaigns => 'UGC campaigns';

  @override
  String get notifGroupCampaignsHint =>
      'Offers, activation, product shipping and content to review.';

  @override
  String get notifGroupDisputes => 'Disputes and reviews';

  @override
  String get notifGroupDisputesHint =>
      'A dispute opened or decided, reviews received.';

  @override
  String get notifGroupAccount => 'Account and moderation';

  @override
  String get notifGroupAccountHint =>
      'Profile verification, rejected files, handled reports, social network to reconnect.';

  @override
  String get notifChannelInApp => 'In the app';

  @override
  String get notifChannelEmail => 'By e-mail';

  @override
  String get notifChannelPush => 'Push notification';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsNotificationsHint =>
      'Choose what to receive in the app, by e-mail or by push.';

  @override
  String get disputeCampaignBody =>
      'A dispute freezes this creator\'s share until the YouGC team decides. The campaign\'s other creators carry on. Try to talk it through in the chat first.';

  @override
  String get disputeOpened => 'Dispute opened. The YouGC team will review it.';

  @override
  String get myReportsTitle => 'My reports';

  @override
  String get myReportsIntro =>
      'The content you reported. The moderation team reviews it and decides.';

  @override
  String get myReportsEmpty => 'You haven\'t reported anything.';

  @override
  String myReportsSentOn(String date) {
    return 'Sent on $date';
  }

  @override
  String get myReportsStatusOpen => 'Under review';

  @override
  String get myReportsStatusActioned => 'Action taken';

  @override
  String get myReportsStatusDismissed => 'No action';

  @override
  String get settingsMyReports => 'My reports';

  @override
  String get settingsMyReportsHint =>
      'See where the content you reported stands.';

  @override
  String get earningsTitle => 'My earnings';

  @override
  String get earningsLinkHint =>
      'Amount received, held in escrow and fees, mission by mission.';

  @override
  String get earningsIntro =>
      'A share is held as soon as the brand has paid, then paid out when its content is approved. All amounts come from the server.';

  @override
  String get earningsEmpty =>
      'No earnings yet: a share appears as soon as a brand has paid for a mission.';

  @override
  String get earningsTotalReleased => 'Already received (net)';

  @override
  String get earningsTotalInEscrow => 'Held, coming up';

  @override
  String get earningsTotalFees => 'Fee withheld';

  @override
  String get earningsTotalRefunded => 'Returned to the brand';

  @override
  String get earningsShares => 'My shares';

  @override
  String get earningsMission => 'Mission';

  @override
  String earningsCampaign(String name) {
    return 'Campaign: $name';
  }

  @override
  String earningsShareAmount(String amount) {
    return 'Share: $amount';
  }

  @override
  String earningsShareFee(String amount) {
    return 'Fee: $amount';
  }

  @override
  String earningsShareNet(String amount) {
    return 'Net received: $amount';
  }

  @override
  String earningsReleasedOn(String date) {
    return 'Paid on $date';
  }

  @override
  String get disputeHistoryTitle => 'Disputes';

  @override
  String get disputeInProgress =>
      'A dispute is in progress: the funds stay frozen until the YouGC team decides.';

  @override
  String disputeOpenedOn(String date) {
    return 'Dispute opened on $date';
  }

  @override
  String disputeDecision(String text) {
    return 'Decision: $text';
  }

  @override
  String get reviewsGivenTitle => 'Reviews you gave';

  @override
  String get reviewsReceivedTitle => 'Reviews you received';

  @override
  String reviewsRating(int rating) {
    return '$rating/5';
  }

  @override
  String get brandHeroSubtitle =>
      'Briefs, creator teams and UGC campaigns: launch your next content in minutes.';

  @override
  String get brandHomeUgcHint => 'Get content from 10 to 120 creators';

  @override
  String get brandHomeCatalogHint =>
      'Discover production types and their rates';

  @override
  String get creatorHeroSubtitle =>
      'Your invitations, missions and earnings, all in one place.';

  @override
  String get creatorHomeEarningsHint =>
      'Track what is paid, pending and released';

  @override
  String get creatorHomeMissionsHint => 'Your current and past bookings';

  @override
  String get creatorHomeOffersHint => 'Campaigns that picked you';

  @override
  String get settingsLanguageAr => 'العربية';

  @override
  String get adminHeroSubtitle =>
      'Overview: creators to approve, disputes and the platform’s money flow.';

  @override
  String get marketUnknownStatus => 'Unknown';

  @override
  String get marketFilterAll => 'All';

  @override
  String get marketAnyRole => 'All roles';

  @override
  String get marketSearchHint => 'Search by keyword';

  @override
  String get marketSearchAction => 'Search';

  @override
  String get marketDateClear => 'Clear the date';

  @override
  String get marketOpenBooking => 'Open the booking';

  @override
  String marketFromPrice(String price) {
    return 'From $price';
  }

  @override
  String marketDeliveryDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Delivered in $days days',
      one: 'Delivered in 1 day',
    );
    return '$_temp0';
  }

  @override
  String marketRevisions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count revisions',
      one: '1 revision',
      zero: 'No revisions',
    );
    return '$_temp0';
  }

  @override
  String get jobStatusOpen => 'Open';

  @override
  String get jobStatusClosed => 'Closed to applications';

  @override
  String get jobStatusFilled => 'Filled';

  @override
  String get jobStatusCancelled => 'Cancelled';

  @override
  String get brandJobsTitle => 'My jobs';

  @override
  String get brandHomeJobsHint => 'Post a job and pick from the applications.';

  @override
  String get brandJobsEmpty => 'No jobs posted';

  @override
  String get brandJobsEmptyHint =>
      'Describe what you need: creators send you their price and delay.';

  @override
  String get jobNew => 'Post a job';

  @override
  String get jobFormNewTitle => 'New job';

  @override
  String get jobFormEditTitle => 'Edit job';

  @override
  String get jobFieldTitle => 'Job title';

  @override
  String get jobFieldDescription => 'Description';

  @override
  String get jobFieldDescriptionHint =>
      'Expected deliverables, tone, references, constraints…';

  @override
  String get jobFieldRole => 'Role needed';

  @override
  String get jobFieldCategory => 'Production type';

  @override
  String get jobFieldBudgetMin => 'Minimum budget';

  @override
  String get jobFieldBudgetMax => 'Maximum budget';

  @override
  String get jobFieldLocation => 'Location';

  @override
  String get jobFieldRemote => 'Can be done remotely';

  @override
  String get jobFieldApplyUntil => 'Applications until';

  @override
  String get jobFieldDueDate => 'Wanted by';

  @override
  String get jobPublish => 'Publish';

  @override
  String get jobSaved => 'Job saved.';

  @override
  String get jobDetailTitle => 'Job';

  @override
  String get jobNotFound => 'This job could not be found.';

  @override
  String get jobNotOpen => 'This job no longer accepts applications.';

  @override
  String jobBudgetLine(String range) {
    return 'Budget: $range';
  }

  @override
  String jobApplyUntilLine(String date) {
    return 'Applications until $date';
  }

  @override
  String get jobRemote => 'Remote possible';

  @override
  String jobApplicationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count applications',
      one: '1 application',
      zero: 'No applications',
    );
    return '$_temp0';
  }

  @override
  String jobApplicationsTitle(int count) {
    return 'Applications ($count)';
  }

  @override
  String get jobApplicationsEmpty => 'No applications yet.';

  @override
  String get jobEdit => 'Edit';

  @override
  String get jobClose => 'Close to applications';

  @override
  String get jobReopen => 'Reopen';

  @override
  String get jobCancel => 'Cancel the job';

  @override
  String get jobCloseConfirmTitle => 'Close to applications?';

  @override
  String get jobCloseConfirmBody =>
      'No more creators will be able to apply. You can reopen it later.';

  @override
  String get jobCancelConfirmTitle => 'Cancel the job?';

  @override
  String get jobCancelConfirmBody =>
      'The job disappears from search and applicants are told. This cannot be undone.';

  @override
  String get jobBoardTitle => 'Open jobs';

  @override
  String get creatorHomeJobsHint => 'Apply to jobs posted by brands.';

  @override
  String get jobBoardEmpty => 'No matching jobs';

  @override
  String get jobBoardEmptyHint =>
      'Try another role or keyword, or come back later.';

  @override
  String get applicationStatusSubmitted => 'Sent';

  @override
  String get applicationStatusShortlisted => 'Shortlisted';

  @override
  String get applicationStatusAccepted => 'Hired';

  @override
  String get applicationStatusRejected => 'Not selected';

  @override
  String get applicationStatusWithdrawn => 'Withdrawn';

  @override
  String get applicationSortReceived => 'Most recent';

  @override
  String get applicationSortPrice => 'Lowest price';

  @override
  String get applicationSortDelay => 'Fastest';

  @override
  String get applicationShortlist => 'Shortlist';

  @override
  String get applicationReject => 'Reject';

  @override
  String get applicationHire => 'Hire';

  @override
  String get applicationHireConfirmTitle => 'Hire this creator?';

  @override
  String get applicationHireConfirmBody =>
      'A booking is created at the proposed price, which you then pay into escrow. The job is closed and the other applicants are declined.';

  @override
  String get applicationRejectConfirmTitle => 'Reject this application?';

  @override
  String get applicationRejectConfirmBody =>
      'The creator is told. This cannot be undone.';

  @override
  String get applicationMine => 'My application';

  @override
  String get applicationWithdraw => 'Withdraw my application';

  @override
  String get applicationWithdrawConfirmTitle => 'Withdraw your application?';

  @override
  String get applicationWithdrawConfirmBody =>
      'The brand will no longer see it. You will not be able to apply to this job again.';

  @override
  String get applyTitle => 'Apply';

  @override
  String get applyHint =>
      'Offer your price and delay, and say why you are the right person.';

  @override
  String get applyFieldPrice => 'Your price';

  @override
  String get applyFieldDays => 'Delay (days)';

  @override
  String get applyFieldMessage => 'Message to the brand';

  @override
  String get applySubmit => 'Send my application';

  @override
  String get applySent => 'Application sent.';

  @override
  String get myApplicationsTitle => 'My applications';

  @override
  String get myApplicationsEmpty => 'No applications';

  @override
  String get myApplicationsEmptyHint => 'Jobs you apply to appear here.';

  @override
  String get gigStatusDraft => 'Draft';

  @override
  String get gigStatusActive => 'Live';

  @override
  String get gigStatusPaused => 'Paused';

  @override
  String get gigStatusArchived => 'Archived';

  @override
  String get gigTierBasic => 'Basic';

  @override
  String get gigTierStandard => 'Standard';

  @override
  String get gigTierPremium => 'Premium';

  @override
  String get gigsBrowseTitle => 'Fixed-price services';

  @override
  String get brandHomeGigsHint => 'Order a fixed-price service in one click.';

  @override
  String get gigsBrowseEmpty => 'No services yet';

  @override
  String get gigsBrowseEmptyHint =>
      'Try another role or keyword, or come back later.';

  @override
  String get gigsMineTitle => 'My services';

  @override
  String get creatorHomeGigsHint => 'Offer fixed-price services with packages.';

  @override
  String get gigsMineEmpty => 'No services';

  @override
  String get gigsMineEmptyHint =>
      'Create a service: brands order it without negotiating.';

  @override
  String get gigNew => 'New service';

  @override
  String get gigDetailTitle => 'Service';

  @override
  String get gigNotFound => 'This service could not be found.';

  @override
  String gigOrdersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count orders',
      one: '1 order',
    );
    return '$_temp0';
  }

  @override
  String get gigFormNewTitle => 'New service';

  @override
  String get gigFormEditTitle => 'Edit service';

  @override
  String get gigFieldTitle => 'Service title';

  @override
  String get gigFieldDescription => 'Description';

  @override
  String get gigFieldDescriptionHint =>
      'What you deliver, your method, what is included.';

  @override
  String get gigFieldRole => 'Role';

  @override
  String get gigFieldCategory => 'Production type';

  @override
  String get gigPackagesTitle => 'Packages';

  @override
  String get gigPackagesHint =>
      'Offer one to three packages. Each has its own price, delay and number of revisions.';

  @override
  String get gigPackagesRequired => 'Turn on at least one package.';

  @override
  String get gigPackageName => 'Package name';

  @override
  String get gigPackageDescription => 'What is included';

  @override
  String get gigPackagePrice => 'Price';

  @override
  String get gigPackageDays => 'Delay (days)';

  @override
  String get gigPackageRevisions => 'Revisions';

  @override
  String get gigSaved => 'Service saved.';

  @override
  String get gigEdit => 'Edit';

  @override
  String get gigPublish => 'Publish';

  @override
  String get gigPause => 'Pause';

  @override
  String get gigArchive => 'Archive';

  @override
  String get gigArchiveConfirmTitle => 'Archive this service?';

  @override
  String get gigArchiveConfirmBody =>
      'It is no longer offered and cannot be edited. Orders in progress are not affected.';

  @override
  String get gigNotOrderable => 'This service is not available for orders.';

  @override
  String get gigChoosePackage => 'Choose a package to order.';

  @override
  String get gigOrder => 'Order';

  @override
  String get gigOrderRequirements => 'Your instructions';

  @override
  String get gigOrderRequirementsHint =>
      'Product, tone, references, special deadlines…';

  @override
  String get gigOrderConfirmTitle => 'Order this package?';

  @override
  String gigOrderConfirmBody(String name, String price) {
    return 'The “$name” package is ordered for $price. A booking is created, which you then pay into escrow.';
  }

  @override
  String get creatorPublicGigs => 'Fixed-price services';

  @override
  String get quoteStatusRequested => 'Requested';

  @override
  String get quoteStatusOffered => 'Offer made';

  @override
  String get quoteStatusAccepted => 'Accepted';

  @override
  String get quoteStatusDeclined => 'Declined';

  @override
  String get quoteStatusWithdrawn => 'Withdrawn';

  @override
  String get quoteStatusExpired => 'Offer expired';

  @override
  String get quotesTitle => 'Quotes';

  @override
  String get brandHomeQuotesHint =>
      'Ask a creator for a custom offer and negotiate in chat.';

  @override
  String get creatorHomeQuotesHint => 'Answer brands\' quote requests.';

  @override
  String get quotesEmpty => 'No quotes';

  @override
  String get quotesEmptyHintBrand =>
      'Open a creator\'s profile and ask for a quote.';

  @override
  String get quotesEmptyHintCreator => 'Brands\' quote requests appear here.';

  @override
  String quoteValidUntil(String date) {
    return 'Offer valid until $date';
  }

  @override
  String get quoteDetailTitle => 'Quote';

  @override
  String get quoteNotFound => 'This quote could not be found.';

  @override
  String get quoteRequestAction => 'Request a quote';

  @override
  String get quoteRequestTitle => 'Quote request';

  @override
  String quoteRequestFor(String name) {
    return 'Quote request to $name';
  }

  @override
  String get quoteRequestHint =>
      'Describe what you need. The creator answers with an offer; you can discuss it in chat.';

  @override
  String get quoteFieldTitle => 'Subject';

  @override
  String get quoteFieldDescription => 'What you need';

  @override
  String get quoteFieldBudget => 'Indicative budget';

  @override
  String get quoteFieldBudgetHint => 'Helps the creator size the offer.';

  @override
  String get quoteRequestSend => 'Send the request';

  @override
  String get quoteRequestSent => 'Request sent.';

  @override
  String quoteBudgetHintLine(String budget) {
    return 'Indicative budget: $budget';
  }

  @override
  String get quoteOfferTitle => 'Creator\'s offer';

  @override
  String get quoteExpiredNote => 'This offer has expired: ask for a new one.';

  @override
  String get quoteWaitingForOffer =>
      'Waiting for the creator\'s offer. You will be notified when it arrives.';

  @override
  String get quoteOpenChat => 'Open the chat';

  @override
  String get quoteAccept => 'Accept the offer';

  @override
  String get quoteAcceptConfirmTitle => 'Accept this offer?';

  @override
  String quoteAcceptConfirmBody(String price) {
    return 'A booking is created at $price. You then pay it into escrow.';
  }

  @override
  String get quoteDecline => 'Decline';

  @override
  String get quoteDeclineConfirmTitle => 'Decline this quote?';

  @override
  String get quoteDeclineConfirmBody =>
      'The other party is told. This cannot be undone.';

  @override
  String get quoteDeclineCreatorConfirmBody =>
      'The brand is told. This cannot be undone.';

  @override
  String get quoteWithdraw => 'Withdraw the request';

  @override
  String get quoteWithdrawConfirmTitle => 'Withdraw this request?';

  @override
  String get quoteWithdrawConfirmBody =>
      'The creator is told. This cannot be undone.';

  @override
  String get quoteOfferFormTitle => 'Your offer';

  @override
  String get quoteOfferEditTitle => 'Update your offer';

  @override
  String get quoteOfferMessage => 'Message';

  @override
  String get quoteOfferValidDays => 'Offer validity (days)';

  @override
  String get quoteOfferValidDaysHint => 'From 1 to 30 days.';

  @override
  String get quoteOfferSend => 'Send the offer';

  @override
  String get quoteOfferResend => 'Send the new offer';

  @override
  String get quoteOfferSent => 'Offer sent.';

  @override
  String get chatTitleQuote => 'Quote';

  @override
  String get notifGroupMarketplace => 'Jobs, services and quotes';

  @override
  String get notifGroupMarketplaceHint =>
      'Applications, service orders and quote exchanges.';

  @override
  String get errorJobNotOpen => 'This job no longer accepts applications.';

  @override
  String get errorJobNotEditable => 'This job can no longer be edited.';

  @override
  String get errorJobNotHiring => 'This job is already filled or cancelled.';

  @override
  String get errorAlreadyApplied => 'You have already applied to this job.';

  @override
  String get errorApplicationNotOpen => 'This application is no longer open.';

  @override
  String get errorRoleMismatch =>
      'Your profile does not include the role this job asks for.';

  @override
  String get errorGigNotAvailable =>
      'This service is no longer available for orders.';

  @override
  String get errorGigArchived => 'An archived service cannot be edited.';

  @override
  String get errorQuoteExpired =>
      'This offer has expired: ask the creator for a new one.';

  @override
  String get errorQuoteNotOffered =>
      'There is no offer to accept on this quote.';

  @override
  String get agencyTitle => 'My agency';

  @override
  String get creatorHomeAgencyHint => 'Team, revenue shares, invitations';

  @override
  String get agencyNoneTitle => 'You don\'t have an agency yet';

  @override
  String get agencyNoneBody =>
      'Create an agency to bring other creators together. You are still booked under your name; each member is paid separately, according to the share you set.';

  @override
  String get agencyFieldName => 'Agency name';

  @override
  String get agencyFieldDescription => 'About the agency';

  @override
  String get agencyCreate => 'Create my agency';

  @override
  String get agencyCreated => 'Agency created';

  @override
  String get agencyInvitationsTitle => 'Invitations received';

  @override
  String agencyInvitationBy(String name) {
    return '$name\'s agency';
  }

  @override
  String get agencyAccept => 'Join';

  @override
  String get agencyDecline => 'Decline';

  @override
  String get agencyJoined => 'You joined the agency';

  @override
  String agencyYourShare(String share) {
    return 'Your revenue share: $share';
  }

  @override
  String get agencyOwnerBadge => 'Owner';

  @override
  String get agencyManagerBadge => 'Account manager';

  @override
  String get agencyInvitedBadge => 'Invited';

  @override
  String get agencyMembersTitle => 'Members';

  @override
  String agencyMemberShare(String share) {
    return '$share of revenue';
  }

  @override
  String get agencyInviteMember => 'Invite a creator';

  @override
  String get agencyInviteTitle => 'Invite to the agency';

  @override
  String get agencyInviteAction => 'Invite';

  @override
  String get agencyInviteSent => 'Invitation sent';

  @override
  String get agencyEditProfile => 'Edit profile';

  @override
  String get agencyEditTitle => 'Agency profile';

  @override
  String get agencyFieldManager => 'Account manager';

  @override
  String get agencyNoManager => 'None';

  @override
  String get agencySaved => 'Agency saved';

  @override
  String get agencySharesTitle => 'Revenue split';

  @override
  String get agencySharesEdit => 'Edit the split';

  @override
  String get agencySharesHint =>
      'Each member is paid separately into their own payout account, with the commission calculated on their own share. A change only applies to future bookings: bookings already made keep their percentages.';

  @override
  String agencyShareField(String name) {
    return '$name\'s share (%)';
  }

  @override
  String agencySharesTotal(String total) {
    return 'Total: $total';
  }

  @override
  String get agencySharesNeedFull => 'The total must be exactly 100%.';

  @override
  String get agencySharesInvalid =>
      'Enter a valid percentage (at most two decimals).';

  @override
  String get agencySharesSaved => 'Split saved';

  @override
  String get agencyRemoveMember => 'Remove';

  @override
  String get agencyRemoveConfirmTitle => 'Remove this member?';

  @override
  String get agencyRemoveConfirmBody =>
      'Their share goes back to the owner. Bookings already made keep their percentages.';

  @override
  String get agencyCancelInvite => 'Cancel invitation';

  @override
  String get agencyLeave => 'Leave the agency';

  @override
  String get agencyLeaveConfirmTitle => 'Leave the agency?';

  @override
  String get agencyLeaveConfirmBody =>
      'Your share goes back to the owner. Bookings already made will still pay you your original share.';

  @override
  String get agencyLeft => 'You left the agency';

  @override
  String get agencyPayoutsTitle => 'Agency payouts';

  @override
  String get agencyPayoutsLink => 'See my agency payouts';

  @override
  String get agencyPayoutsEmpty => 'No payouts yet';

  @override
  String get agencyPayoutsEmptyHint =>
      'You will see here what you receive when an agency booking is released.';

  @override
  String agencyPayoutNet(String amount) {
    return 'Received: $amount';
  }

  @override
  String agencyPayoutGross(String amount) {
    return 'Gross share: $amount';
  }

  @override
  String agencyPayoutFee(String amount) {
    return 'Commission: $amount';
  }

  @override
  String get agencyPublicTitle => 'Agency';

  @override
  String agencyManagerLabel(String name) {
    return 'Account manager: $name';
  }

  @override
  String get agencyOwnerOnlyHint => 'Only the owner can change the agency.';

  @override
  String get errorAlreadyInAgency =>
      'This creator already belongs to an agency (or you already have one).';

  @override
  String get errorAlreadyInvited => 'This creator is already invited.';

  @override
  String get errorAgencySharesInvalid =>
      'The split must cover every active member and add up to 100%.';

  @override
  String get errorAgencyMemberNotPayable =>
      'A member with a share has not finished setting up their payout account.';

  @override
  String get errorAgencyOwnerCannotLeave =>
      'The owner cannot leave the agency.';

  @override
  String get errorCurrencyNotSupported =>
      'This currency is not supported (Tunisian dinar or euro).';

  @override
  String get errorAmountPrecisionInvalid =>
      'This amount has too many decimals for its currency (3 for the dinar, 2 for the euro).';

  @override
  String get errorAccountManagerNotMember =>
      'The account manager must be an active member of the agency.';

  @override
  String get agencyInvitationsEmpty => 'No invitations yet';
}
