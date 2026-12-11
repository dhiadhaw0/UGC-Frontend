// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'production_type_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductionTypeView _$ProductionTypeViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ProductionTypeView', json, ($checkedConvert) {
      final val = ProductionTypeView(
        id: $checkedConvert('id', (v) => v as String?),
        name: $checkedConvert('name', (v) => v as String?),
        category: $checkedConvert(
          'category',
          (v) => $enumDecodeNullable(
            _$ProductionCategoryEnumMap,
            v,
            unknownValue: ProductionCategory.unknownDefaultOpenApi,
          ),
        ),
        complexity: $checkedConvert(
          'complexity',
          (v) => $enumDecodeNullable(
            _$ProductionComplexityEnumMap,
            v,
            unknownValue: ProductionComplexity.unknownDefaultOpenApi,
          ),
        ),
        description: $checkedConvert('description', (v) => v as String?),
        campaign: $checkedConvert('campaign', (v) => v as bool?),
        active: $checkedConvert('active', (v) => v as bool?),
        bookingModes: $checkedConvert(
          'bookingModes',
          (v) => (v as List<dynamic>?)
              ?.map((e) => $enumDecode(_$BookingModeEnumMap, e, unknownValue: BookingMode.unknownDefaultOpenApi))
              .toList(),
        ),
        defaultRoles: $checkedConvert(
          'defaultRoles',
          (v) => (v as List<dynamic>?)
              ?.map((e) => DefaultRoleView.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ProductionTypeViewToJson(ProductionTypeView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': ?instance.name,
      'category': ?_$ProductionCategoryEnumMap[instance.category],
      'complexity': ?_$ProductionComplexityEnumMap[instance.complexity],
      'description': ?instance.description,
      'campaign': ?instance.campaign,
      'active': ?instance.active,
      'bookingModes': ?instance.bookingModes
          ?.map((e) => _$BookingModeEnumMap[e]!)
          .toList(),
      'defaultRoles': ?instance.defaultRoles?.map((e) => e.toJson()).toList(),
    };

const _$ProductionCategoryEnumMap = {
  ProductionCategory.PHOTO_PRODUCTION: 'PHOTO_PRODUCTION',
  ProductionCategory.VIDEO_PRODUCTION: 'VIDEO_PRODUCTION',
  ProductionCategory.PODCAST_INTERVIEW: 'PODCAST_INTERVIEW',
  ProductionCategory.UGC_CONTENT: 'UGC_CONTENT',
  ProductionCategory.EVENT_COVERAGE: 'EVENT_COVERAGE',
  ProductionCategory.CAMPAIGN_PRODUCTION: 'CAMPAIGN_PRODUCTION',
  ProductionCategory.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$ProductionComplexityEnumMap = {
  ProductionComplexity.SIMPLE: 'SIMPLE',
  ProductionComplexity.STANDARD: 'STANDARD',
  ProductionComplexity.ADVANCED: 'ADVANCED',
  ProductionComplexity.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$BookingModeEnumMap = {
  BookingMode.BUILD: 'BUILD',
  BookingMode.SUGGEST: 'SUGGEST',
  BookingMode.CURATED: 'CURATED',
  BookingMode.unknownDefaultOpenApi: 'unknown_default_open_api',
};
