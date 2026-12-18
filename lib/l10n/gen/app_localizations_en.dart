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
      'This is only possible once the booking is completed (reviews, tips).';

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
  String get adminFilePurposeProject => 'Project';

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

  @override
  String get reviewsTitle => 'Reviews';

  @override
  String get reviewsEmpty => 'No reviews yet';

  @override
  String get reviewsLoadMore => 'Show more reviews';

  @override
  String get reviewsLoadMoreFailed => 'Couldn\'t load more reviews.';

  @override
  String reviewStarsLabel(int rating) {
    return '$rating out of 5 stars';
  }

  @override
  String get reviewReplyHeading => 'Reply';

  @override
  String get reviewReplyAction => 'Reply';

  @override
  String get reviewReplyTitle => 'Reply to this review';

  @override
  String get reviewReplyBody =>
      'Your reply will be public and cannot be edited afterwards.';

  @override
  String get reviewReplyLabel => 'Your reply';

  @override
  String get reviewReplySend => 'Publish reply';

  @override
  String get reviewReplyRequired => 'Write your reply.';

  @override
  String get reviewReplied => 'Reply published.';

  @override
  String get errorReviewAlreadyReplied =>
      'You have already replied to this review.';

  @override
  String get badgeVerified => 'Verified';

  @override
  String get badgeTopCreator => 'Top creator';

  @override
  String get badgeFastResponder => 'Fast responder';

  @override
  String get badgeReliable => 'Reliable';

  @override
  String get badgeVerifiedHint => 'Identity and profile checked by our team.';

  @override
  String get badgeTopCreatorHint =>
      'Highly rated, with several completed missions.';

  @override
  String get badgeFastResponderHint =>
      'Answers invitations in under a day on average.';

  @override
  String get badgeReliableHint =>
      'Almost all missions finish without a dispute.';

  @override
  String get enrichSkills => 'Skills';

  @override
  String get enrichLanguages => 'Spoken languages';

  @override
  String get enrichSectors => 'Industries worked in';

  @override
  String get enrichIntroVideo => 'Watch the intro video';

  @override
  String enrichTurnaround(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    return 'Usual turnaround: $_temp0';
  }

  @override
  String get enrichReliability => 'Reliability';

  @override
  String get enrichReliabilityNone => 'No mission history yet.';

  @override
  String enrichSuccessRate(int percent) {
    return 'Success rate: $percent%';
  }

  @override
  String enrichResponseTime(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours hours',
      one: '1 hour',
      zero: 'under an hour',
    );
    return 'Average response time: $_temp0';
  }

  @override
  String enrichCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count completed missions',
      one: '1 completed mission',
    );
    return '$_temp0';
  }

  @override
  String get enrichCertifications => 'Certifications';

  @override
  String get enrichCaseStudies => 'Case studies';

  @override
  String enrichClient(String name) {
    return 'Client: $name';
  }

  @override
  String get enrichChallenge => 'Challenge';

  @override
  String get enrichSolution => 'Approach';

  @override
  String get enrichResult => 'Result';

  @override
  String get enrichCaseLink => 'View the project';

  @override
  String get enrichLink => 'Skills and references';

  @override
  String get enrichLinkHint =>
      'Skills, languages, certifications, case studies';

  @override
  String get enrichEditTitle => 'Skills and references';

  @override
  String get enrichBasicsTitle => 'About your work';

  @override
  String get enrichSkillsField => 'Skills';

  @override
  String get enrichSkillsHelp => 'Separated by commas (20 at most)';

  @override
  String get enrichLanguagesField => 'Spoken languages';

  @override
  String get enrichSectorsField => 'Industries (8 at most)';

  @override
  String get enrichVideoField => 'Intro video (link)';

  @override
  String get enrichTurnaroundField => 'Usual turnaround (days)';

  @override
  String get enrichCertAdd => 'Add a certification';

  @override
  String get enrichCertName => 'Certification name';

  @override
  String get enrichCertIssuer => 'Issuing body';

  @override
  String get enrichCertYear => 'Year';

  @override
  String get enrichCertUrl => 'Certification link';

  @override
  String get enrichCertsEmpty => 'No certification yet.';

  @override
  String get enrichCaseAdd => 'Add a case study';

  @override
  String get enrichCaseEdit => 'Edit the case study';

  @override
  String get enrichCaseTitleField => 'Title';

  @override
  String get enrichCaseClientField => 'Client';

  @override
  String get enrichCaseChallengeField => 'Context and challenge';

  @override
  String get enrichCaseSolutionField => 'What you did';

  @override
  String get enrichCaseResultField => 'Outcome';

  @override
  String get enrichCaseLinkField => 'Link to the project';

  @override
  String get enrichCasesEmpty => 'No case study yet.';

  @override
  String get enrichDeleteTitle => 'Remove this item?';

  @override
  String get enrichDeleteBody => 'It will disappear from your public profile.';

  @override
  String get errorCertificationLimitReached =>
      'You have reached the maximum of 10 certifications.';

  @override
  String get errorCaseStudyLimitReached =>
      'You have reached the maximum of 10 case studies.';

  @override
  String get sectorFashion => 'Fashion';

  @override
  String get sectorBeauty => 'Beauty';

  @override
  String get sectorFood => 'Food and drink';

  @override
  String get sectorTech => 'Technology';

  @override
  String get sectorTravel => 'Travel and tourism';

  @override
  String get sectorSport => 'Sport';

  @override
  String get sectorHealth => 'Health and wellness';

  @override
  String get sectorHome => 'Home and decor';

  @override
  String get sectorAutomotive => 'Automotive';

  @override
  String get sectorFinance => 'Finance';

  @override
  String get sectorEducation => 'Education';

  @override
  String get sectorEntertainment => 'Entertainment';

  @override
  String get sectorRealEstate => 'Real estate';

  @override
  String get sectorNonprofit => 'Nonprofit';

  @override
  String get sectorOther => 'Other';

  @override
  String get spokenLanguageFr => 'French';

  @override
  String get spokenLanguageAr => 'Arabic';

  @override
  String get spokenLanguageEn => 'English';

  @override
  String get spokenLanguageEs => 'Spanish';

  @override
  String get spokenLanguageDe => 'German';

  @override
  String get spokenLanguageIt => 'Italian';

  @override
  String get spokenLanguageTr => 'Turkish';

  @override
  String get spokenLanguagePt => 'Portuguese';

  @override
  String get spokenLanguageRu => 'Russian';

  @override
  String get spokenLanguageZh => 'Chinese';

  @override
  String get brandPublicTitle => 'Brand profile';

  @override
  String get brandPublicStats => 'At a glance';

  @override
  String brandPublicPublishedJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jobs posted',
      one: '1 job posted',
    );
    return '$_temp0';
  }

  @override
  String brandPublicFilledJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jobs filled',
      one: '1 job filled',
    );
    return '$_temp0';
  }

  @override
  String brandPublicCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count completed bookings',
      one: '1 completed booking',
    );
    return '$_temp0';
  }

  @override
  String brandPublicPaymentDelay(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'within $hours hours',
      one: 'within 1 hour',
      zero: 'within an hour',
    );
    return 'Pays on average $_temp0 of booking';
  }

  @override
  String get brandPublicNoPayment => 'No payment yet: no delay to show.';

  @override
  String get brandPublicJobs => 'Posted jobs';

  @override
  String get brandPublicJobsEmpty => 'No public job right now.';

  @override
  String get brandPublicJobsMore => 'Show more jobs';

  @override
  String get brandPublicNotFound => 'Brand not found.';

  @override
  String get brandPublicLink => 'View the brand';

  @override
  String get creatorsFilterSkill => 'Skill or keyword';

  @override
  String get creatorsFilterLanguage => 'Spoken language';

  @override
  String get creatorsFilterSector => 'Industry experience';

  @override
  String get creatorsFilterTurnaround => 'Longest usual turnaround (days)';

  @override
  String get creatorsFilterMinRating => 'Minimum rating';

  @override
  String creatorsFilterRatingAtLeast(String rating) {
    return '$rating and up';
  }

  @override
  String get collectionsTitle => 'My creators';

  @override
  String get collectionsLinkHint =>
      'Favorites, lists, recently viewed, recommendations';

  @override
  String get collectionsTabForYou => 'For you';

  @override
  String get collectionsTabFavorites => 'Favorites';

  @override
  String get collectionsTabLists => 'Lists';

  @override
  String get collectionsTabRecent => 'Recent';

  @override
  String get collectionsForYouHint =>
      'Verified, available, well-rated creators in the trades you care about.';

  @override
  String get collectionsForYouEmpty => 'No recommendation yet.';

  @override
  String get collectionsFavoritesEmpty =>
      'No favorite yet. Tap the heart on a profile to add one.';

  @override
  String get collectionsRecentEmpty =>
      'You have not viewed any profile recently.';

  @override
  String get collectionsListsEmpty =>
      'No list yet. Create one to group creators.';

  @override
  String get collectionsListEmptyMembers => 'This list is empty.';

  @override
  String get collectionsNewList => 'New list';

  @override
  String get collectionsListName => 'List name';

  @override
  String get collectionsCreate => 'Create';

  @override
  String get collectionsRename => 'Rename';

  @override
  String get collectionsDeleteListTitle => 'Delete this list?';

  @override
  String get collectionsDeleteListBody =>
      'Only the list is deleted, not the creators.';

  @override
  String collectionsListCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count creators',
      one: '1 creator',
      zero: 'No creator',
    );
    return '$_temp0';
  }

  @override
  String get favoriteAdd => 'Add to favorites';

  @override
  String get favoriteRemove => 'Remove from favorites';

  @override
  String get favoriteAdded => 'Added to favorites.';

  @override
  String get favoriteRemoved => 'Removed from favorites.';

  @override
  String get listAddTo => 'Add to a list';

  @override
  String get listAddToTitle => 'Choose a list';

  @override
  String listAdded(String name) {
    return 'Added to “$name”.';
  }

  @override
  String get listRemoveCreator => 'Remove from the list';

  @override
  String get listPickEmpty => 'No list yet: create one.';

  @override
  String get errorFavoriteLimitReached =>
      'You have reached the maximum of 500 favorites.';

  @override
  String get errorListLimitReached =>
      'You have reached the maximum of 20 lists.';

  @override
  String get errorListNameTaken => 'You already have a list with this name.';

  @override
  String get errorListFull => 'This list already holds 200 creators (maximum).';

  @override
  String get errorListNameRequired => 'Give the list a name.';

  @override
  String get creatorsFilterBadge => 'Trust badge';

  @override
  String get projectTitle => 'Project board';

  @override
  String get projectOpenAction => 'Project board';

  @override
  String get projectOpenHint => 'Milestones, tasks and sign-off';

  @override
  String get projectClosedNotice =>
      'The booking is closed: the board is read-only.';

  @override
  String get projectMilestones => 'Milestones';

  @override
  String get projectTasks => 'Tasks';

  @override
  String get projectMilestonesEmptyBrand =>
      'No milestone yet. Add some to frame the project and track its sign-off.';

  @override
  String get projectMilestonesEmptyCreator =>
      'The brand has not added any milestone yet.';

  @override
  String get projectTasksEmpty => 'No task yet.';

  @override
  String projectApprovedCount(int approved, int total) {
    return '$approved of $total milestones approved';
  }

  @override
  String get projectAddMilestone => 'Add a milestone';

  @override
  String get projectEditMilestone => 'Edit the milestone';

  @override
  String get projectMilestoneTitleField => 'Milestone title';

  @override
  String get projectDescriptionField => 'Description';

  @override
  String get projectDueDateField => 'Due date';

  @override
  String projectDueOn(String date) {
    return 'Due $date';
  }

  @override
  String get projectNoDueDate => 'No due date';

  @override
  String get projectOverdue => 'Overdue';

  @override
  String get projectStatusPlanned => 'Planned';

  @override
  String get projectStatusInProgress => 'In progress';

  @override
  String get projectStatusSubmitted => 'To review';

  @override
  String get projectStatusChangesRequested => 'Changes requested';

  @override
  String get projectStatusApproved => 'Approved';

  @override
  String get projectStart => 'Start';

  @override
  String get projectSubmit => 'Submit for approval';

  @override
  String get projectSubmitTitle => 'Submit this milestone';

  @override
  String get projectNoteOptional => 'Message (optional)';

  @override
  String get projectApprove => 'Approve';

  @override
  String get projectApproveTitle => 'Approve this milestone?';

  @override
  String get projectApproveBody =>
      'It will be locked: no more changes afterwards.';

  @override
  String get projectRequestChanges => 'Request changes';

  @override
  String get projectChangesLabel => 'What needs to change';

  @override
  String get projectChangesRequired => 'Explain what needs to change.';

  @override
  String get projectDeleteMilestoneTitle => 'Delete this milestone?';

  @override
  String get projectDeleteMilestoneBody =>
      'Its tasks are kept, without a milestone.';

  @override
  String get projectThread => 'Sign-off thread';

  @override
  String get projectThreadEmpty => 'No message yet.';

  @override
  String get projectCommentLabel => 'Your comment';

  @override
  String get projectCommentSend => 'Send';

  @override
  String projectEventSubmitted(String name) {
    return '$name submitted the milestone';
  }

  @override
  String projectEventApproved(String name) {
    return '$name approved the milestone';
  }

  @override
  String projectEventChanges(String name) {
    return '$name requested changes';
  }

  @override
  String projectEventComment(String name) {
    return '$name commented';
  }

  @override
  String get projectAddTask => 'Add a task';

  @override
  String get projectEditTask => 'Edit the task';

  @override
  String get projectTaskTitleField => 'Task title';

  @override
  String get projectTaskAssignee => 'Assignee';

  @override
  String get projectTaskNobody => 'Nobody';

  @override
  String get projectTaskMilestone => 'Milestone';

  @override
  String get projectTaskNoMilestone => 'No milestone';

  @override
  String get projectTaskTodo => 'To do';

  @override
  String get projectTaskDoing => 'In progress';

  @override
  String get projectTaskDone => 'Done';

  @override
  String get projectTaskStatus => 'Task status';

  @override
  String projectTaskAssignedTo(String name) {
    return 'Assigned to $name';
  }

  @override
  String get projectTaskUnassigned => 'Unassigned';

  @override
  String projectTaskProgress(int done, int total) {
    return '$done of $total tasks done';
  }

  @override
  String get projectDeleteTaskTitle => 'Delete this task?';

  @override
  String get errorProjectClosed =>
      'The booking is closed: the board can no longer be changed.';

  @override
  String get errorMilestoneLocked =>
      'This milestone is approved: it can no longer be changed.';

  @override
  String get errorInvalidMilestoneState =>
      'This action no longer applies to the milestone state. Reload the page.';

  @override
  String get errorProjectForbidden =>
      'You are not allowed to do this on this project.';

  @override
  String get errorAssigneeNotInTeam =>
      'A task can only be assigned to an accepted member of the team.';

  @override
  String get errorMilestoneLimitReached => 'Maximum of 30 milestones reached.';

  @override
  String get errorTaskLimitReached => 'Maximum of 200 tasks reached.';

  @override
  String get notifGroupProject => 'Project';

  @override
  String get notifGroupProjectHint =>
      'Milestones submitted or approved, assigned tasks and deadline reminders.';

  @override
  String get projectFilesTitle => 'Project files';

  @override
  String get projectFilesOpen => 'Shared files';

  @override
  String get projectFilesOpenHint => 'Versions and comments on the video';

  @override
  String get projectFilesEmpty => 'No shared file yet.';

  @override
  String get projectFileAdd => 'Add a file';

  @override
  String get projectFileNameField => 'File name';

  @override
  String get projectFileNoteField => 'Note about this version (optional)';

  @override
  String get projectFileUploading => 'Uploading…';

  @override
  String projectFileVersionLabel(int n) {
    return 'Version $n';
  }

  @override
  String projectFileVersionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count versions',
      one: '1 version',
    );
    return '$_temp0';
  }

  @override
  String projectFileUploadedBy(String name) {
    return 'Uploaded by $name';
  }

  @override
  String get projectFileAddVersion => 'Add a version';

  @override
  String get projectFileDelete => 'Delete the file';

  @override
  String get projectFileDeleteTitle => 'Delete this file?';

  @override
  String get projectFileDeleteBody =>
      'All its versions and their comments will be deleted.';

  @override
  String get projectFileScanPending =>
      'Antivirus scan in progress: the file is not available yet.';

  @override
  String get projectFileScanRejected =>
      'This file was rejected by the antivirus scan.';

  @override
  String get projectFileOpenExternal => 'Open the file';

  @override
  String projectFileOpenComments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comments to handle',
      one: '1 comment to handle',
      zero: 'No comment to handle',
    );
    return '$_temp0';
  }

  @override
  String get fileCommentsTitle => 'Comments';

  @override
  String get fileCommentsEmpty => 'No comment on this version.';

  @override
  String get fileCommentLabel => 'Your comment';

  @override
  String get fileCommentSend => 'Post';

  @override
  String fileCommentAtTime(String time) {
    return 'Attach the current position ($time)';
  }

  @override
  String fileCommentJump(String time) {
    return 'Jump to $time';
  }

  @override
  String get fileCommentResolve => 'Mark as resolved';

  @override
  String get fileCommentReopen => 'Reopen';

  @override
  String get fileCommentResolved => 'Resolved';

  @override
  String get fileCommentDelete => 'Delete the comment';

  @override
  String get mediaPlayerPlay => 'Play';

  @override
  String get mediaPlayerPause => 'Pause';

  @override
  String get mediaPlayerPosition => 'Playback position';

  @override
  String get errorProjectFileNameTaken =>
      'A file already has this name: add a version to it instead.';

  @override
  String get errorProjectFileLimitReached => 'Maximum of 100 files reached.';

  @override
  String get errorProjectFileVersionLimitReached =>
      'Maximum of 50 versions for this file.';

  @override
  String get errorTimecodeNotApplicable =>
      'A position can only be added to a video or a sound.';

  @override
  String get errorCommentLimitReached =>
      'Maximum of 200 comments for this version.';

  @override
  String get errorForeignStorageKey =>
      'This file was not uploaded by you for this project.';

  @override
  String get contractsTitle => 'Contracts';

  @override
  String get contractsOpen => 'Contracts';

  @override
  String get contractsOpenHint => 'Usage rights licences';

  @override
  String get contractsEmptyBrand =>
      'No contract yet. Prepare one for each creator whose content you will use.';

  @override
  String get contractsEmptyCreator =>
      'The brand has not proposed a contract to you yet.';

  @override
  String get contractNew => 'New contract';

  @override
  String contractVersion(int n) {
    return 'Version $n';
  }

  @override
  String get contractStatusDraft => 'Draft';

  @override
  String get contractStatusProposed => 'To sign';

  @override
  String get contractStatusSigned => 'Signed';

  @override
  String get contractStatusDeclined => 'Declined';

  @override
  String get contractStatusWithdrawn => 'Withdrawn';

  @override
  String get contractSignedByBrand => 'Signed by the brand';

  @override
  String get contractSignedByCreator => 'Signed by the creator';

  @override
  String get contractSignaturesTitle => 'Signatures';

  @override
  String get contractNoSignature => 'No signature yet.';

  @override
  String get contractRoleBrand => 'Brand';

  @override
  String get contractRoleCreator => 'Creator';

  @override
  String contractSignatureLine(String role, String name, String date) {
    return '$role: $name, on $date';
  }

  @override
  String get contractFingerprint =>
      'Fingerprint of the signed content (SHA-256)';

  @override
  String get contractFingerprintHelp =>
      'It proves the text has not changed since signing.';

  @override
  String get contractTerms => 'Terms';

  @override
  String get contractScopes => 'Media';

  @override
  String get contractTerritory => 'Territory';

  @override
  String get contractWorldwide => 'Worldwide';

  @override
  String get contractDuration => 'Duration of use';

  @override
  String get contractPerpetual => 'No time limit';

  @override
  String contractMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n months',
      one: '1 month',
    );
    return '$_temp0';
  }

  @override
  String get contractExclusivity => 'Exclusivity';

  @override
  String get contractNoExclusivity => 'None';

  @override
  String get contractFee => 'Fee';

  @override
  String get contractText => 'Contract text';

  @override
  String get contractEdit => 'Edit';

  @override
  String get contractDelete => 'Delete the draft';

  @override
  String get contractDeleteTitle => 'Delete this draft?';

  @override
  String get contractSignAndPropose => 'Sign and propose';

  @override
  String get contractProposeTitle => 'Sign and propose this contract';

  @override
  String get contractProposeBody =>
      'The text will be frozen: any change will need a new version.';

  @override
  String get contractWithdraw => 'Withdraw the proposal';

  @override
  String get contractWithdrawTitle => 'Withdraw this proposal?';

  @override
  String get contractWithdrawBody =>
      'The creator will no longer be able to sign it; you can prepare a new version.';

  @override
  String get contractSign => 'Sign the contract';

  @override
  String get contractSignTitle => 'Sign this contract';

  @override
  String get contractSignBody =>
      'Your name, the date and the text fingerprint will be recorded. This is a simple electronic acceptance, not a qualified electronic signature.';

  @override
  String get contractSignedNameField => 'Your full name';

  @override
  String get contractAcceptCheckbox =>
      'I have read the contract and I accept it.';

  @override
  String get contractAcceptRequired => 'Tick the box to accept.';

  @override
  String get contractDecline => 'Decline';

  @override
  String get contractDeclineTitle => 'Decline this contract';

  @override
  String get contractDeclineReason => 'Reason for declining';

  @override
  String get contractDeclineRequired => 'Explain why you decline.';

  @override
  String contractDeclinedReason(String reason) {
    return 'Reason for declining: $reason';
  }

  @override
  String get contractPdf => 'Download the PDF';

  @override
  String get contractPdfSaved => 'PDF saved.';

  @override
  String get contractFormNewTitle => 'New contract';

  @override
  String get contractFormEditTitle => 'Edit the draft';

  @override
  String get contractFieldCreator => 'Creator';

  @override
  String get contractFieldTemplate => 'Template';

  @override
  String get contractFieldScopes => 'Media of use';

  @override
  String get contractFieldTerritory =>
      'Countries (2-letter codes, comma-separated)';

  @override
  String get contractWorldwideSwitch => 'Worldwide';

  @override
  String get contractPerpetualSwitch => 'No time limit';

  @override
  String get contractFieldMonths => 'Duration (months)';

  @override
  String get contractFieldExclusivityMonths => 'Exclusivity (months, 0 = none)';

  @override
  String get contractFieldExclusivityNote => 'Exclusivity details';

  @override
  String get contractScopesRequired => 'Choose at least one medium.';

  @override
  String get contractCountryInvalid =>
      'Invalid country codes: two capital letters, comma-separated.';

  @override
  String get contractNoTemplates => 'No contract template available yet.';

  @override
  String get contractNoCreators => 'No creator of the team has accepted yet.';

  @override
  String get contractCreateDraft => 'Create the draft';

  @override
  String get contractScopeSocial => 'Social media';

  @override
  String get contractScopeWebsite => 'Website';

  @override
  String get contractScopePaidAds => 'Paid online advertising';

  @override
  String get contractScopePrint => 'Print';

  @override
  String get contractScopeTv => 'TV and cinema';

  @override
  String get contractScopeEmail => 'Email marketing';

  @override
  String get contractScopeInStore => 'In-store';

  @override
  String get errorContractAlreadyExists =>
      'A contract is already in progress for this creator: withdraw or finish it first.';

  @override
  String get errorContractAlreadySigned =>
      'This creator\'s contract is already signed.';

  @override
  String get errorInvalidContractState =>
      'This action no longer applies to the contract state. Reload the page.';

  @override
  String get errorContractTampered =>
      'The contract content changed since it was proposed: it cannot be signed.';

  @override
  String get errorAcceptanceRequired =>
      'You must explicitly accept the contract to sign it.';

  @override
  String get errorCreatorNotInTeam =>
      'A contract can only be made with a team creator who accepted.';

  @override
  String get errorUsageDurationRequired =>
      'Give a duration in months, or choose \"no time limit\".';

  @override
  String get errorDuplicateTerritory => 'A country is listed twice.';

  @override
  String get meetingsTitle => 'Meetings';

  @override
  String get meetingsOpen => 'Meetings';

  @override
  String get meetingsEmpty => 'No meeting planned.';

  @override
  String get meetingAdd => 'Plan a meeting';

  @override
  String get meetingEditTitle => 'Edit the meeting';

  @override
  String get meetingFieldTitle => 'Title';

  @override
  String get meetingFieldDescription => 'Description';

  @override
  String get meetingFieldDate => 'Date';

  @override
  String get meetingFieldTime => 'Time';

  @override
  String get meetingFieldDuration => 'Duration (minutes)';

  @override
  String get meetingFieldGuests => 'Guests';

  @override
  String get meetingFieldLink => 'Video link (optional)';

  @override
  String get meetingLinkHelp =>
      'Without a link, a video room is created for you.';

  @override
  String get meetingBrandAlwaysInvited => 'The brand is always invited.';

  @override
  String get meetingPickDate => 'Pick the date';

  @override
  String get meetingPickTime => 'Pick the time';

  @override
  String get meetingJoin => 'Join the video call';

  @override
  String get meetingAddToCalendar => 'Add to my calendar';

  @override
  String get meetingIcsSaved => 'Calendar file saved.';

  @override
  String get meetingAccept => 'Accept';

  @override
  String get meetingDecline => 'Decline';

  @override
  String get meetingCancel => 'Cancel the meeting';

  @override
  String get meetingCancelTitle => 'Cancel this meeting?';

  @override
  String get meetingCancelBody => 'The guests will be notified.';

  @override
  String get meetingCancelled => 'Cancelled';

  @override
  String meetingMyResponse(String response) {
    return 'Your answer: $response';
  }

  @override
  String get meetingResponseInvited => 'No answer yet';

  @override
  String get meetingResponseAccepted => 'Attending';

  @override
  String get meetingResponseDeclined => 'Not attending';

  @override
  String meetingOrganizedBy(String name) {
    return 'Organized by $name';
  }

  @override
  String meetingWhen(String date, String time, int minutes) {
    return '$date at $time · $minutes min';
  }

  @override
  String get meetingUpcoming => 'Upcoming';

  @override
  String get meetingPast => 'Past';

  @override
  String get errorMeetingInThePast => 'The meeting must start in the future.';

  @override
  String get errorMeetingTooFar =>
      'A meeting cannot be planned more than a year ahead.';

  @override
  String get errorAttendeeNotInTeam =>
      'Only team members who accepted can be invited.';

  @override
  String get errorMeetingNeedsGuests =>
      'Invite at least one other participant.';

  @override
  String get errorMeetingCancelled => 'This meeting is cancelled.';

  @override
  String get errorMeetingLimitReached => 'Maximum of 100 meetings reached.';

  @override
  String get calendarTitle => 'Calendar';

  @override
  String get calendarOpen => 'Project calendar';

  @override
  String get agendaTitle => 'My agenda';

  @override
  String get agendaHint =>
      'Meetings, deadlines and shoots across all your projects';

  @override
  String get calendarEmpty => 'Nothing planned this month.';

  @override
  String get calendarPrevious => 'Previous month';

  @override
  String get calendarNext => 'Next month';

  @override
  String get calendarKindMeeting => 'Meeting';

  @override
  String get calendarKindMilestone => 'Milestone due';

  @override
  String get calendarKindTask => 'Task due';

  @override
  String get calendarKindShoot => 'Shoot';

  @override
  String get calendarAllDay => 'All day';

  @override
  String calendarItemTime(String time, int minutes) {
    return '$time · $minutes min';
  }

  @override
  String calendarDayHeader(String date) {
    return '$date';
  }

  @override
  String get fileVersionDelete => 'Delete this version';

  @override
  String fileVersionDeleteTitle(int n) {
    return 'Delete version $n?';
  }

  @override
  String get fileVersionDeleteBody =>
      'Its comments will be deleted. Other versions stay.';

  @override
  String get fileCommentPageField => 'PDF page (optional)';

  @override
  String fileCommentPageChip(int n) {
    return 'Page $n';
  }

  @override
  String get fileCommentPinChip => 'Pin on the image';

  @override
  String get fileCommentPinHint => 'Tap the image to place a pin.';

  @override
  String get fileCommentPinClear => 'Remove the pin';

  @override
  String get fileCommentPinPlaced => 'The comment will be placed on the pin.';

  @override
  String get fileImageLoadError => 'The image could not be loaded.';

  @override
  String get errorLastVersion =>
      'This is the only version: delete the file instead.';

  @override
  String get errorPageNotApplicable => 'A page can only be added to a PDF.';

  @override
  String get errorPinNotApplicable => 'A pin can only be placed on an image.';

  @override
  String get errorPinIncomplete =>
      'The pin is incomplete: tap the image again.';

  @override
  String get errorOnePositionOnly =>
      'A comment has a single position: a time, a page or a pin.';

  @override
  String meetingConflicts(String names) {
    return 'Already busy at this time: $names';
  }

  @override
  String get calendarViewMonth => 'Month';

  @override
  String get calendarViewWeek => 'Week';

  @override
  String get calendarPreviousWeek => 'Previous week';

  @override
  String get calendarNextWeek => 'Next week';

  @override
  String calendarWeekRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get calendarEmptyWeek => 'Nothing planned this week.';

  @override
  String get projectViewList => 'List';

  @override
  String get projectViewBoard => 'Board';

  @override
  String get projectBoardDropHint =>
      'Drag a task from one column to another to change its status, or tap its status.';

  @override
  String get adminTemplatesTitle => 'Contract templates';

  @override
  String get adminTemplatesHint => 'Text of the usage rights contracts';

  @override
  String get adminTemplatesEmpty => 'No contract template.';

  @override
  String get adminTemplateNew => 'New template';

  @override
  String get adminTemplateEdit => 'Edit the template';

  @override
  String get adminTemplateCode => 'Code (capital letters and _)';

  @override
  String get adminTemplateLanguage => 'Language';

  @override
  String get adminTemplateTitleField => 'Contract title';

  @override
  String get adminTemplateBody => 'Contract text';

  @override
  String get adminTemplateActive => 'Offered to brands';

  @override
  String get adminTemplateInactive => 'Inactive';

  @override
  String get adminTemplateVariables =>
      'Available variables (write them in double curly braces)';

  @override
  String get adminTemplateDeleteTitle => 'Delete this template?';

  @override
  String get adminTemplateDeleteBody =>
      'Contracts already proposed or signed keep their text.';

  @override
  String get errorTemplateUnknownVariable =>
      'The text contains an unknown variable: check the variables in double curly braces.';

  @override
  String get errorTemplateAlreadyExists =>
      'A template already exists with this code in this language.';

  @override
  String get projectBoardColumnEmpty => 'No task';

  @override
  String projectTaskDragHandle(String title) {
    return 'Drag $title';
  }

  @override
  String get calendarDayFree => 'Nothing planned';

  @override
  String get fieldTooShort => 'Text too short.';

  @override
  String get invoicesTitle => 'My documents';

  @override
  String get invoicesLinkHint => 'Commission invoices and payout statements.';

  @override
  String get invoicesIntro =>
      'Every released payment produces a statement; when invoicing is on, the platform’s commission is invoiced. Amounts come from the server.';

  @override
  String get invoicesEmpty => 'No documents yet.';

  @override
  String get invoicesFilterAll => 'All';

  @override
  String get invoicesFilterInvoices => 'Invoices';

  @override
  String get invoicesFilterStatements => 'Statements';

  @override
  String get invoiceKindInvoice => 'Commission invoice';

  @override
  String get invoiceKindStatement => 'Payout statement';

  @override
  String invoiceIssuedOn(String date) {
    return 'Issued on $date';
  }

  @override
  String get invoiceGross => 'Share amount';

  @override
  String get invoiceCommissionHt => 'Commission excluding tax';

  @override
  String invoiceVatLine(String percent) {
    return 'VAT ($percent%)';
  }

  @override
  String get invoiceCommissionTtc => 'Commission including tax';

  @override
  String get invoiceCommissionWithheld => 'Commission withheld';

  @override
  String get invoiceNetPaid => 'Net paid out';

  @override
  String get invoiceRecipient => 'Recipient';

  @override
  String get invoiceStatementNote => 'This statement is not a tax document.';

  @override
  String get invoicePdf => 'Download PDF';

  @override
  String get invoicePdfSaved => 'PDF saved.';

  @override
  String get billingTitle => 'Billing identity';

  @override
  String get billingLinkHint =>
      'Legal name, tax ID and address shown on your documents.';

  @override
  String get billingIntro =>
      'This information appears on your statements and invoices. A document already issued is never changed.';

  @override
  String get billingMissing =>
      'Fill in your billing identity so it appears on your next documents.';

  @override
  String get billingLegalName => 'Legal name or company name';

  @override
  String get billingTaxId => 'Tax ID (optional)';

  @override
  String get billingAddress => 'Address';

  @override
  String get billingCountry => 'Country (2-letter code, e.g. TN)';

  @override
  String get adminInvoicesTitle => 'Invoices and statements';

  @override
  String get adminInvoicesHint =>
      'Every document issued, with continuous numbering.';

  @override
  String get adminSettingInvoicingEnabled =>
      'Invoicing enabled (true or false)';

  @override
  String get adminSettingInvoiceVat => 'VAT applied to the commission (%)';

  @override
  String get adminSettingInvoiceIssuerName => 'Invoicing: issuer’s legal name';

  @override
  String get adminSettingInvoiceIssuerTaxId => 'Invoicing: issuer’s tax ID';

  @override
  String get adminSettingInvoiceIssuerAddress => 'Invoicing: issuer’s address';

  @override
  String get errorInvoicingNotConfigured =>
      'Fill in the issuer’s legal name, tax ID and address before enabling invoicing.';

  @override
  String get errorPayoutProviderMismatch =>
      'The creator’s payout account is with a different payment provider than the one that collected this payment. Funds stay in escrow: please contact support.';

  @override
  String get invoicesFilterCertificates => 'Certificates';

  @override
  String get invoiceKindCertificate => 'Withholding tax certificate';

  @override
  String invoiceWithholdingLine(String percent) {
    return 'Withholding tax ($percent%)';
  }

  @override
  String get invoiceCertificateNote =>
      'Tax withheld from your payout: the platform pays it to the tax authority.';

  @override
  String get earningsTotalWithheld => 'Withholding tax';

  @override
  String earningsShareWithheld(String amount) {
    return 'Withholding tax: $amount';
  }

  @override
  String agencyPayoutWithheld(String amount) {
    return 'Withholding tax: $amount';
  }

  @override
  String get adminCreatorExempt => 'Exempt from withholding';

  @override
  String get adminCreatorExemptTitle => 'Exempt from withholding tax?';

  @override
  String get adminCreatorExemptBody =>
      'This creator will no longer have tax withheld on their next payouts. Shares already released do not change. Grant only against a supporting document.';

  @override
  String get adminCreatorUnexempt => 'Restore withholding';

  @override
  String get adminCreatorUnexemptTitle => 'Restore withholding tax?';

  @override
  String get adminCreatorUnexemptBody =>
      'This creator’s next payouts will have tax withheld again.';

  @override
  String get adminCreatorExemptBadge => 'Exempt from withholding';

  @override
  String get adminSettingWithholdingEnabled =>
      'Withholding tax enabled (true or false)';

  @override
  String get adminSettingWithholdingPercent => 'Withholding tax: rate (%)';

  @override
  String get adminSettingWithholdingBase =>
      'Withholding tax: base (NET or GROSS)';

  @override
  String get errorWithholdingNotConfigured =>
      'Set a withholding rate above 0 first; and disable withholding before setting the rate back to 0.';

  @override
  String get errorWithholdingNeedsInvoicing =>
      'Withholding tax needs invoicing on: enable invoicing first, and do not disable it while withholding is active.';

  @override
  String get walletTitle => 'My wallet';

  @override
  String get walletLinkHint => 'Balance, bank account and withdrawals';

  @override
  String get walletIntro =>
      'Choose how you get paid: automatically to your Stripe account, or into this wallet that you withdraw by bank transfer.';

  @override
  String get walletBalanceTitle => 'Balance';

  @override
  String get walletNoBalance => 'Nothing here yet.';

  @override
  String walletBalanceAvailable(String amount) {
    return 'Available: $amount';
  }

  @override
  String walletPending(String amount) {
    return 'Of which $amount is being withdrawn';
  }

  @override
  String get walletModeTitle => 'Payout mode';

  @override
  String get walletModeStripe => 'Stripe account';

  @override
  String get walletModeWallet => 'Wallet';

  @override
  String get walletModeStripeHint =>
      'Your shares are transferred to your Stripe account automatically as soon as they are released.';

  @override
  String get walletModeWalletHint =>
      'Your shares are added to your balance. You request a withdrawal, then the YouGC team sends you a bank transfer.';

  @override
  String get walletStripeNotReady =>
      'To go back to Stripe, activate your payout account first.';

  @override
  String get walletBankTitle => 'Bank account';

  @override
  String get walletBankNone => 'No account saved.';

  @override
  String walletBankLast4(String last4) {
    return 'Account ending in $last4';
  }

  @override
  String get walletBankAdd => 'Add my account';

  @override
  String get walletBankEdit => 'Change my account';

  @override
  String get walletBankHolder => 'Account holder';

  @override
  String get walletBankName => 'Bank';

  @override
  String get walletBankNumber => 'Account number (RIB or IBAN)';

  @override
  String get walletBankNumberHelp =>
      'Stored encrypted; only the last 4 characters stay visible.';

  @override
  String get walletWithdrawTitle => 'Withdrawal';

  @override
  String get walletWithdrawHelp =>
      'Request all or part of your balance. One request at a time.';

  @override
  String walletWithdrawMin(String amount) {
    return 'Minimum withdrawal: $amount';
  }

  @override
  String get walletWithdrawNeedsBank => 'Save your bank account first.';

  @override
  String get walletWithdrawAction => 'Request a withdrawal';

  @override
  String get walletWithdrawAmount => 'Amount to withdraw';

  @override
  String get walletWithdrawSent =>
      'Request sent. You will be notified once the transfer is made.';

  @override
  String walletOpenBody(String amount) {
    return 'Withdrawal of $amount awaiting transfer.';
  }

  @override
  String get walletCancel => 'Cancel the request';

  @override
  String get walletCancelTitle => 'Cancel this withdrawal?';

  @override
  String get walletCancelBody => 'The amount goes back into your balance.';

  @override
  String get walletHistory => 'History';

  @override
  String get walletHistoryEntries => 'Movements';

  @override
  String get walletHistoryWithdrawals => 'Withdrawals';

  @override
  String get walletHistoryEntriesEmpty => 'No movements yet.';

  @override
  String get walletHistoryWithdrawalsEmpty => 'No withdrawals yet.';

  @override
  String get walletEntryRelease => 'Share released';

  @override
  String get walletEntryHold => 'Withdrawal requested';

  @override
  String get walletEntryReturn => 'Amount returned';

  @override
  String get walletEntryUnknown => 'Movement';

  @override
  String get withdrawalStatusRequested => 'Pending';

  @override
  String get withdrawalStatusPaid => 'Paid';

  @override
  String get withdrawalStatusRejected => 'Rejected';

  @override
  String get withdrawalStatusCancelled => 'Cancelled';

  @override
  String get withdrawalStatusUnknown => 'Unknown status';

  @override
  String withdrawalReference(String reference) {
    return 'Transfer reference: $reference';
  }

  @override
  String withdrawalNote(String note) {
    return 'Note: $note';
  }

  @override
  String get adminWithdrawalsTitle => 'Withdrawals';

  @override
  String get adminWithdrawalsHint => 'Transfers to make to creators';

  @override
  String get adminWithdrawalsEmpty => 'No withdrawals in this list.';

  @override
  String get adminWithdrawalsExport => 'Export as CSV';

  @override
  String get adminWithdrawalsExportSaved =>
      'Export saved. The account number only shows its last 4 characters.';

  @override
  String adminWithdrawalHolder(String name) {
    return 'Holder: $name';
  }

  @override
  String adminWithdrawalBank(String name) {
    return 'Bank: $name';
  }

  @override
  String adminWithdrawalAccount(String number) {
    return 'Account: $number';
  }

  @override
  String get adminWithdrawalMarkPaid => 'Mark as paid';

  @override
  String get adminWithdrawalReject => 'Reject';

  @override
  String get adminWithdrawalPaidTitle => 'Transfer made?';

  @override
  String get adminWithdrawalPaidBody =>
      'Make the transfer from your bank first, then enter its reference. The creator will be notified.';

  @override
  String get adminWithdrawalPaidReference => 'Transfer reference';

  @override
  String get adminWithdrawalPaidRequired => 'Enter the transfer reference.';

  @override
  String get adminWithdrawalRejectTitle => 'Reject this withdrawal?';

  @override
  String get adminWithdrawalRejectBody =>
      'The amount goes back to the creator’s balance, who will see your reason.';

  @override
  String get adminWithdrawalRejectReason => 'Reason';

  @override
  String get adminWithdrawalRejectRequired => 'Enter the reason.';

  @override
  String get earningsGratuity => 'Tip or bonus';

  @override
  String get gratuitySection => 'Tip or bonus';

  @override
  String get gratuityBrandHint =>
      'Thank a team creator: they receive the amount right away, without escrow.';

  @override
  String get gratuityCreatorHint =>
      'What the brand gave you on top of the agreed price.';

  @override
  String get gratuityNone => 'Nothing yet.';

  @override
  String get gratuityAction => 'Give a tip or bonus';

  @override
  String get gratuityTitle => 'Tip or bonus';

  @override
  String get gratuityIntro =>
      'This payment is separate from the booking and goes to the creator as soon as it is confirmed. It is final.';

  @override
  String get gratuityCreator => 'Creator';

  @override
  String get gratuityKind => 'Type';

  @override
  String get gratuityKindTip => 'Tip';

  @override
  String get gratuityKindBonus => 'Bonus';

  @override
  String get gratuityAmount => 'Amount';

  @override
  String get gratuityMessage => 'Message to the creator';

  @override
  String get gratuityFinal => 'Final: a tip cannot be refunded.';

  @override
  String get gratuityPay => 'Pay';

  @override
  String get gratuityPaid => 'Thank you! The creator received their tip.';

  @override
  String get gratuityConfirmTitle => 'Confirm the payment?';

  @override
  String gratuityConfirmBody(String amount) {
    return 'You are about to pay $amount. This payment is final.';
  }

  @override
  String get gratuityConfirmAction => 'Pay now';

  @override
  String get gratuityStatusPending => 'Pending';

  @override
  String get gratuityStatusPaid => 'Paid';

  @override
  String get gratuityStatusFailed => 'Failed';

  @override
  String get retainersTitle => 'Monthly retainers';

  @override
  String get brandHomeRetainersHint => 'A fixed monthly fee with a creator';

  @override
  String get creatorHomeRetainersHint => 'Your monthly retainers with brands';

  @override
  String get retainersEmptyBrand =>
      'No retainers. Propose one from a creator’s profile.';

  @override
  String get retainersEmptyCreator => 'No retainers yet.';

  @override
  String get retainersFilterAll => 'All';

  @override
  String get retainerStatusProposed => 'Proposed';

  @override
  String get retainerStatusActive => 'Active';

  @override
  String get retainerStatusDeclined => 'Declined';

  @override
  String get retainerStatusEnded => 'Ended';

  @override
  String get retainerStatusUnknown => 'Unknown status';

  @override
  String retainerMonthly(String amount) {
    return '$amount per month';
  }

  @override
  String retainerFrom(String date) {
    return 'From $date';
  }

  @override
  String retainerUntil(String date) {
    return 'Until $date';
  }

  @override
  String retainerNext(String date) {
    return 'Next month due on $date';
  }

  @override
  String retainerDelivery(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Delivery within $days days',
      one: 'Delivery within 1 day',
    );
    return '$_temp0';
  }

  @override
  String get retainerTitle => 'Monthly retainer';

  @override
  String retainerWithCreator(String name) {
    return 'With $name';
  }

  @override
  String retainerWithBrand(String name) {
    return 'With $name';
  }

  @override
  String retainerEndedReason(String reason) {
    return 'Ended: $reason';
  }

  @override
  String get retainerManualPayBrand =>
      'Each month a booking is created and you pay it yourself (secure escrow). Nothing is charged automatically.';

  @override
  String get retainerManualPayCreator =>
      'Each month the brand receives a booking to pay; you are paid as usual, through escrow.';

  @override
  String get retainerAccept => 'Accept';

  @override
  String get retainerDecline => 'Decline';

  @override
  String get retainerDeclineTitle => 'Decline this retainer?';

  @override
  String get retainerDeclineBody => 'The brand will be notified.';

  @override
  String get retainerWithdraw => 'Withdraw the proposal';

  @override
  String get retainerEndAction => 'End the retainer';

  @override
  String get retainerEndTitle => 'End this retainer?';

  @override
  String get retainerEndBody =>
      'No more bookings will be created. Months already created stay due.';

  @override
  String get retainerEndReason => 'Reason (optional)';

  @override
  String get retainerCycles => 'Months created';

  @override
  String get retainerNoCycle => 'No month created yet.';

  @override
  String get retainerCycleBrand => 'This month’s booking to pay';

  @override
  String get retainerCycleCreator => 'This month’s booking';

  @override
  String get retainerProposeAction => 'Propose a monthly retainer';

  @override
  String get retainerFormTitle => 'Propose a retainer';

  @override
  String retainerFormFor(String name) {
    return 'For $name';
  }

  @override
  String get retainerFormHint =>
      'The creator accepts or declines. Once accepted, a booking is created every month.';

  @override
  String get retainerFieldTitle => 'Title';

  @override
  String get retainerFieldDescription => 'What is delivered each month';

  @override
  String get retainerFieldAmount => 'Monthly amount';

  @override
  String get retainerFieldDelivery => 'Delivery time (days)';

  @override
  String get retainerFieldStart => 'First month';

  @override
  String get retainerFieldEnd => 'End of the retainer';

  @override
  String get retainerStartRequired => 'Choose the start date.';

  @override
  String get retainerPropose => 'Send the proposal';

  @override
  String get adminSettingWalletMinWithdrawal =>
      'Minimum wallet withdrawal (0 = none)';

  @override
  String get adminSettingGratuityCommission =>
      'Commission on tips and bonuses (%)';

  @override
  String get errorStripeAccountNotReady =>
      'Your Stripe account is not active yet: finish setting it up before choosing it.';

  @override
  String get errorBankAccountInvalid => 'This account number is not valid.';

  @override
  String get errorBankAccountRequired => 'Save your bank account first.';

  @override
  String get errorWithdrawalBelowMinimum =>
      'This amount is below the minimum withdrawal.';

  @override
  String get errorInsufficientBalance =>
      'Your balance is not enough for this amount.';

  @override
  String get errorWithdrawalAlreadyOpen =>
      'A withdrawal request is already pending.';

  @override
  String get errorWithdrawalNotOpen => 'This request has already been handled.';

  @override
  String get errorCreatorNotInBooking =>
      'This creator is not part of this booking’s team.';

  @override
  String get errorRetainerStartInThePast =>
      'The start date cannot be in the past.';

  @override
  String get errorRetainerEndInvalid => 'The end must come after the start.';

  @override
  String get errorRetainerNotEndable => 'This retainer can no longer be ended.';

  @override
  String get errorRetainerNotProposed =>
      'This proposal has already been answered.';

  @override
  String get retainerProposed => 'Proposal sent.';

  @override
  String get subscriptionTitle => 'My subscription';

  @override
  String get brandHomeSubscriptionHint => 'A plan to lower the commission';

  @override
  String get subscriptionIntro =>
      'A plan sets the platform commission on your payments for one month. You pay one month at a time, with no automatic charge.';

  @override
  String get subscriptionCurrentTitle => 'Current plan';

  @override
  String get subscriptionNone =>
      'No plan running: the standard commission applies.';

  @override
  String subscriptionPeriod(String start, String end) {
    return 'From $start to $end';
  }

  @override
  String subscriptionNextPaid(String start, String end) {
    return 'Next month already paid: from $start to $end';
  }

  @override
  String subscriptionEffectiveRate(String percent) {
    return 'Commission applied to your payments: $percent%';
  }

  @override
  String subscriptionStandardRate(String percent) {
    return 'Standard commission: $percent%';
  }

  @override
  String get subscriptionPlansTitle => 'Plans';

  @override
  String get subscriptionPlansNone => 'No plan is offered at the moment.';

  @override
  String subscriptionPlanPrice(String price) {
    return '$price per month';
  }

  @override
  String subscriptionPlanRate(String percent) {
    return 'Commission: $percent%';
  }

  @override
  String get subscriptionSubscribe => 'Subscribe for one month';

  @override
  String get subscriptionRenew => 'Renew for one month';

  @override
  String get subscriptionChangeLater =>
      'You can switch plan once the paid period ends.';

  @override
  String get subscriptionConfirmTitle => 'Confirm the payment?';

  @override
  String subscriptionConfirmBody(String plan, String amount) {
    return 'You are about to pay $amount for one month of the $plan plan. There is no automatic charge: you renew yourself at the end of the month.';
  }

  @override
  String get subscriptionConfirmAction => 'Pay now';

  @override
  String get subscriptionPaid => 'Thank you! Your plan is active.';

  @override
  String get subscriptionStatusPending => 'Awaiting payment';

  @override
  String get subscriptionStatusActive => 'Active';

  @override
  String get subscriptionStatusFailed => 'Failed';

  @override
  String get subscriptionStatusExpired => 'Ended';

  @override
  String get subscriptionStatusUnknown => 'Unknown';

  @override
  String get adminPlansTitle => 'Subscription plans';

  @override
  String get adminPlansHint =>
      'Monthly price and commission applied to subscribed brands';

  @override
  String get adminPlansEmpty => 'No plan yet.';

  @override
  String get adminPlanNew => 'New plan';

  @override
  String get adminPlanEdit => 'Edit plan';

  @override
  String get adminPlanCode => 'Code';

  @override
  String get adminPlanCodeRule => 'Lowercase letters, digits, - and _ only.';

  @override
  String get adminPlanName => 'Name';

  @override
  String get adminPlanDescription => 'Description';

  @override
  String get adminPlanPrice => 'Monthly price';

  @override
  String get adminPlanCommission => 'Commission (%)';

  @override
  String get adminPlanSort => 'Display order';

  @override
  String get adminPlanActive => 'Offered to brands';

  @override
  String get adminPlanInactive => 'Disabled';

  @override
  String get adminPlanSaved => 'Plan saved.';

  @override
  String get adminPlanFrozenHint =>
      'Periods already paid keep their price and rate; only future subscriptions change.';

  @override
  String get adminSubscriptionsTitle => 'Brand subscriptions';

  @override
  String get adminSubscriptionsHint => 'Who is subscribed to which plan';

  @override
  String get adminSubscriptionsEmpty => 'No subscription.';

  @override
  String get errorPlanCodeTaken => 'This code is already used by another plan.';

  @override
  String get errorPlanNotAvailable => 'This plan is no longer offered.';

  @override
  String get errorSubscriptionActive =>
      'A plan is already running: you can switch once the paid period ends.';

  @override
  String get errorSubscriptionAlreadyRenewed =>
      'The next month is already paid.';

  @override
  String get homeGreeting => 'Hello';

  @override
  String get commonSeeAll => 'See all';

  @override
  String get brandHeroTitle => 'Launch your next production';

  @override
  String get brandHomeShortcutsTitle => 'Shortcuts';

  @override
  String get brandHomeCategoriesTitle => 'What do you want to produce?';

  @override
  String get jobSectionNeed => 'The need';

  @override
  String get jobSectionBudget => 'Budget and place';

  @override
  String get jobSectionSchedule => 'Schedule';

  @override
  String get quoteSectionProject => 'Your project';

  @override
  String get quoteSectionBudget => 'Indicative budget';

  @override
  String get billingSectionIdentity => 'Billing identity';

  @override
  String get billingSectionAddress => 'Address and country';

  @override
  String get gigSectionOffer => 'Your offer';

  @override
  String get profileSectionIdentity => 'Identity';

  @override
  String get profileSectionRoles => 'Skills and roles';

  @override
  String get profileSectionAbout => 'About you';

  @override
  String get profileSectionRates => 'Rates and experience';

  @override
  String get brandSectionCompany => 'Your company';

  @override
  String get brandSectionPresentation => 'Presentation';

  @override
  String get brandSectionBudget => 'Default budget';

  @override
  String get adminSettingSection => 'Change a setting';

  @override
  String get retainerSectionOffer => 'The engagement';

  @override
  String get retainerSectionTerms => 'Monthly fee';

  @override
  String get retainerSectionSchedule => 'Schedule';

  @override
  String get contractSectionParties => 'Creator and template';

  @override
  String get contractSectionUsage => 'Media and territory';

  @override
  String get contractSectionDuration => 'Usage duration';

  @override
  String get contractSectionExclusivity => 'Exclusivity';

  @override
  String get agencySectionIdentity => 'Agency identity';

  @override
  String get agencySectionManager => 'Account manager';

  @override
  String get ugcSectionAudience => 'Network and audience';

  @override
  String get ugcSectionOffer => 'Rate and terms';

  @override
  String get ugcSectionTopics => 'Topics and themes';

  @override
  String get ugcBriefSectionContent => 'The brief';

  @override
  String get adminPlanSectionIdentity => 'Plan';

  @override
  String get adminPlanSectionPricing => 'Price and commission';

  @override
  String get adminTemplateSectionIdentity => 'Identification';

  @override
  String get adminTemplateSectionText => 'Contract text';

  @override
  String get adminTeamSectionIdentity => 'Team';

  @override
  String get gratuitySectionWho => 'For whom';

  @override
  String get gratuitySectionAmount => 'Amount and message';

  @override
  String get creatorProfileGroupPublic => 'My showcase';

  @override
  String get creatorProfileGroupMoney => 'My money';

  @override
  String get contentWelcomeTitle =>
      'Find the right creatives. Pay with confidence.';

  @override
  String get contentWelcomeSubtitle =>
      'Photo and video productions, UGC campaigns and consulting missions: payment stays in escrow until the delivery is approved.';

  @override
  String get contentHowTitle => 'How it works';

  @override
  String get contentStep1Title => 'Describe your project';

  @override
  String get contentStep1Body =>
      'A guided brief, and the platform suggests suitable creatives.';

  @override
  String get contentStep2Title => 'Pick your team';

  @override
  String get contentStep2Body =>
      'Verified profiles, reviews, rates and availability before you book.';

  @override
  String get contentStep3Title => 'Pay into escrow';

  @override
  String get contentStep3Body =>
      'Funds are held and only released once you approve.';

  @override
  String get contentStep4Title => 'Receive and approve';

  @override
  String get contentStep4Body =>
      'Files delivered on the platform, revisions available, review at the end.';

  @override
  String get contentForBrands => 'For brands';

  @override
  String get contentForCreators => 'For creators';

  @override
  String get contentForCreatorsBody =>
      'Get missions, deliver your files and get paid directly.';

  @override
  String get contentForBrandsBody =>
      'Book a team or launch a campaign with 10 to 120 creators.';

  @override
  String get contentRolesTitle => 'Disciplines';

  @override
  String get contentResourcesTitle => 'Resources';

  @override
  String get contentResourcesSubtitle =>
      'Practical guides for brands and creators.';

  @override
  String get contentFaqTitle => 'Frequently asked questions';

  @override
  String get contentHelpTitle => 'Help';

  @override
  String get contentHelpSubtitle => 'Answers to the most common questions.';

  @override
  String get contentLegalTerms => 'Terms of use';

  @override
  String get contentLegalPrivacy => 'Privacy policy';

  @override
  String get contentCategoryAll => 'All';

  @override
  String get contentCategoryPayment => 'Payment';

  @override
  String get contentCategoryCreators => 'Creators';

  @override
  String get contentCategoryBrands => 'Brands';

  @override
  String get contentCategoryBookings => 'Bookings';

  @override
  String get contentCategoryAccount => 'Account';

  @override
  String get contentCategoryGeneral => 'General';

  @override
  String get contentEmpty => 'Nothing to show yet.';

  @override
  String get contentFallbackNotice =>
      'This text is not available in your language yet: the French version is shown.';

  @override
  String contentPublishedOn(String date) {
    return 'Published on $date';
  }

  @override
  String get contentFindCreators => 'Find creators';

  @override
  String get contentLegalHint =>
      'By creating an account you accept our terms of use and privacy policy.';

  @override
  String get contentBack => 'Back to home';

  @override
  String get contentSettingsHelp => 'Help and legal information';

  @override
  String get adminContentTitle => 'Public content';

  @override
  String get adminContentEntry =>
      'Public content (legal, FAQ, resources, disciplines)';

  @override
  String get adminContentNew => 'New page';

  @override
  String get adminContentEdit => 'Edit page';

  @override
  String get adminContentKind => 'Kind';

  @override
  String get adminContentKindLegal => 'Legal';

  @override
  String get adminContentKindFaq => 'FAQ';

  @override
  String get adminContentKindArticle => 'Resource';

  @override
  String get adminContentKindRole => 'Discipline';

  @override
  String get adminContentSlug => 'Short identifier';

  @override
  String get adminContentSlugHelp =>
      'Letters, digits, hyphen and underscore. Cannot change after creation.';

  @override
  String get adminContentLanguage => 'Language';

  @override
  String get adminContentTitleField => 'Title';

  @override
  String get adminContentSummary => 'Summary (optional)';

  @override
  String get adminContentBody => 'Text';

  @override
  String get adminContentBodyHelp =>
      '“## ” for a heading, “- ” for a bullet, blank line between paragraphs.';

  @override
  String get adminContentCategory => 'Category (optional)';

  @override
  String get adminContentOrder => 'Display order';

  @override
  String get adminContentPublished => 'Published';

  @override
  String get adminContentDraft => 'Draft';

  @override
  String get adminContentDeleteTitle => 'Delete this page?';

  @override
  String get adminContentDeleteBody =>
      'No one will be able to see it any more.';

  @override
  String get adminContentSaved => 'Page saved.';

  @override
  String get adminContentEmpty => 'No page in this kind.';

  @override
  String get adminContentHint =>
      'Legal texts, FAQ, resources and discipline pages';

  @override
  String get adminContentSectionIdentity => 'Identification';

  @override
  String get adminContentSectionText => 'Text';

  @override
  String get adminContentSectionDisplay => 'Display';

  @override
  String get errorContentAlreadyExists =>
      'A page already exists with this kind, identifier and language.';

  @override
  String get supportTitle => 'Support';

  @override
  String get supportMyTickets => 'My requests';

  @override
  String get supportNew => 'New request';

  @override
  String get supportEmpty => 'No request yet.';

  @override
  String get supportEmptyHint =>
      'Check the help first: the answer may be there.';

  @override
  String get supportContactTeam => 'Contact the team';

  @override
  String get supportOpenHelp => 'See the help';

  @override
  String get supportFieldCategory => 'Topic';

  @override
  String get supportCategoryGeneral => 'General question';

  @override
  String get supportCategoryPayment => 'Payment';

  @override
  String get supportCategoryAccount => 'Account';

  @override
  String get supportCategoryTechnical => 'Technical problem';

  @override
  String get supportCategoryMediation => 'Mediation';

  @override
  String get supportFieldSubject => 'Subject';

  @override
  String get supportFieldBody => 'Your message';

  @override
  String get supportSend => 'Send';

  @override
  String get supportReplyLabel => 'Your reply';

  @override
  String get supportLinkedBooking => 'Linked to a booking';

  @override
  String get supportOpenBooking => 'See the booking';

  @override
  String get supportStatusOpen => 'Waiting for the team';

  @override
  String get supportStatusAnswered => 'The team replied';

  @override
  String get supportStatusClosed => 'Closed';

  @override
  String get supportClose => 'Close the request';

  @override
  String get supportReopen => 'Reopen';

  @override
  String get supportCloseTitle => 'Close this request?';

  @override
  String get supportCloseBody => 'You can reopen it afterwards.';

  @override
  String get supportTeam => 'YouGC team';

  @override
  String get supportYou => 'You';

  @override
  String get supportClosedNotice =>
      'This request is closed. Reopen it to keep writing.';

  @override
  String get supportMediationTitle => 'Request a mediation';

  @override
  String get supportMediationIntro =>
      'A team member helps you and the other party find an agreement before a dispute is opened. No funds are frozen or moved.';

  @override
  String get supportMediationHint =>
      'A disagreement? Ask the team for help before opening a dispute.';

  @override
  String get supportRequester => 'Requester';

  @override
  String get supportNeedsBooking =>
      'A mediation is about a booking: open it from the booking’s page.';

  @override
  String get adminSupportTitle => 'Support';

  @override
  String get adminSupportHint => 'Requests from brands and creators';

  @override
  String get adminSupportEmpty => 'No request in this state.';

  @override
  String get errorSupportTicketClosed => 'This request is closed.';

  @override
  String get errorSupportTicketLimit =>
      'You already have 5 open requests: wait for an answer or close one.';

  @override
  String get errorSupportTicketFull =>
      'This conversation is full: open a new request.';

  @override
  String get errorMediationNeedsBooking => 'A mediation is about a booking.';

  @override
  String get errorMediationAlreadyOpen =>
      'A mediation is already open for this booking.';

  @override
  String get errorSupportForbidden =>
      'This action is not available for your account.';

  @override
  String get onboardingTitle => 'Getting started';

  @override
  String onboardingProgress(int done, int total) {
    return '$done of $total steps done';
  }

  @override
  String get onboardingStepDone => 'Done';

  @override
  String get onboardingStepTodo => 'To do';

  @override
  String get onboardingCreatorProfileTitle => 'Complete your profile';

  @override
  String get onboardingCreatorProfileHint =>
      'A bio and your city reassure brands.';

  @override
  String get onboardingPortfolioTitle => 'Add your portfolio';

  @override
  String get onboardingPortfolioHint =>
      'Show at least one recent piece of work.';

  @override
  String get onboardingRatesTitle => 'Set your rates';

  @override
  String get onboardingRatesHint => 'A range helps brands find you.';

  @override
  String get onboardingPayoutTitle => 'Set up your payout';

  @override
  String get onboardingPayoutHint => 'To get paid at the end of each mission.';

  @override
  String get onboardingVerifiedTitle => 'Profile validated by the team';

  @override
  String get onboardingVerifiedHint =>
      'We review your profile and notify you as soon as it is done.';

  @override
  String get onboardingBrandProfileTitle => 'Introduce your brand';

  @override
  String get onboardingBrandProfileHint =>
      'Your industry and a short description.';

  @override
  String get onboardingFirstProjectTitle => 'Start your first project';

  @override
  String get onboardingFirstProjectHint => 'A production, a job or a campaign.';

  @override
  String get onboardingFirstPaymentTitle => 'Pay through escrow';

  @override
  String get onboardingFirstPaymentHint =>
      'Your money is protected until delivery.';

  @override
  String get rewardsTitle => 'Offers and referrals';

  @override
  String get rewardsIntro =>
      'A promo code or a referral lowers the platform commission on your next payments. A payment already created keeps its rate.';

  @override
  String get rewardsAppliedLabel => 'Commission applied';

  @override
  String rewardsStandardCaption(String percent) {
    return 'Standard commission: $percent%';
  }

  @override
  String get rewardsPromoSection => 'Promo code';

  @override
  String get rewardsPromoField => 'Promo code';

  @override
  String get rewardsPromoAction => 'Activate the code';

  @override
  String get rewardsPromoDone => 'Code activated.';

  @override
  String get rewardsGrantsTitle => 'My discounts';

  @override
  String get rewardsGrantsEmpty => 'No discount yet.';

  @override
  String get rewardsGrantPromo => 'Promo code';

  @override
  String get rewardsGrantReferral => 'Referral';

  @override
  String get rewardsGrantActive => 'Active';

  @override
  String get rewardsGrantEnded => 'Ended';

  @override
  String rewardsGrantPeriod(String start, String end) {
    return 'From $start to $end';
  }

  @override
  String rewardsGrantRate(String percent) {
    return 'Commission at $percent%';
  }

  @override
  String get rewardsReferralTitle => 'Referral';

  @override
  String get rewardsReferralCode => 'My referral code';

  @override
  String get rewardsReferralCopy => 'Copy the code';

  @override
  String get rewardsReferralCopied => 'Code copied.';

  @override
  String rewardsReferralStats(int referred, int rewarded) {
    return '$referred brands referred, $rewarded rewarded';
  }

  @override
  String rewardsReferralReward(String percent, int days) {
    return 'Reward: commission at $percent% for $days days for you and your referral, from their first payment.';
  }

  @override
  String get rewardsReferralNoReward =>
      'Referrals do not offer a reward at the moment.';

  @override
  String get rewardsReferralApplyTitle => 'I have a referral code';

  @override
  String get rewardsReferralApplyField => 'Referrer’s code';

  @override
  String get rewardsReferralApplyAction => 'Confirm';

  @override
  String get rewardsReferralApplied => 'Referrer saved.';

  @override
  String get rewardsReferralAlready => 'You already have a referrer.';

  @override
  String get adminPromoTitle => 'Promo codes';

  @override
  String get adminPromoHint => 'Commission discounts offered to brands';

  @override
  String get adminPromoNew => 'New code';

  @override
  String get adminPromoEdit => 'Edit the code';

  @override
  String get adminPromoEmpty => 'No promo code.';

  @override
  String get adminPromoSaved => 'Code saved.';

  @override
  String get adminPromoCode => 'Code';

  @override
  String get adminPromoCodeRule =>
      'Letters, digits, hyphen or underscore (3 to 40).';

  @override
  String get adminPromoName => 'Name';

  @override
  String get adminPromoPercent => 'Commission applied (%)';

  @override
  String get adminPromoDays => 'Discount duration (days)';

  @override
  String get adminPromoMax => 'Maximum uses';

  @override
  String get adminPromoFrom => 'Valid from';

  @override
  String get adminPromoUntil => 'Valid until';

  @override
  String get adminPromoActive => 'Active';

  @override
  String get adminPromoInactive => 'Disabled';

  @override
  String get adminPromoFrozenHint =>
      'Editing a code does not change discounts already granted.';

  @override
  String adminPromoUsed(int count) {
    return '$count uses';
  }

  @override
  String adminPromoUsedMax(int count, int max) {
    return '$count of $max uses';
  }

  @override
  String adminPromoDuration(int days) {
    return '$days days of discount';
  }

  @override
  String get adminPromoSectionIdentity => 'Code';

  @override
  String get adminPromoSectionOffer => 'Discount';

  @override
  String get adminPromoSectionLimits => 'Validity and limit';

  @override
  String get adminPromoReferrals => 'Referrals';

  @override
  String get adminReferralsTitle => 'Referrals';

  @override
  String get adminReferralsEmpty => 'No referral.';

  @override
  String adminReferralLine(String referrer, String referred) {
    return '$referrer referred $referred';
  }

  @override
  String get adminReferralRewarded => 'Rewarded';

  @override
  String get adminReferralPending => 'Pending';

  @override
  String get adminSettingReferralDays =>
      'Referral: reward duration in days (0 = no reward)';

  @override
  String get adminSettingReferralPercent =>
      'Referral: commission during the reward (%)';

  @override
  String get errorPromoCodeNotFound => 'This promo code does not exist.';

  @override
  String get errorPromoCodeNotAvailable =>
      'This code is not available right now.';

  @override
  String get errorPromoCodeUsed => 'You already used this code.';

  @override
  String get errorPromoCodeExhausted =>
      'This code has reached its maximum number of uses.';

  @override
  String get errorPromoCodeTaken => 'This code already exists.';

  @override
  String get errorPromoWindowInvalid =>
      'The end date must come after the start date.';

  @override
  String get errorReferralCodeNotFound => 'This referral code does not exist.';

  @override
  String get errorReferralOwnCode => 'You cannot use your own code.';

  @override
  String get errorReferralAlreadyApplied => 'You already have a referrer.';

  @override
  String get errorReferralTooLate =>
      'A referral code must be entered before the first payment.';

  @override
  String rewardsPercentValue(String percent) {
    return '$percent%';
  }

  @override
  String get adminUsersTitle => 'Accounts';

  @override
  String get adminUsersHint => 'Search, suspend or reactivate an account';

  @override
  String get adminUsersSearch => 'Search (e-mail, name, company)';

  @override
  String get adminUsersEmpty => 'No account matches this search.';

  @override
  String get adminUsersFilterAll => 'All';

  @override
  String get adminUserStatusActive => 'Active';

  @override
  String get adminUserStatusSuspended => 'Suspended';

  @override
  String get adminUserStatusDeleted => 'Deleted';

  @override
  String get adminUserEmailVerified => 'E-mail verified';

  @override
  String get adminUserEmailNotVerified => 'E-mail not verified';

  @override
  String adminUserLastLogin(String date) {
    return 'Last sign-in: $date';
  }

  @override
  String get adminUserNeverLoggedIn => 'Never signed in';

  @override
  String get adminRoleSuper => 'Super administrator';

  @override
  String get adminRoleSupport => 'Support';

  @override
  String get adminRoleFinance => 'Finance';

  @override
  String get adminRoleModeration => 'Moderation';

  @override
  String get adminRoleSuperDesc =>
      'Full access: settings, catalogue, audit log and administrator management.';

  @override
  String get adminRoleSupportDesc =>
      'Reads accounts, answers support tickets and edits public content.';

  @override
  String get adminRoleFinanceDesc =>
      'Payments, withdrawals, invoices, subscriptions, promo codes and disputes.';

  @override
  String get adminRoleModerationDesc =>
      'Verifies creators, handles reports, suspends accounts and follows disputes.';

  @override
  String adminMoreRole(String role) {
    return 'Your role: $role';
  }

  @override
  String get adminUserDetailTitle => 'Account';

  @override
  String get adminUserFieldEmail => 'E-mail';

  @override
  String get adminUserFieldType => 'Account type';

  @override
  String get adminUserFieldName => 'Name';

  @override
  String get adminUserFieldPhone => 'Phone';

  @override
  String get adminUserFieldCreated => 'Signed up';

  @override
  String get adminUserFieldLastLogin => 'Last sign-in';

  @override
  String get adminUserFieldVerification => 'Creator profile verification';

  @override
  String get adminUserFieldRole => 'Administrator role';

  @override
  String get adminUserSuspend => 'Suspend';

  @override
  String get adminUserSuspendTitle => 'Suspend this account?';

  @override
  String get adminUserSuspendBody =>
      'The person is signed out at once and cannot sign in again. Their data and ongoing commitments are kept; the reason is recorded in the history and the audit log.';

  @override
  String get adminUserSuspendReason => 'Reason (required)';

  @override
  String get adminUserReactivate => 'Reactivate';

  @override
  String get adminUserReactivateTitle => 'Reactivate this account?';

  @override
  String get adminUserReactivateBody =>
      'The person will be able to sign in again.';

  @override
  String get adminUserReactivateReason => 'Note (optional)';

  @override
  String get adminUserHistory => 'Status history';

  @override
  String get adminUserHistoryEmpty => 'No status change yet.';

  @override
  String adminUserHistoryLine(String from, String to) {
    return '$from → $to';
  }

  @override
  String adminUserHistoryBy(String actor, String date) {
    return 'By $actor on $date';
  }

  @override
  String get adminUserUpdated => 'Account updated.';

  @override
  String get adminUserChangeRole => 'Change role';

  @override
  String get adminUserChangeRoleTitle => 'Administrator role';

  @override
  String get adminUserOpenCreators => 'Creator verification';

  @override
  String get adminTeamHint => 'Create administrators and set their access';

  @override
  String get adminTeamEmpty => 'No administrator.';

  @override
  String get adminTeamNew => 'New administrator';

  @override
  String get adminTeamSectionAccess => 'Access';

  @override
  String get adminTeamPasswordHint =>
      'Temporary password to pass on securely; the person can change it afterwards.';

  @override
  String adminBatchSelected(int count) {
    return 'Selected: $count';
  }

  @override
  String get adminBatchSelectAll => 'Select all';

  @override
  String get adminBatchClear => 'Clear selection';

  @override
  String adminBatchSelectOne(String name) {
    return 'Select $name';
  }

  @override
  String get adminBatchApprove => 'Approve selection';

  @override
  String get adminBatchReject => 'Reject selection';

  @override
  String adminBatchApproveTitle(int count) {
    return 'Approve $count creator(s)?';
  }

  @override
  String adminBatchRejectTitle(int count) {
    return 'Reject $count creator(s)?';
  }

  @override
  String get adminBatchBody =>
      'Each profile is handled separately: one refusal does not stop the others. Decisions are recorded in the audit log.';

  @override
  String get adminBatchResultTitle => 'Batch result';

  @override
  String adminBatchResultSummary(int ok, int failed) {
    return '$ok done, $failed failed';
  }

  @override
  String adminBatchResultFailureLine(String name, String reason) {
    return '$name: $reason';
  }

  @override
  String get errorAdminScopeForbidden =>
      'Your administrator role does not cover this section.';

  @override
  String get errorAdminTargetForbidden =>
      'Only a super administrator can manage another administrator.';

  @override
  String get errorCannotSuspendSelf => 'You cannot suspend your own account.';

  @override
  String get errorCannotChangeOwnRole => 'You cannot change your own role.';

  @override
  String get errorNotAnAdministrator =>
      'Only administrator accounts have an administrator role.';

  @override
  String get errorLastSuperAdmin =>
      'At least one active super administrator must remain.';

  @override
  String get errorUserAlreadySuspended => 'This account is already suspended.';

  @override
  String get errorUserNotSuspended => 'This account is not suspended.';

  @override
  String get errorUserDeleted =>
      'This account is deleted and can no longer be changed.';

  @override
  String get errorUserNotActive => 'The account must be active.';

  @override
  String get adminCatalogTypesTitle => 'Production types';

  @override
  String get adminCatalogTypesHint =>
      'Create, edit or deactivate the types offered to brands';

  @override
  String get adminCatalogSizesTitle => 'Campaign sizes';

  @override
  String get adminCatalogSizesHint =>
      'Budgets, volumes and starting teams of sizes S, M and L';

  @override
  String get adminCatalogCodeNote =>
      'Trades, categories, budget tiers and sizes S, M and L are fixed by the application: adding one needs a code and database update.';

  @override
  String get adminCatalogRatesSection => 'Rate ranges';

  @override
  String get adminTypeNew => 'New type';

  @override
  String get adminTypeEdit => 'Edit type';

  @override
  String get adminTypeEmpty => 'No production type.';

  @override
  String get adminTypeName => 'Name';

  @override
  String get adminTypeCategory => 'Category';

  @override
  String get adminTypeComplexity => 'Complexity';

  @override
  String get adminTypeDescription => 'Description';

  @override
  String get adminTypeActive => 'Offered to brands';

  @override
  String get adminTypeInactive => 'Deactivated';

  @override
  String get adminTypeCampaign => 'Campaign';

  @override
  String get adminTypeSectionIdentity => 'Identity';

  @override
  String get adminTypeSectionBooking => 'Booking modes';

  @override
  String get adminTypeBookingHint =>
      'A campaign production is booked by proposals (never by free team building).';

  @override
  String get adminTypeSectionRoles => 'Default team';

  @override
  String get adminTypeRoleRequired => 'Required';

  @override
  String get adminTypeRoleQuantity => 'Quantity';

  @override
  String get adminTypeAddRole => 'Add a trade';

  @override
  String get adminTypeRemoveRole => 'Remove this trade';

  @override
  String get adminTypeRolesNeedRequired =>
      'At least one trade must be required.';

  @override
  String get adminTypeModesNeeded => 'Choose at least one booking mode.';

  @override
  String get adminTypeRolesNeeded => 'Add at least one trade.';

  @override
  String get adminTypeSaved => 'Type saved.';

  @override
  String adminTypeSummary(int modes, int roles) {
    return '$modes mode(s), $roles trade(s)';
  }

  @override
  String adminSizeLine(String size) {
    return 'Size $size';
  }

  @override
  String adminSizeEdit(String size) {
    return 'Edit size $size';
  }

  @override
  String adminSizePhotos(int min, int max) {
    return 'Photos: $min to $max';
  }

  @override
  String adminSizeVideos(int min, int max) {
    return 'Videos: $min to $max';
  }

  @override
  String get adminSizeSectionBudget => 'Budget';

  @override
  String get adminSizeSectionVolumes => 'Deliverables';

  @override
  String get adminSizeSectionTeam => 'Starting team';

  @override
  String get adminSizeMinBudget => 'Minimum budget';

  @override
  String get adminSizeMaxBudget => 'Maximum budget';

  @override
  String get adminSizeMinPhotos => 'Minimum photos';

  @override
  String get adminSizeMaxPhotos => 'Maximum photos';

  @override
  String get adminSizeMinVideos => 'Minimum videos';

  @override
  String get adminSizeMaxVideos => 'Maximum videos';

  @override
  String get adminSizeCurrency => 'Currency';

  @override
  String get adminSizeSaved => 'Size saved.';

  @override
  String get adminSizeInvalid => 'A minimum cannot exceed its maximum.';

  @override
  String get adminSettingsCurrent => 'Current values';

  @override
  String get adminSettingsCurrentHint => 'Tap a setting to change it.';

  @override
  String get adminSettingsEmpty => 'No setting.';

  @override
  String get errorProductionTypeNameTaken =>
      'A production type already has this name.';

  @override
  String get errorProductionTypeCampaignFixed =>
      'A type cannot become a campaign, nor stop being one.';

  @override
  String get errorProductionTypeCampaignMode =>
      'A campaign production is booked by proposals, never by free team building.';

  @override
  String get errorProductionTypeNeedsRequiredRole =>
      'At least one trade must be required.';

  @override
  String get errorDuplicateRole => 'A trade appears twice.';

  @override
  String get errorCampaignSizeRangeInvalid =>
      'A minimum cannot exceed its maximum.';

  @override
  String get errorCampaignSizeOverlap =>
      'This budget range overlaps another campaign size.';

  @override
  String get perfTitle => 'Performance';

  @override
  String get perfBrandIntro =>
      'Your spending, reviews and UGC campaigns side by side. Every figure comes from the server.';

  @override
  String get perfCreatorIntro =>
      'Your missions, net earnings and content results. Every figure comes from the server.';

  @override
  String get perfOverview => 'Overview';

  @override
  String get perfBookings => 'Bookings';

  @override
  String get perfBookingsActive => 'In progress';

  @override
  String get perfBookingsCompleted => 'Completed';

  @override
  String get perfBookingsCancelled => 'Cancelled';

  @override
  String get perfBookingsDisputed => 'In dispute';

  @override
  String get perfSpend => 'Money committed';

  @override
  String get perfSpendHint =>
      'Payments received (bookings and campaigns), refunds excluded.';

  @override
  String get perfNet => 'Net paid out';

  @override
  String get perfNetHint => 'After commission and withholding tax.';

  @override
  String get perfRating => 'Average rating';

  @override
  String perfRatingCount(int count) {
    return 'Reviews received: $count';
  }

  @override
  String get perfNoRating => 'No reviews yet';

  @override
  String get perfMonthly => 'Last 12 months';

  @override
  String get perfMonthlyEmpty => 'No activity over the last 12 months.';

  @override
  String perfMonthCount(int count) {
    return '$count operation(s)';
  }

  @override
  String get perfCampaigns => 'Compare my UGC campaigns';

  @override
  String get perfCampaignsEmpty => 'No UGC campaign yet.';

  @override
  String get perfCampaignsHint =>
      'Most recent first. ROI, CPM and engagement are the ones from each campaign’s statistics screen.';

  @override
  String get perfAverageRoi => 'Average measured ROI';

  @override
  String get perfUgcCampaigns => 'UGC campaigns';

  @override
  String get perfViews => 'Views';

  @override
  String get perfEngagement => 'Engagement';

  @override
  String get perfCpm => 'CPM';

  @override
  String get perfRoi => 'Estimated ROI';

  @override
  String get perfMeasuredSpend => 'Measured spend';

  @override
  String get perfBudget => 'Budget';

  @override
  String perfReporting(int reporting, int total) {
    return 'Content measured: $reporting of $total';
  }

  @override
  String get perfNotMeasured => 'Not measured yet';

  @override
  String get perfUgcDone => 'Campaigns delivered';

  @override
  String get perfUgcViews => 'Views of my content';

  @override
  String get perfUgcEngagement => 'Average engagement';

  @override
  String get perfCreatorContent => 'My content results';

  @override
  String get bhTodoTitle => 'To do today';

  @override
  String get bhTodoDone => 'Nothing is waiting for you. Nice work!';

  @override
  String bhTodoDeliveries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count deliveries to review',
      one: '1 delivery to review',
    );
    return '$_temp0';
  }

  @override
  String bhTodoContents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count campaign contents to review',
      one: '1 campaign content to review',
    );
    return '$_temp0';
  }

  @override
  String bhTodoApplications(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count applications to review',
      one: '1 application to review',
    );
    return '$_temp0';
  }

  @override
  String bhTodoQuotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count quotes received to decide on',
      one: '1 quote received to decide on',
    );
    return '$_temp0';
  }

  @override
  String bhTodoToPay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bookings to pay',
      one: '1 booking to pay',
    );
    return '$_temp0';
  }

  @override
  String bhTodoContracts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contracts to sign',
      one: '1 contract to sign',
    );
    return '$_temp0';
  }

  @override
  String bhTodoMeetings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meetings within 24 h',
      one: '1 meeting within 24 h',
    );
    return '$_temp0';
  }

  @override
  String get bhNextTitle => 'Next deadline';

  @override
  String get bhNextMeeting => 'Meeting';

  @override
  String get bhNextMilestone => 'Milestone';

  @override
  String get bhNextTask => 'Task';

  @override
  String get bhNextShoot => 'Shoot';

  @override
  String get bhNextToday => 'Today';

  @override
  String get bhNextTomorrow => 'Tomorrow';

  @override
  String bhNextInDays(int count) {
    return 'In $count days';
  }

  @override
  String bhNextInHours(int count) {
    return 'In $count h';
  }

  @override
  String get bhNextNow => 'Now';

  @override
  String get bhFiguresTitle => 'Your activity';

  @override
  String get bhFiguresInProgress => 'Productions in progress';

  @override
  String get bhFiguresSpent => 'Money committed';

  @override
  String get bhFiguresRating => 'Average rating';

  @override
  String get bhFiguresNoRating => 'Not rated yet';

  @override
  String get bhRecoTitle => 'Creators for you';

  @override
  String get bhRecoFavorite => 'Add to favorites';

  @override
  String get bhRecoUnfavorite => 'Remove from favorites';

  @override
  String get bhResumeTitle => 'Pick up where you left off';

  @override
  String get bhResumeDraft => 'Brief in progress';

  @override
  String get bhResumeProfiles => 'Recently viewed profiles';

  @override
  String get bhQuickHint => 'Opens a brief with the right type already chosen.';

  @override
  String get bhLiveTitle => 'Campaign in progress';

  @override
  String bhLiveProgress(int delivered, int expected) {
    return '$delivered of $expected contents delivered';
  }

  @override
  String get bhLiveViews => 'Total views';

  @override
  String get bhLiveRoi => 'Measured ROI';

  @override
  String get bhLiveNoMeasure => 'No measure yet';

  @override
  String bhLiveBudget(int percent) {
    return '$percent% of the budget committed';
  }

  @override
  String bhLiveBudgetAlert(int percent) {
    return 'Heads up: $percent% of the budget is already committed.';
  }

  @override
  String get bhBestTitle => 'Top content right now';

  @override
  String bhBestBy(String name) {
    return 'By $name';
  }

  @override
  String bhBestViews(String views) {
    return '$views views';
  }

  @override
  String get bhEscrowTitle => 'Your funds are held in escrow';

  @override
  String bhEscrowBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Protected in $count payments: creators are paid only after you approve.',
      one: 'Protected in 1 payment: creators are paid only after you approve.',
    );
    return '$_temp0';
  }

  @override
  String get bhOfferTitle => 'Current offer';

  @override
  String bhOfferPlan(String name) {
    return '$name plan';
  }

  @override
  String get bhOfferNoPlan => 'No active plan';

  @override
  String get bhOfferHint =>
      'A plan, a promo code or a referral can lower your commission.';

  @override
  String get chEarningsTitle => 'My earnings';

  @override
  String get chEarningsMonth => 'Net earnings this month';

  @override
  String get chEarningsWallet => 'Wallet balance';

  @override
  String get chEarningsEscrow => 'In escrow, to be released';

  @override
  String get chEarningsEscrowHint => 'Released once the brand approves.';

  @override
  String get chEarningsChart => 'Last 6 months';

  @override
  String get chEarningsNone =>
      'No earnings yet. Your first ones will show up here.';

  @override
  String chEarningsBar(String month, String amount) {
    return '$month: $amount';
  }

  @override
  String get chTasksTitle => 'To handle';

  @override
  String get chTasksDone => 'Nothing urgent right now.';

  @override
  String get chDueToday => 'Delivery due today';

  @override
  String get chDueTomorrow => 'Delivery due tomorrow';

  @override
  String chDueIn(int count) {
    return 'Delivery in $count days';
  }

  @override
  String chOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days late',
      one: '1 day late',
    );
    return '$_temp0';
  }

  @override
  String chRespondBy(String when) {
    return 'Reply before $when';
  }

  @override
  String get chJobsTitle => 'Jobs for your role';

  @override
  String chJobDeadline(String date) {
    return 'Before $date';
  }

  @override
  String get chJobNoDeadline => 'No deadline';

  @override
  String get chProfileTitle => 'Your reputation';

  @override
  String chProfileComplete(int percent) {
    return 'Profile $percent% complete';
  }

  @override
  String get chProfileFinish => 'Complete my profile';

  @override
  String chProfileSuccess(int percent) {
    return 'Success rate: $percent%';
  }

  @override
  String chProfileResponse(int hours) {
    return 'Replies in $hours h on average';
  }

  @override
  String get chProfileNoStats =>
      'Your statistics will appear after your first jobs.';

  @override
  String chViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count brands viewed your profile this week',
      one: '1 brand viewed your profile this week',
    );
    return '$_temp0';
  }

  @override
  String get chLastReview => 'Latest review received';

  @override
  String get chPortfolioTitle => 'Your portfolio';

  @override
  String get chPortfolioAdd => 'Add a project';

  @override
  String get chPortfolioEmpty =>
      'Show your work to brands: add your first project.';

  @override
  String get chAgendaTitle => 'Your week';

  @override
  String get chAgendaNext => 'Next meeting';

  @override
  String chAgendaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count events this week',
      one: '1 event this week',
    );
    return '$_temp0';
  }

  @override
  String get chAgendaEmpty => 'Nothing planned this week.';

  @override
  String get chAdviceTitle => 'Tip of the day';

  @override
  String get chTimelineTitle => 'Your journey';

  @override
  String get chStepRegistered => 'Signed up';

  @override
  String get chStepProfile => 'Profile';

  @override
  String get chStepReview => 'Team review';

  @override
  String get chStepMissions => 'First jobs';

  @override
  String get chStepDone => 'Step completed';

  @override
  String get chStepCurrent => 'Current step';

  @override
  String get chStepTodo => 'Coming up';

  @override
  String chEstimate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usual review time: about $count days',
      one: 'Usual review time: about 1 day',
    );
    return '$_temp0';
  }

  @override
  String get ahAlertsTitle => 'To watch';

  @override
  String get ahAlertsAllClear => 'No alert right now.';

  @override
  String get ahAlertWithdrawals => 'Pending withdrawals';

  @override
  String get ahAlertDisputes => 'Disputes open for over 48 h';

  @override
  String get ahAlertScanStuck => 'Files waiting for a scan for over 10 min';

  @override
  String get ahAlertScanError => 'Files with a scan error';

  @override
  String get ahAlertLedger => 'Payments with an unbalanced ledger';

  @override
  String get ahFinanceTitle => 'Finance';

  @override
  String get ahFinanceEscrow => 'In escrow';

  @override
  String get ahFinanceWithdrawals => 'Withdrawals to pay';

  @override
  String get ahFinanceWithdrawalsTotal => 'Total to transfer';

  @override
  String get ahFinanceDocuments => 'Documents issued this month';

  @override
  String get ahDocInvoices => 'Commission invoices';

  @override
  String get ahDocStatements => 'Payout statements';

  @override
  String get ahDocCertificates => 'Withholding certificates';

  @override
  String get ahFinanceRefunds => 'Refunds (30 days)';

  @override
  String ahFinanceRefundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count refunds',
      one: '1 refund',
      zero: 'No refunds',
    );
    return '$_temp0';
  }

  @override
  String get ahReconTitle => 'Reconciliation';

  @override
  String get ahReconIntro =>
      'Internal checks of the ledger, escrow and withdrawals. They do not compare the platform with its payment provider.';

  @override
  String get ahReconOk => 'Everything matches';

  @override
  String get ahReconIssue => 'To check';

  @override
  String get ahCheckLedger => 'Ledger balanced for every payment';

  @override
  String get ahCheckEscrow => 'Ledger escrow = pending shares';

  @override
  String get ahCheckWithdrawals =>
      'Every withdrawal held its amount on the wallet';

  @override
  String ahCheckCount(int count) {
    return '$count off';
  }

  @override
  String ahCheckGap(String amount) {
    return 'Gap: $amount';
  }

  @override
  String get ahModerationTitle => 'Moderation';

  @override
  String get ahModPending => 'Creators awaiting review';

  @override
  String get ahModBatch => 'Verify in batch';

  @override
  String get ahModReports => 'Open reports';

  @override
  String get ahModSuspended => 'Accounts suspended (7 days)';

  @override
  String get ahModDisputes => 'Open disputes';

  @override
  String get ahSupportTitle => 'Support';

  @override
  String get ahSupWaiting => 'Tickets awaiting a reply';

  @override
  String get ahSupMediations => 'Open mediations';

  @override
  String get ahSupAverage => 'Average first response';

  @override
  String ahSupAverageValue(String hours) {
    return '$hours h';
  }

  @override
  String ahSupSamples(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'over $count tickets in the last 30 days',
      one: 'over 1 ticket in the last 30 days',
    );
    return '$_temp0';
  }

  @override
  String get ahSupNone => 'No reply to measure yet.';

  @override
  String get ahGrowthTitle => 'Growth (30 days)';

  @override
  String get ahGrowthSignups => 'Sign-ups';

  @override
  String ahGrowthSignupsTotals(int brands, int creators) {
    return '$brands brands · $creators creators';
  }

  @override
  String ahGrowthVolume(String currency) {
    return 'Payment volume ($currency)';
  }

  @override
  String ahGrowthPeak(String amount) {
    return 'Peak: $amount';
  }

  @override
  String ahGrowthToday(String amount) {
    return 'Today: $amount';
  }

  @override
  String get ahGrowthNoVolume => 'No payment collected in 30 days.';

  @override
  String get ahTopBrands => 'Top brands';

  @override
  String get ahTopCreators => 'Top creators';

  @override
  String ahTopBrandRow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count payments',
      one: '1 payment',
    );
    return '$_temp0';
  }

  @override
  String ahTopCreatorRow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count shares released',
      one: '1 share released',
    );
    return '$_temp0';
  }

  @override
  String get ahTopEmpty => 'No activity in the last 30 days.';

  @override
  String get ldHeroTitle => 'Find the right creator in 24 hours';

  @override
  String get ldHeroSubtitle =>
      'Verified photographers, videographers, content creators and consultants. Your payment stays in escrow until the delivery is approved.';

  @override
  String get ldImBrand => 'I’m a brand';

  @override
  String get ldImCreator => 'I’m a creator';

  @override
  String get ldTrustTitle => 'Trust, in numbers';

  @override
  String ldTrustCreators(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'verified creators',
      one: 'verified creator',
    );
    return '$_temp0';
  }

  @override
  String ldTrustProjects(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'projects delivered',
      one: 'project delivered',
    );
    return '$_temp0';
  }

  @override
  String get ldTrustFunds => 'held in escrow so far';

  @override
  String get ldStep1Title => 'Describe what you need';

  @override
  String get ldStep1Body =>
      'Type of production, budget, dates: a few questions, and suitable creators are suggested as soon as you submit.';

  @override
  String get ldStep2Title => 'Pick your team';

  @override
  String get ldStep2Body =>
      'Compare portfolios, rates and reviews, then book the creators who fit.';

  @override
  String get ldStep3Title => 'Pay safely, receive your files';

  @override
  String get ldStep3Body =>
      'Your money stays in escrow: it is only released to the creator once the delivery is approved.';

  @override
  String get ldTestimonialsTitle => 'They trust us';

  @override
  String get ldKindBrand => 'Brand';

  @override
  String get ldKindCreator => 'Creator';

  @override
  String get ldFaqAll => 'All help articles';

  @override
  String get ldFinalTitle => 'Ready to start your first project?';

  @override
  String get ldFinalBody =>
      'Create an account for free: you only pay when you book.';

  @override
  String get ldAdminTitle => 'Testimonials';

  @override
  String get ldAdminHint => 'Quotes and photos on the public home page';

  @override
  String get ldAdminNew => 'New testimonial';

  @override
  String get ldAdminEdit => 'Edit testimonial';

  @override
  String get ldAdminEmpty =>
      'No testimonial yet. Add one with the person’s consent.';

  @override
  String get ldAdminDeleteTitle => 'Delete this testimonial?';

  @override
  String get ldAdminDeleteBody =>
      'It will disappear from the public home page.';

  @override
  String get ldAdminSaved => 'Testimonial saved.';

  @override
  String get ldAdminSectionPerson => 'Person';

  @override
  String get ldAdminSectionQuote => 'Quote';

  @override
  String get ldAdminKind => 'Who is speaking';

  @override
  String get ldAdminAuthor => 'Displayed name';

  @override
  String get ldAdminLabel => 'Role or company (optional)';

  @override
  String get ldAdminQuote => 'Quote';

  @override
  String get ldAdminPhoto => 'Photo link (optional)';

  @override
  String get ldAdminPhotoHelp =>
      'https link to a photo you have the right to use. No file is uploaded.';

  @override
  String get ldAdminPhotoInvalid => 'The link must start with https://';

  @override
  String get ldAdminConsent =>
      'I have the person’s consent to publish their quote and photo';

  @override
  String get ldAdminConsentHelp => 'Required to publish.';

  @override
  String get ldAdminPublished => 'Published on the home page';

  @override
  String get ldAdminNoConsent => 'No consent';

  @override
  String get errTestimonialConsent =>
      'Confirm the person’s consent before publishing this testimonial.';

  @override
  String get errTestimonialPhoto => 'The photo must be an https link.';
}
