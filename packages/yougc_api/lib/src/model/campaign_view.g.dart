// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaign_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CampaignView _$CampaignViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CampaignView', json, ($checkedConvert) {
      final val = CampaignView(
        id: $checkedConvert('id', (v) => v as String?),
        brandId: $checkedConvert('brandId', (v) => v as String?),
        name: $checkedConvert('name', (v) => v as String?),
        objective: $checkedConvert(
          'objective',
          (v) => $enumDecodeNullable(
            _$CampaignObjectiveEnumMap,
            v,
            unknownValue: CampaignObjective.unknownDefaultOpenApi,
          ),
        ),
        productType: $checkedConvert('productType', (v) => v as String?),
        productDescription: $checkedConvert(
          'productDescription',
          (v) => v as String?,
        ),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$CampaignStatusEnumMap,
            v,
            unknownValue: CampaignStatus.unknownDefaultOpenApi,
          ),
        ),
        targetReach: $checkedConvert(
          'targetReach',
          (v) => (v as num?)?.toInt(),
        ),
        budgetTotal: $checkedConvert('budgetTotal', (v) => v as num?),
        currency: $checkedConvert('currency', (v) => v as String?),
        expectedCreators: $checkedConvert(
          'expectedCreators',
          (v) => (v as num?)?.toInt(),
        ),
        startDate: $checkedConvert(
          'startDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        endDate: $checkedConvert(
          'endDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        tone: $checkedConvert('tone', (v) => v as String?),
        platforms: $checkedConvert(
          'platforms',
          (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
        ),
        targetCountries: $checkedConvert(
          'targetCountries',
          (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
        ),
        formats: $checkedConvert(
          'formats',
          (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
        ),
        shipsProduct: $checkedConvert('shipsProduct', (v) => v as bool?),
        activatedAt: $checkedConvert(
          'activatedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$CampaignViewToJson(CampaignView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'brandId': ?instance.brandId,
      'name': ?instance.name,
      'objective': ?_$CampaignObjectiveEnumMap[instance.objective],
      'productType': ?instance.productType,
      'productDescription': ?instance.productDescription,
      'status': ?_$CampaignStatusEnumMap[instance.status],
      'targetReach': ?instance.targetReach,
      'budgetTotal': ?instance.budgetTotal,
      'currency': ?instance.currency,
      'expectedCreators': ?instance.expectedCreators,
      'startDate': ?instance.startDate?.toIso8601String(),
      'endDate': ?instance.endDate?.toIso8601String(),
      'tone': ?instance.tone,
      'platforms': ?instance.platforms,
      'targetCountries': ?instance.targetCountries,
      'formats': ?instance.formats,
      'shipsProduct': ?instance.shipsProduct,
      'activatedAt': ?instance.activatedAt?.toIso8601String(),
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
