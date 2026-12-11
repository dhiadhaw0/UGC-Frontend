// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaign_dashboard_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CampaignDashboardView _$CampaignDashboardViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('CampaignDashboardView', json, ($checkedConvert) {
  final val = CampaignDashboardView(
    campaignId: $checkedConvert('campaignId', (v) => v as String?),
    status: $checkedConvert(
      'status',
      (v) => $enumDecodeNullable(
        _$CampaignStatusEnumMap,
        v,
        unknownValue: CampaignStatus.unknownDefaultOpenApi,
      ),
    ),
    expectedCreators: $checkedConvert(
      'expectedCreators',
      (v) => (v as num?)?.toInt(),
    ),
    budgetTotal: $checkedConvert('budgetTotal', (v) => v as num?),
    committedAmount: $checkedConvert('committedAmount', (v) => v as num?),
    escrowedAmount: $checkedConvert('escrowedAmount', (v) => v as num?),
    releasedAmount: $checkedConvert('releasedAmount', (v) => v as num?),
    targetReach: $checkedConvert('targetReach', (v) => (v as num?)?.toInt()),
    estimatedReach: $checkedConvert(
      'estimatedReach',
      (v) => (v as num?)?.toInt(),
    ),
    creatorsByStatus: $checkedConvert(
      'creatorsByStatus',
      (v) => (v as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ),
    ),
    offersQueued: $checkedConvert('offersQueued', (v) => (v as num?)?.toInt()),
    offersSent: $checkedConvert('offersSent', (v) => (v as num?)?.toInt()),
    contentsToReview: $checkedConvert(
      'contentsToReview',
      (v) => (v as num?)?.toInt(),
    ),
    shippingByStatus: $checkedConvert(
      'shippingByStatus',
      (v) => (v as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ),
    ),
    progressPercent: $checkedConvert(
      'progressPercent',
      (v) => (v as num?)?.toInt(),
    ),
  );
  return val;
});

Map<String, dynamic> _$CampaignDashboardViewToJson(
  CampaignDashboardView instance,
) => <String, dynamic>{
  'campaignId': ?instance.campaignId,
  'status': ?_$CampaignStatusEnumMap[instance.status],
  'expectedCreators': ?instance.expectedCreators,
  'budgetTotal': ?instance.budgetTotal,
  'committedAmount': ?instance.committedAmount,
  'escrowedAmount': ?instance.escrowedAmount,
  'releasedAmount': ?instance.releasedAmount,
  'targetReach': ?instance.targetReach,
  'estimatedReach': ?instance.estimatedReach,
  'creatorsByStatus': ?instance.creatorsByStatus,
  'offersQueued': ?instance.offersQueued,
  'offersSent': ?instance.offersSent,
  'contentsToReview': ?instance.contentsToReview,
  'shippingByStatus': ?instance.shippingByStatus,
  'progressPercent': ?instance.progressPercent,
};

const _$CampaignStatusEnumMap = {
  CampaignStatus.SETUP: 'SETUP',
  CampaignStatus.MATCHING: 'MATCHING',
  CampaignStatus.ACTIVE: 'ACTIVE',
  CampaignStatus.REVIEWING: 'REVIEWING',
  CampaignStatus.COMPLETED: 'COMPLETED',
  CampaignStatus.CANCELLED: 'CANCELLED',
  CampaignStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
