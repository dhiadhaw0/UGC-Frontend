// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JobView _$JobViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('JobView', json, ($checkedConvert) {
      final val = JobView(
        id: $checkedConvert('id', (v) => v as String?),
        brandId: $checkedConvert('brandId', (v) => v as String?),
        brandName: $checkedConvert('brandName', (v) => v as String?),
        title: $checkedConvert('title', (v) => v as String?),
        description: $checkedConvert('description', (v) => v as String?),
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
        currency: $checkedConvert('currency', (v) => v as String?),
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
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$JobStatusEnumMap,
            v,
            unknownValue: JobStatus.unknownDefaultOpenApi,
          ),
        ),
        applicationCount: $checkedConvert(
          'applicationCount',
          (v) => (v as num?)?.toInt(),
        ),
        myApplication: $checkedConvert(
          'myApplication',
          (v) => v == null
              ? null
              : ApplicationView.fromJson(v as Map<String, dynamic>),
        ),
        bookingId: $checkedConvert('bookingId', (v) => v as String?),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$JobViewToJson(JobView instance) => <String, dynamic>{
  'id': ?instance.id,
  'brandId': ?instance.brandId,
  'brandName': ?instance.brandName,
  'title': ?instance.title,
  'description': ?instance.description,
  'requiredRole': ?_$CreativeRoleEnumMap[instance.requiredRole],
  'category': ?_$ProductionCategoryEnumMap[instance.category],
  'budgetMin': ?instance.budgetMin,
  'budgetMax': ?instance.budgetMax,
  'currency': ?instance.currency,
  'location': ?instance.location,
  'remote': ?instance.remote,
  'applyUntil': ?instance.applyUntil?.toIso8601String(),
  'dueDate': ?instance.dueDate?.toIso8601String(),
  'status': ?_$JobStatusEnumMap[instance.status],
  'applicationCount': ?instance.applicationCount,
  'myApplication': ?instance.myApplication?.toJson(),
  'bookingId': ?instance.bookingId,
  'createdAt': ?instance.createdAt?.toIso8601String(),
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

const _$JobStatusEnumMap = {
  JobStatus.OPEN: 'OPEN',
  JobStatus.CLOSED: 'CLOSED',
  JobStatus.FILLED: 'FILLED',
  JobStatus.CANCELLED: 'CANCELLED',
  JobStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
