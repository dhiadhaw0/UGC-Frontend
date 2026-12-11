// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaign_summary_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CampaignSummaryView _$CampaignSummaryViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CampaignSummaryView', json, ($checkedConvert) {
      final val = CampaignSummaryView(
        id: $checkedConvert('id', (v) => v as String?),
        name: $checkedConvert('name', (v) => v as String?),
        objective: $checkedConvert(
          'objective',
          (v) => $enumDecodeNullable(
            _$CampaignObjectiveEnumMap,
            v,
            unknownValue: CampaignObjective.unknownDefaultOpenApi,
          ),
        ),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$CampaignStatusEnumMap,
            v,
            unknownValue: CampaignStatus.unknownDefaultOpenApi,
          ),
        ),
        budgetTotal: $checkedConvert('budgetTotal', (v) => v as num?),
        expectedCreators: $checkedConvert(
          'expectedCreators',
          (v) => (v as num?)?.toInt(),
        ),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$CampaignSummaryViewToJson(
  CampaignSummaryView instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'name': ?instance.name,
  'objective': ?_$CampaignObjectiveEnumMap[instance.objective],
  'status': ?_$CampaignStatusEnumMap[instance.status],
  'budgetTotal': ?instance.budgetTotal,
  'expectedCreators': ?instance.expectedCreators,
  'createdAt': ?instance.createdAt?.toIso8601String(),
};

const _$CampaignObjectiveEnumMap = {
  CampaignObjective.AWARENESS: 'AWARENESS',
  CampaignObjective.UGC_CREATION: 'UGC_CREATION',
  CampaignObjective.CONVERSIONS: 'CONVERSIONS',
  CampaignObjective.EVENT: 'EVENT',
  CampaignObjective.PRODUCT_SEEDING: 'PRODUCT_SEEDING',
  CampaignObjective.unknownDefaultOpenApi: 'unknown_default_open_api',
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
