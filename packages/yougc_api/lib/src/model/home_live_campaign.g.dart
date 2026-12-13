// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_live_campaign.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HomeLiveCampaign _$HomeLiveCampaignFromJson(Map<String, dynamic> json) =>
    $checkedCreate('HomeLiveCampaign', json, ($checkedConvert) {
      final val = HomeLiveCampaign(
        id: $checkedConvert('id', (v) => v as String?),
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
        committedAmount: $checkedConvert('committedAmount', (v) => v as num?),
        committedPercent: $checkedConvert(
          'committedPercent',
          (v) => (v as num?)?.toInt(),
        ),
        budgetAlert: $checkedConvert('budgetAlert', (v) => v as bool?),
        creatorsExpected: $checkedConvert(
          'creatorsExpected',
          (v) => (v as num?)?.toInt(),
        ),
        creatorsDelivered: $checkedConvert(
          'creatorsDelivered',
          (v) => (v as num?)?.toInt(),
        ),
        creatorsReporting: $checkedConvert(
          'creatorsReporting',
          (v) => (v as num?)?.toInt(),
        ),
        views: $checkedConvert('views', (v) => (v as num?)?.toInt()),
        roi: $checkedConvert('roi', (v) => v as num?),
        engagementRate: $checkedConvert('engagementRate', (v) => v as num?),
      );
      return val;
    });

Map<String, dynamic> _$HomeLiveCampaignToJson(HomeLiveCampaign instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': ?instance.name,
      'status': ?_$CampaignStatusEnumMap[instance.status],
      'currency': ?instance.currency,
      'budgetTotal': ?instance.budgetTotal,
      'committedAmount': ?instance.committedAmount,
      'committedPercent': ?instance.committedPercent,
      'budgetAlert': ?instance.budgetAlert,
      'creatorsExpected': ?instance.creatorsExpected,
      'creatorsDelivered': ?instance.creatorsDelivered,
      'creatorsReporting': ?instance.creatorsReporting,
      'views': ?instance.views,
      'roi': ?instance.roi,
      'engagementRate': ?instance.engagementRate,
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
