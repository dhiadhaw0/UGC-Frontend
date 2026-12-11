// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shortlist_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShortlistEntry _$ShortlistEntryFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ShortlistEntry', json, ($checkedConvert) {
      final val = ShortlistEntry(
        creatorId: $checkedConvert('creatorId', (v) => v as String?),
        displayName: $checkedConvert('displayName', (v) => v as String?),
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
        pricePerVideo: $checkedConvert('pricePerVideo', (v) => v as num?),
        brandFitScore: $checkedConvert(
          'brandFitScore',
          (v) => (v as num?)?.toDouble(),
        ),
        estimatedViews: $checkedConvert(
          'estimatedViews',
          (v) => (v as num?)?.toInt(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ShortlistEntryToJson(ShortlistEntry instance) =>
    <String, dynamic>{
      'creatorId': ?instance.creatorId,
      'displayName': ?instance.displayName,
      'handle': ?instance.handle,
      'platform': ?_$SocialPlatformEnumMap[instance.platform],
      'tier': ?_$CreatorTierEnumMap[instance.tier],
      'avgViews': ?instance.avgViews,
      'engagementRate': ?instance.engagementRate,
      'pricePerVideo': ?instance.pricePerVideo,
      'brandFitScore': ?instance.brandFitScore,
      'estimatedViews': ?instance.estimatedViews,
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
