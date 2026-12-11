// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaign_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CampaignRequest _$CampaignRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('CampaignRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['name', 'objective', 'productType']);
  final val = CampaignRequest(
    name: $checkedConvert('name', (v) => v as String),
    objective: $checkedConvert(
      'objective',
      (v) => $enumDecode(
        _$CampaignObjectiveEnumMap,
        v,
        unknownValue: CampaignObjective.unknownDefaultOpenApi,
      ),
    ),
    productType: $checkedConvert('productType', (v) => v as String),
    productDescription: $checkedConvert(
      'productDescription',
      (v) => v as String?,
    ),
    targetReach: $checkedConvert('targetReach', (v) => (v as num?)?.toInt()),
    budgetTotal: $checkedConvert('budgetTotal', (v) => v as num?),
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
      (v) => (v as List<dynamic>?)
          ?.map((e) => $enumDecode(_$SocialPlatformEnumMap, e, unknownValue: SocialPlatform.unknownDefaultOpenApi))
          .toList(),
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
  );
  return val;
});

Map<String, dynamic> _$CampaignRequestToJson(CampaignRequest instance) =>
    <String, dynamic>{
      'name': instance.name,
      'objective': _$CampaignObjectiveEnumMap[instance.objective]!,
      'productType': instance.productType,
      'productDescription': ?instance.productDescription,
      'targetReach': ?instance.targetReach,
      'budgetTotal': ?instance.budgetTotal,
      'expectedCreators': ?instance.expectedCreators,
      'startDate': ?instance.startDate?.toIso8601String(),
      'endDate': ?instance.endDate?.toIso8601String(),
      'tone': ?instance.tone,
      'platforms': ?instance.platforms
          ?.map((e) => _$SocialPlatformEnumMap[e]!)
          .toList(),
      'targetCountries': ?instance.targetCountries,
      'formats': ?instance.formats,
      'shipsProduct': ?instance.shipsProduct,
    };

const _$CampaignObjectiveEnumMap = {
  CampaignObjective.AWARENESS: 'AWARENESS',
  CampaignObjective.UGC_CREATION: 'UGC_CREATION',
  CampaignObjective.CONVERSIONS: 'CONVERSIONS',
  CampaignObjective.EVENT: 'EVENT',
  CampaignObjective.PRODUCT_SEEDING: 'PRODUCT_SEEDING',
  CampaignObjective.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$SocialPlatformEnumMap = {
  SocialPlatform.INSTAGRAM: 'INSTAGRAM',
  SocialPlatform.TIKTOK: 'TIKTOK',
  SocialPlatform.YOUTUBE: 'YOUTUBE',
  SocialPlatform.unknownDefaultOpenApi: 'unknown_default_open_api',
};
