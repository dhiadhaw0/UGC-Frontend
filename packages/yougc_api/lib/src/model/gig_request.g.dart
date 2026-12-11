// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gig_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GigRequest _$GigRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('GigRequest', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['title', 'description', 'role', 'packages'],
      );
      final val = GigRequest(
        title: $checkedConvert('title', (v) => v as String),
        description: $checkedConvert('description', (v) => v as String),
        role: $checkedConvert(
          'role',
          (v) => $enumDecode(
            _$CreativeRoleEnumMap,
            v,
            unknownValue: CreativeRole.unknownDefaultOpenApi,
          ),
        ),
        category: $checkedConvert(
          'category',
          (v) => $enumDecodeNullable(
            _$ProductionCategoryEnumMap,
            v,
            unknownValue: ProductionCategory.unknownDefaultOpenApi,
          ),
        ),
        packages: $checkedConvert(
          'packages',
          (v) => (v as List<dynamic>)
              .map((e) => PackageRequest.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$GigRequestToJson(GigRequest instance) =>
    <String, dynamic>{
      'title': instance.title,
      'description': instance.description,
      'role': _$CreativeRoleEnumMap[instance.role]!,
      'category': ?_$ProductionCategoryEnumMap[instance.category],
      'packages': instance.packages.map((e) => e.toJson()).toList(),
    };

const _$CreativeRoleEnumMap = {
  CreativeRole.PHOTOGRAPHER: 'PHOTOGRAPHER',
  CreativeRole.VIDEOGRAPHER: 'VIDEOGRAPHER',
  CreativeRole.MODEL: 'MODEL',
  CreativeRole.MUA: 'MUA',
  CreativeRole.STYLIST: 'STYLIST',
  CreativeRole.DA: 'DA',
  CreativeRole.AUDIO: 'AUDIO',
  CreativeRole.EDITOR: 'EDITOR',
  CreativeRole.PRODUCER: 'PRODUCER',
  CreativeRole.UGC_CREATOR: 'UGC_CREATOR',
  CreativeRole.STUDIO: 'STUDIO',
  CreativeRole.MARKETING_STRATEGIST: 'MARKETING_STRATEGIST',
  CreativeRole.COMMUNITY_MANAGER: 'COMMUNITY_MANAGER',
  CreativeRole.COPYWRITER: 'COPYWRITER',
  CreativeRole.GRAPHIC_DESIGNER: 'GRAPHIC_DESIGNER',
  CreativeRole.MOTION_DESIGNER: 'MOTION_DESIGNER',
  CreativeRole.SEO_SPECIALIST: 'SEO_SPECIALIST',
  CreativeRole.PAID_ADS: 'PAID_ADS',
  CreativeRole.PR_INFLUENCE: 'PR_INFLUENCE',
  CreativeRole.unknownDefaultOpenApi: 'unknown_default_open_api',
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
