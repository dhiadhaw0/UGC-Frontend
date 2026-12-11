import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

String productionCategoryLabel(
  AppLocalizations l10n,
  ProductionCategory category,
) => switch (category) {
  ProductionCategory.PHOTO_PRODUCTION => l10n.productionCategoryPhoto,
  ProductionCategory.VIDEO_PRODUCTION => l10n.productionCategoryVideo,
  ProductionCategory.PODCAST_INTERVIEW => l10n.productionCategoryPodcast,
  ProductionCategory.UGC_CONTENT => l10n.productionCategoryUgc,
  ProductionCategory.EVENT_COVERAGE => l10n.productionCategoryEvent,
  ProductionCategory.CAMPAIGN_PRODUCTION => l10n.productionCategoryCampaign,
  ProductionCategory.unknownDefaultOpenApi => l10n.productionCategoryUnknown,
};

String complexityLabel(
  AppLocalizations l10n,
  ProductionComplexity complexity,
) => switch (complexity) {
  ProductionComplexity.SIMPLE => l10n.complexitySimple,
  ProductionComplexity.STANDARD => l10n.complexityStandard,
  ProductionComplexity.ADVANCED => l10n.complexityAdvanced,
  ProductionComplexity.unknownDefaultOpenApi => l10n.complexityUnknown,
};

String bookingModeLabel(AppLocalizations l10n, BookingMode mode) =>
    switch (mode) {
      BookingMode.BUILD => l10n.bookingModeBuild,
      BookingMode.SUGGEST => l10n.bookingModeSuggest,
      BookingMode.CURATED => l10n.bookingModeCurated,
      BookingMode.unknownDefaultOpenApi => l10n.bookingModeUnknown,
    };

String campaignSizeLabel(AppLocalizations l10n, CampaignSize size) =>
    switch (size) {
      CampaignSize.S => l10n.campaignSizeS,
      CampaignSize.M => l10n.campaignSizeM,
      CampaignSize.L => l10n.campaignSizeL,
      CampaignSize.unknownDefaultOpenApi => l10n.campaignSizeUnknown,
    };
