// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creator_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreatorView _$CreatorViewFromJson(Map<String, dynamic> json) => $checkedCreate(
  'CreatorView',
  json,
  ($checkedConvert) {
    final val = CreatorView(
      id: $checkedConvert('id', (v) => v as String?),
      displayName: $checkedConvert('displayName', (v) => v as String?),
      username: $checkedConvert('username', (v) => v as String?),
      bio: $checkedConvert('bio', (v) => v as String?),
      primaryRole: $checkedConvert(
        'primaryRole',
        (v) => $enumDecodeNullable(
          _$CreativeRoleEnumMap,
          v,
          unknownValue: CreativeRole.unknownDefaultOpenApi,
        ),
      ),
      secondaryRoles: $checkedConvert(
        'secondaryRoles',
        (v) => (v as List<dynamic>?)
            ?.map((e) => $enumDecode(_$CreativeRoleEnumMap, e, unknownValue: CreativeRole.unknownDefaultOpenApi))
            .toList(),
      ),
      location: $checkedConvert('location', (v) => v as String?),
      country: $checkedConvert('country', (v) => v as String?),
      budgetTier: $checkedConvert(
        'budgetTier',
        (v) => $enumDecodeNullable(
          _$BudgetTierEnumMap,
          v,
          unknownValue: BudgetTier.unknownDefaultOpenApi,
        ),
      ),
      rateMin: $checkedConvert('rateMin', (v) => v as num?),
      rateMax: $checkedConvert('rateMax', (v) => v as num?),
      currency: $checkedConvert('currency', (v) => v as String?),
      available: $checkedConvert('available', (v) => v as bool?),
      portfolioUrl: $checkedConvert('portfolioUrl', (v) => v as String?),
      experienceYears: $checkedConvert(
        'experienceYears',
        (v) => (v as num?)?.toInt(),
      ),
      ratingAvg: $checkedConvert('ratingAvg', (v) => v as num?),
      ratingCount: $checkedConvert('ratingCount', (v) => (v as num?)?.toInt()),
      tier: $checkedConvert(
        'tier',
        (v) => $enumDecodeNullable(
          _$CreatorTierEnumMap,
          v,
          unknownValue: CreatorTier.unknownDefaultOpenApi,
        ),
      ),
      verificationStatus: $checkedConvert(
        'verificationStatus',
        (v) => $enumDecodeNullable(
          _$VerificationStatusEnumMap,
          v,
          unknownValue: VerificationStatus.unknownDefaultOpenApi,
        ),
      ),
      portfolio: $checkedConvert(
        'portfolio',
        (v) => (v as List<dynamic>?)
            ?.map((e) => PortfolioItemView.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      availability: $checkedConvert(
        'availability',
        (v) => (v as List<dynamic>?)
            ?.map((e) => AvailabilityView.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
    );
    return val;
  },
);

Map<String, dynamic> _$CreatorViewToJson(CreatorView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'displayName': ?instance.displayName,
      'username': ?instance.username,
      'bio': ?instance.bio,
      'primaryRole': ?_$CreativeRoleEnumMap[instance.primaryRole],
      'secondaryRoles': ?instance.secondaryRoles
          ?.map((e) => _$CreativeRoleEnumMap[e]!)
          .toList(),
      'location': ?instance.location,
      'country': ?instance.country,
      'budgetTier': ?_$BudgetTierEnumMap[instance.budgetTier],
      'rateMin': ?instance.rateMin,
      'rateMax': ?instance.rateMax,
      'currency': ?instance.currency,
      'available': ?instance.available,
      'portfolioUrl': ?instance.portfolioUrl,
      'experienceYears': ?instance.experienceYears,
      'ratingAvg': ?instance.ratingAvg,
      'ratingCount': ?instance.ratingCount,
      'tier': ?_$CreatorTierEnumMap[instance.tier],
      'verificationStatus':
          ?_$VerificationStatusEnumMap[instance.verificationStatus],
      'portfolio': ?instance.portfolio?.map((e) => e.toJson()).toList(),
      'availability': ?instance.availability?.map((e) => e.toJson()).toList(),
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

const _$BudgetTierEnumMap = {
  BudgetTier.BUDGET_FRIENDLY: 'BUDGET_FRIENDLY',
  BudgetTier.STANDARD: 'STANDARD',
  BudgetTier.PREMIUM: 'PREMIUM',
  BudgetTier.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$CreatorTierEnumMap = {
  CreatorTier.NANO: 'NANO',
  CreatorTier.MICRO: 'MICRO',
  CreatorTier.MID: 'MID',
  CreatorTier.MACRO: 'MACRO',
  CreatorTier.CELEB: 'CELEB',
  CreatorTier.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$VerificationStatusEnumMap = {
  VerificationStatus.PENDING: 'PENDING',
  VerificationStatus.VERIFIED: 'VERIFIED',
  VerificationStatus.REJECTED: 'REJECTED',
  VerificationStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
