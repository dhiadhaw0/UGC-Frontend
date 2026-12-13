// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaign_performance_row.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CampaignPerformanceRow _$CampaignPerformanceRowFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('CampaignPerformanceRow', json, ($checkedConvert) {
  final val = CampaignPerformanceRow(
    campaignId: $checkedConvert('campaignId', (v) => v as String?),
    name: $checkedConvert('name', (v) => v as String?),
    status: $checkedConvert(
      'status',
      (v) => $enumDecodeNullable(
        _$CampaignStatusEnumMap,
        v,
        unknownValue: CampaignStatus.unknownDefaultOpenApi,
      ),
    ),
    currency: $checkedConvert('currency', (v) => v as String?),
    budgetTotal: $checkedConvert('budgetTotal', (v) => v as num?),
    startDate: $checkedConvert(
      'startDate',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    creatorsTotal: $checkedConvert(
      'creatorsTotal',
      (v) => (v as num?)?.toInt(),
    ),
    creatorsReporting: $checkedConvert(
      'creatorsReporting',
      (v) => (v as num?)?.toInt(),
    ),
    views: $checkedConvert('views', (v) => (v as num?)?.toInt()),
    engagementRate: $checkedConvert('engagementRate', (v) => v as num?),
    reportedSpend: $checkedConvert('reportedSpend', (v) => v as num?),
    cpm: $checkedConvert('cpm', (v) => v as num?),
    roi: $checkedConvert('roi', (v) => v as num?),
    reachAchievedPercent: $checkedConvert(
      'reachAchievedPercent',
      (v) => v as num?,
    ),
  );
  return val;
});

Map<String, dynamic> _$CampaignPerformanceRowToJson(
  CampaignPerformanceRow instance,
) => <String, dynamic>{
  'campaignId': ?instance.campaignId,
  'name': ?instance.name,
  'status': ?_$CampaignStatusEnumMap[instance.status],
  'currency': ?instance.currency,
  'budgetTotal': ?instance.budgetTotal,
  'startDate': ?instance.startDate?.toIso8601String(),
  'creatorsTotal': ?instance.creatorsTotal,
  'creatorsReporting': ?instance.creatorsReporting,
  'views': ?instance.views,
  'engagementRate': ?instance.engagementRate,
  'reportedSpend': ?instance.reportedSpend,
  'cpm': ?instance.cpm,
  'roi': ?instance.roi,
  'reachAchievedPercent': ?instance.reachAchievedPercent,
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
