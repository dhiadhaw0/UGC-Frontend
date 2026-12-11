// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gig_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GigView _$GigViewFromJson(Map<String, dynamic> json) => $checkedCreate(
  'GigView',
  json,
  ($checkedConvert) {
    final val = GigView(
      id: $checkedConvert('id', (v) => v as String?),
      creator: $checkedConvert(
        'creator',
        (v) => v == null
            ? null
            : MarketplaceCreatorView.fromJson(v as Map<String, dynamic>),
      ),
      title: $checkedConvert('title', (v) => v as String?),
      description: $checkedConvert('description', (v) => v as String?),
      role: $checkedConvert(
        'role',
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
      status: $checkedConvert(
        'status',
        (v) => $enumDecodeNullable(
          _$GigStatusEnumMap,
          v,
          unknownValue: GigStatus.unknownDefaultOpenApi,
        ),
      ),
      packages: $checkedConvert(
        'packages',
        (v) => (v as List<dynamic>?)
            ?.map((e) => PackageView.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      fromPrice: $checkedConvert('fromPrice', (v) => v as num?),
      currency: $checkedConvert('currency', (v) => v as String?),
      ordersCount: $checkedConvert('ordersCount', (v) => (v as num?)?.toInt()),
      createdAt: $checkedConvert(
        'createdAt',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
    );
    return val;
  },
);

Map<String, dynamic> _$GigViewToJson(GigView instance) => <String, dynamic>{
  'id': ?instance.id,
  'creator': ?instance.creator?.toJson(),
  'title': ?instance.title,
  'description': ?instance.description,
  'role': ?_$CreativeRoleEnumMap[instance.role],
  'category': ?_$ProductionCategoryEnumMap[instance.category],
  'status': ?_$GigStatusEnumMap[instance.status],
  'packages': ?instance.packages?.map((e) => e.toJson()).toList(),
  'fromPrice': ?instance.fromPrice,
  'currency': ?instance.currency,
  'ordersCount': ?instance.ordersCount,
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

const _$GigStatusEnumMap = {
  GigStatus.DRAFT: 'DRAFT',
  GigStatus.ACTIVE: 'ACTIVE',
  GigStatus.PAUSED: 'PAUSED',
  GigStatus.ARCHIVED: 'ARCHIVED',
  GigStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
