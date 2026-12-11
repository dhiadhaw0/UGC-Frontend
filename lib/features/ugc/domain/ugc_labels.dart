import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Libellés et tons des énumérations UGC : un seul endroit à corriger.
String campaignObjectiveLabel(AppLocalizations l10n, CampaignObjective o) =>
    switch (o) {
      CampaignObjective.AWARENESS => l10n.ugcObjectiveAwareness,
      CampaignObjective.UGC_CREATION => l10n.ugcObjectiveUgcCreation,
      CampaignObjective.CONVERSIONS => l10n.ugcObjectiveConversions,
      CampaignObjective.EVENT => l10n.ugcObjectiveEvent,
      CampaignObjective.PRODUCT_SEEDING => l10n.ugcObjectiveSeeding,
      CampaignObjective.unknownDefaultOpenApi => l10n.ugcObjectiveUnknown,
    };

String campaignObjectiveHint(AppLocalizations l10n, CampaignObjective o) =>
    switch (o) {
      CampaignObjective.AWARENESS => l10n.ugcObjectiveAwarenessHint,
      CampaignObjective.UGC_CREATION => l10n.ugcObjectiveUgcCreationHint,
      CampaignObjective.CONVERSIONS => l10n.ugcObjectiveConversionsHint,
      CampaignObjective.EVENT => l10n.ugcObjectiveEventHint,
      CampaignObjective.PRODUCT_SEEDING => l10n.ugcObjectiveSeedingHint,
      CampaignObjective.unknownDefaultOpenApi => '',
    };

String socialPlatformLabel(SocialPlatform p) => switch (p) {
  SocialPlatform.INSTAGRAM => 'Instagram',
  SocialPlatform.TIKTOK => 'TikTok',
  SocialPlatform.YOUTUBE => 'YouTube',
  SocialPlatform.unknownDefaultOpenApi => '—',
};

String campaignStatusLabel(AppLocalizations l10n, CampaignStatus s) =>
    switch (s) {
      CampaignStatus.SETUP => l10n.ugcStatusSetup,
      CampaignStatus.MATCHING => l10n.ugcStatusMatching,
      CampaignStatus.ACTIVE => l10n.ugcStatusActive,
      CampaignStatus.REVIEWING => l10n.ugcStatusReviewing,
      CampaignStatus.COMPLETED => l10n.ugcStatusCompleted,
      CampaignStatus.CANCELLED => l10n.ugcStatusCancelled,
      CampaignStatus.unknownDefaultOpenApi => l10n.ugcStatusUnknown,
    };

StatusTone campaignStatusTone(CampaignStatus s) => switch (s) {
  CampaignStatus.SETUP => StatusTone.neutral,
  CampaignStatus.MATCHING => StatusTone.attention,
  CampaignStatus.ACTIVE => StatusTone.accent,
  CampaignStatus.REVIEWING => StatusTone.attention,
  CampaignStatus.COMPLETED => StatusTone.positive,
  CampaignStatus.CANCELLED => StatusTone.critical,
  CampaignStatus.unknownDefaultOpenApi => StatusTone.neutral,
};

String creatorCampaignStatusLabel(
  AppLocalizations l10n,
  CreatorCampaignStatus s,
) => switch (s) {
  CreatorCampaignStatus.PENDING => l10n.ugcCreatorPending,
  CreatorCampaignStatus.ACCEPTED => l10n.ugcCreatorAccepted,
  CreatorCampaignStatus.DECLINED => l10n.ugcCreatorDeclined,
  CreatorCampaignStatus.REPLACED => l10n.ugcCreatorReplaced,
  CreatorCampaignStatus.DELIVERED => l10n.ugcCreatorDelivered,
  CreatorCampaignStatus.PAID => l10n.ugcCreatorPaid,
  CreatorCampaignStatus.REMOVED => l10n.ugcCreatorRemoved,
  CreatorCampaignStatus.unknownDefaultOpenApi => l10n.ugcCreatorUnknown,
};

StatusTone creatorCampaignStatusTone(CreatorCampaignStatus s) => switch (s) {
  CreatorCampaignStatus.PENDING => StatusTone.neutral,
  CreatorCampaignStatus.ACCEPTED => StatusTone.accent,
  CreatorCampaignStatus.DECLINED => StatusTone.critical,
  CreatorCampaignStatus.REPLACED => StatusTone.neutral,
  CreatorCampaignStatus.DELIVERED => StatusTone.attention,
  CreatorCampaignStatus.PAID => StatusTone.positive,
  CreatorCampaignStatus.REMOVED => StatusTone.critical,
  CreatorCampaignStatus.unknownDefaultOpenApi => StatusTone.neutral,
};

String deliverableStatusLabel(AppLocalizations l10n, DeliverableStatus s) =>
    switch (s) {
      DeliverableStatus.PENDING => l10n.ugcDeliverablePending,
      DeliverableStatus.REVISION => l10n.ugcDeliverableRevision,
      DeliverableStatus.APPROVED => l10n.ugcDeliverableApproved,
      DeliverableStatus.unknownDefaultOpenApi => l10n.deliveryStatusUnknown,
    };

StatusTone deliverableStatusTone(DeliverableStatus s) => switch (s) {
  DeliverableStatus.PENDING => StatusTone.accent,
  DeliverableStatus.REVISION => StatusTone.attention,
  DeliverableStatus.APPROVED => StatusTone.positive,
  DeliverableStatus.unknownDefaultOpenApi => StatusTone.neutral,
};

String shippingStatusLabel(AppLocalizations l10n, ShippingStatus s) =>
    switch (s) {
      ShippingStatus.TO_SHIP => l10n.shippingStatusToShip,
      ShippingStatus.SHIPPED => l10n.shippingStatusShipped,
      ShippingStatus.DELIVERED => l10n.shippingStatusDelivered,
      ShippingStatus.RECEIVED => l10n.shippingStatusReceived,
      ShippingStatus.LOST => l10n.shippingStatusLost,
      ShippingStatus.unknownDefaultOpenApi => l10n.verificationUnknown,
    };

StatusTone shippingStatusTone(ShippingStatus s) => switch (s) {
  ShippingStatus.TO_SHIP => StatusTone.neutral,
  ShippingStatus.SHIPPED => StatusTone.accent,
  ShippingStatus.DELIVERED => StatusTone.attention,
  ShippingStatus.RECEIVED => StatusTone.positive,
  ShippingStatus.LOST => StatusTone.critical,
  ShippingStatus.unknownDefaultOpenApi => StatusTone.neutral,
};
