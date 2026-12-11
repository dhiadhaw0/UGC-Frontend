// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creator_update.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreatorUpdate _$CreatorUpdateFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CreatorUpdate', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'displayName',
          'username',
          'primaryRole',
          'available',
        ],
      );
      final val = CreatorUpdate(
        displayName: $checkedConvert('displayName', (v) => v as String),
        username: $checkedConvert('username', (v) => v as String),
        bio: $checkedConvert('bio', (v) => v as String?),
        primaryRole: $checkedConvert(
          'primaryRole',
          (v) => $enumDecode(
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
        available: $checkedConvert('available', (v) => v as bool),
        portfolioUrl: $checkedConvert('portfolioUrl', (v) => v as String?),
        experienceYears: $checkedConvert(
          'experienceYears',
          (v) => (v as num?)?.toInt(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$CreatorUpdateToJson(CreatorUpdate instance) =>
    <String, dynamic>{
      'displayName': instance.displayName,
      'username': instance.username,
      'bio': ?instance.bio,
      'primaryRole': _$CreativeRoleEnumMap[instance.primaryRole]!,
      'secondaryRoles': ?instance.secondaryRoles
          ?.map((e) => _$CreativeRoleEnumMap[e]!)
          .toList(),
      'location': ?instance.location,
      'country': ?instance.country,
      'budgetTier': ?_$BudgetTierEnumMap[instance.budgetTier],
      'rateMin': ?instance.rateMin,
      'rateMax': ?instance.rateMax,
      'currency': ?instance.currency,
      'available': instance.available,
      'portfolioUrl': ?instance.portfolioUrl,
      'experienceYears': ?instance.experienceYears,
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
