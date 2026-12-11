// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ugc_profile_update.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UgcProfileUpdate _$UgcProfileUpdateFromJson(Map<String, dynamic> json) =>
    $checkedCreate('UgcProfileUpdate', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'handle',
          'platform',
          'avgViews',
          'engagementRate',
          'pricePerVideo',
        ],
      );
      final val = UgcProfileUpdate(
        handle: $checkedConvert('handle', (v) => v as String),
        platform: $checkedConvert(
          'platform',
          (v) => $enumDecode(
            _$SocialPlatformEnumMap,
            v,
            unknownValue: SocialPlatform.unknownDefaultOpenApi,
          ),
        ),
        avgViews: $checkedConvert('avgViews', (v) => (v as num).toInt()),
        engagementRate: $checkedConvert('engagementRate', (v) => v as num),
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
        pricePerVideo: $checkedConvert('pricePerVideo', (v) => v as num),
        acceptsGifted: $checkedConvert('acceptsGifted', (v) => v as bool?),
        acceptsPaid: $checkedConvert('acceptsPaid', (v) => v as bool?),
        categoryIds: $checkedConvert(
          'categoryIds',
          (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
        ),
        tagIds: $checkedConvert(
          'tagIds',
          (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$UgcProfileUpdateToJson(UgcProfileUpdate instance) =>
    <String, dynamic>{
      'handle': instance.handle,
      'platform': _$SocialPlatformEnumMap[instance.platform]!,
      'avgViews': instance.avgViews,
      'engagementRate': instance.engagementRate,
      'postingFrequency': ?instance.postingFrequency,
      'audienceGeo': ?instance.audienceGeo,
      'audienceAge': ?instance.audienceAge,
      'audienceGender': ?instance.audienceGender,
      'pricePerVideo': instance.pricePerVideo,
      'acceptsGifted': ?instance.acceptsGifted,
      'acceptsPaid': ?instance.acceptsPaid,
      'categoryIds': ?instance.categoryIds,
      'tagIds': ?instance.tagIds,
    };

const _$SocialPlatformEnumMap = {
  SocialPlatform.INSTAGRAM: 'INSTAGRAM',
  SocialPlatform.TIKTOK: 'TIKTOK',
  SocialPlatform.YOUTUBE: 'YOUTUBE',
  SocialPlatform.unknownDefaultOpenApi: 'unknown_default_open_api',
};
