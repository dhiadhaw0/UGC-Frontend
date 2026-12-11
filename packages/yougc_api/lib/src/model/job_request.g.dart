// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JobRequest _$JobRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('JobRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['title', 'description']);
      final val = JobRequest(
        title: $checkedConvert('title', (v) => v as String),
        description: $checkedConvert('description', (v) => v as String),
        requiredRole: $checkedConvert(
          'requiredRole',
          (v) => $enumDecodeNullable(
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
        budgetMin: $checkedConvert('budgetMin', (v) => v as num?),
        budgetMax: $checkedConvert('budgetMax', (v) => v as num?),
        location: $checkedConvert('location', (v) => v as String?),
        remote: $checkedConvert('remote', (v) => v as bool?),
        applyUntil: $checkedConvert(
          'applyUntil',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        dueDate: $checkedConvert(
          'dueDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$JobRequestToJson(JobRequest instance) =>
    <String, dynamic>{
      'title': instance.title,
      'description': instance.description,
      'requiredRole': ?_$CreativeRoleEnumMap[instance.requiredRole],
      'category': ?_$ProductionCategoryEnumMap[instance.category],
      'budgetMin': ?instance.budgetMin,
      'budgetMax': ?instance.budgetMax,
      'location': ?instance.location,
      'remote': ?instance.remote,
      'applyUntil': ?instance.applyUntil?.toIso8601String(),
      'dueDate': ?instance.dueDate?.toIso8601String(),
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
