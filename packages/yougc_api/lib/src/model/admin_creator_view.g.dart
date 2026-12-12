// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_creator_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminCreatorView _$AdminCreatorViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminCreatorView', json, ($checkedConvert) {
      final val = AdminCreatorView(
        id: $checkedConvert('id', (v) => v as String?),
        userId: $checkedConvert('userId', (v) => v as String?),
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
        verificationStatus: $checkedConvert(
          'verificationStatus',
          (v) => $enumDecodeNullable(
            _$VerificationStatusEnumMap,
            v,
            unknownValue: VerificationStatus.unknownDefaultOpenApi,
          ),
        ),
        withholdingExempt: $checkedConvert(
          'withholdingExempt',
          (v) => v as bool?,
        ),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AdminCreatorViewToJson(AdminCreatorView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'userId': ?instance.userId,
      'displayName': ?instance.displayName,
      'username': ?instance.username,
      'primaryRole': ?_$CreativeRoleEnumMap[instance.primaryRole],
      'country': ?instance.country,
      'budgetTier': ?_$BudgetTierEnumMap[instance.budgetTier],
      'rateMin': ?instance.rateMin,
      'rateMax': ?instance.rateMax,
      'currency': ?instance.currency,
      'verificationStatus':
          ?_$VerificationStatusEnumMap[instance.verificationStatus],
      'withholdingExempt': ?instance.withholdingExempt,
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

const _$BudgetTierEnumMap = {
  BudgetTier.BUDGET_FRIENDLY: 'BUDGET_FRIENDLY',
  BudgetTier.STANDARD: 'STANDARD',
  BudgetTier.PREMIUM: 'PREMIUM',
  BudgetTier.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$VerificationStatusEnumMap = {
  VerificationStatus.PENDING: 'PENDING',
  VerificationStatus.VERIFIED: 'VERIFIED',
  VerificationStatus.REJECTED: 'REJECTED',
  VerificationStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
