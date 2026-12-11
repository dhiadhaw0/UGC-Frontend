// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ugc_profile_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UgcProfileView _$UgcProfileViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('UgcProfileView', json, ($checkedConvert) {
      final val = UgcProfileView(
        id: $checkedConvert('id', (v) => v as String?),
        creatorId: $checkedConvert('creatorId', (v) => v as String?),
        handle: $checkedConvert('handle', (v) => v as String?),
        platform: $checkedConvert(
          'platform',
          (v) => $enumDecodeNullable(
            _$SocialPlatformEnumMap,
            v,
            unknownValue: SocialPlatform.unknownDefaultOpenApi,
          ),
        ),
        tier: $checkedConvert(
          'tier',
          (v) => $enumDecodeNullable(
            _$CreatorTierEnumMap,
            v,
            unknownValue: CreatorTier.unknownDefaultOpenApi,
          ),
        ),
        avgViews: $checkedConvert('avgViews', (v) => (v as num?)?.toInt()),
        engagementRate: $checkedConvert('engagementRate', (v) => v as num?),
        postingFrequency: $checkedConvert('postingFrequency', (v) => v as num?),
        audienceGeo: $checkedConvert(
          'audienceGeo',
          (v) => (v as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toDouble()),
          ),
        ),
        audienceAge: $checkedConvert(
          'audienceAge',
          (v) => (v as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toDouble()),
          ),
        ),
        audienceGender: $checkedConvert(
          'audienceGender',
          (v) => (v as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toDouble()),
          ),
        ),
        performanceScore: $checkedConvert('performanceScore', (v) => v as num?),
        reliabilityScore: $checkedConvert('reliabilityScore', (v) => v as num?),
        acceptanceRate: $checkedConvert('acceptanceRate', (v) => v as num?),
        deliveryTimeDays: $checkedConvert(
          'deliveryTimeDays',
          (v) => (v as num?)?.toInt(),
        ),
        pricePerVideo: $checkedConvert('pricePerVideo', (v) => v as num?),
        acceptsGifted: $checkedConvert('acceptsGifted', (v) => v as bool?),
        acceptsPaid: $checkedConvert('acceptsPaid', (v) => v as bool?),
        categories: $checkedConvert(
          'categories',
          (v) => (v as List<dynamic>?)
              ?.map((e) => NamedRef.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        tags: $checkedConvert(
          'tags',
          (v) => (v as List<dynamic>?)
              ?.map((e) => TagView.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$UgcProfileViewToJson(UgcProfileView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'creatorId': ?instance.creatorId,
      'handle': ?instance.handle,
      'platform': ?_$SocialPlatformEnumMap[instance.platform],
      'tier': ?_$CreatorTierEnumMap[instance.tier],
      'avgViews': ?instance.avgViews,
      'engagementRate': ?instance.engagementRate,
      'postingFrequency': ?instance.postingFrequency,
      'audienceGeo': ?instance.audienceGeo,
      'audienceAge': ?instance.audienceAge,
      'audienceGender': ?instance.audienceGender,
      'performanceScore': ?instance.performanceScore,
      'reliabilityScore': ?instance.reliabilityScore,
      'acceptanceRate': ?instance.acceptanceRate,
      'deliveryTimeDays': ?instance.deliveryTimeDays,
      'pricePerVideo': ?instance.pricePerVideo,
      'acceptsGifted': ?instance.acceptsGifted,
      'acceptsPaid': ?instance.acceptsPaid,
      'categories': ?instance.categories?.map((e) => e.toJson()).toList(),
      'tags': ?instance.tags?.map((e) => e.toJson()).toList(),
    };

const _$SocialPlatformEnumMap = {
  SocialPlatform.INSTAGRAM: 'INSTAGRAM',
  SocialPlatform.TIKTOK: 'TIKTOK',
  SocialPlatform.YOUTUBE: 'YOUTUBE',
  SocialPlatform.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$CreatorTierEnumMap = {
  CreatorTier.NANO: 'NANO',
  CreatorTier.MICRO: 'MICRO',
  CreatorTier.MID: 'MID',
  CreatorTier.MACRO: 'MACRO',
  CreatorTier.CELEB: 'CELEB',
  CreatorTier.unknownDefaultOpenApi: 'unknown_default_open_api',
};
