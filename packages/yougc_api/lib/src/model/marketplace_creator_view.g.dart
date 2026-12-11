// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'marketplace_creator_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MarketplaceCreatorView _$MarketplaceCreatorViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MarketplaceCreatorView', json, ($checkedConvert) {
  final val = MarketplaceCreatorView(
    id: $checkedConvert('id', (v) => v as String?),
    displayName: $checkedConvert('displayName', (v) => v as String?),
    username: $checkedConvert('username', (v) => v as String?),
    primaryRole: $checkedConvert(
      'primaryRole',
      (v) => $enumDecodeNullable(
        _$CreativeRoleEnumMap,
        v,
        unknownValue: CreativeRole.unknownDefaultOpenApi,
      ),
    ),
    location: $checkedConvert('location', (v) => v as String?),
    tier: $checkedConvert(
      'tier',
      (v) => $enumDecodeNullable(
        _$CreatorTierEnumMap,
        v,
        unknownValue: CreatorTier.unknownDefaultOpenApi,
      ),
    ),
    ratingAvg: $checkedConvert('ratingAvg', (v) => v as num?),
    ratingCount: $checkedConvert('ratingCount', (v) => (v as num?)?.toInt()),
  );
  return val;
});

Map<String, dynamic> _$MarketplaceCreatorViewToJson(
  MarketplaceCreatorView instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'displayName': ?instance.displayName,
  'username': ?instance.username,
  'primaryRole': ?_$CreativeRoleEnumMap[instance.primaryRole],
  'location': ?instance.location,
  'tier': ?_$CreatorTierEnumMap[instance.tier],
  'ratingAvg': ?instance.ratingAvg,
  'ratingCount': ?instance.ratingCount,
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

const _$CreatorTierEnumMap = {
  CreatorTier.NANO: 'NANO',
  CreatorTier.MICRO: 'MICRO',
  CreatorTier.MID: 'MID',
  CreatorTier.MACRO: 'MACRO',
  CreatorTier.CELEB: 'CELEB',
  CreatorTier.unknownDefaultOpenApi: 'unknown_default_open_api',
};
