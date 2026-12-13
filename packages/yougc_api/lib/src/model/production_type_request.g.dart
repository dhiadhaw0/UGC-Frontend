// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'production_type_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductionTypeRequest _$ProductionTypeRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ProductionTypeRequest', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'name',
      'category',
      'complexity',
      'active',
      'bookingModes',
      'defaultRoles',
    ],
  );
  final val = ProductionTypeRequest(
    name: $checkedConvert('name', (v) => v as String),
    category: $checkedConvert(
      'category',
      (v) => $enumDecode(
        _$ProductionCategoryEnumMap,
        v,
        unknownValue: ProductionCategory.unknownDefaultOpenApi,
      ),
    ),
    complexity: $checkedConvert(
      'complexity',
      (v) => $enumDecode(
        _$ProductionComplexityEnumMap,
        v,
        unknownValue: ProductionComplexity.unknownDefaultOpenApi,
      ),
    ),
    description: $checkedConvert('description', (v) => v as String?),
    active: $checkedConvert('active', (v) => v as bool),
    bookingModes: $checkedConvert(
      'bookingModes',
      (v) => (v as List<dynamic>)
          .map((e) => $enumDecode(_$BookingModeEnumMap, e, unknownValue: BookingMode.unknownDefaultOpenApi))
          .toList(),
    ),
    defaultRoles: $checkedConvert(
      'defaultRoles',
      (v) => (v as List<dynamic>)
          .map((e) => DefaultRoleRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$ProductionTypeRequestToJson(
  ProductionTypeRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'category': _$ProductionCategoryEnumMap[instance.category]!,
  'complexity': _$ProductionComplexityEnumMap[instance.complexity]!,
  'description': ?instance.description,
  'active': instance.active,
  'bookingModes': instance.bookingModes
      .map((e) => _$BookingModeEnumMap[e]!)
      .toList(),
  'defaultRoles': instance.defaultRoles.map((e) => e.toJson()).toList(),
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
