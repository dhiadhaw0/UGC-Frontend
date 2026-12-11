// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rate_range_update.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RateRangeUpdate _$RateRangeUpdateFromJson(Map<String, dynamic> json) =>
    $checkedCreate('RateRangeUpdate', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['role', 'budgetTier', 'minRate', 'maxRate'],
      );
      final val = RateRangeUpdate(
        role: $checkedConvert(
          'role',
          (v) => $enumDecode(
            _$CreativeRoleEnumMap,
            v,
            unknownValue: CreativeRole.unknownDefaultOpenApi,
          ),
        ),
        budgetTier: $checkedConvert(
          'budgetTier',
          (v) => $enumDecode(
            _$BudgetTierEnumMap,
            v,
            unknownValue: BudgetTier.unknownDefaultOpenApi,
          ),
        ),
        minRate: $checkedConvert('minRate', (v) => v as num),
        maxRate: $checkedConvert('maxRate', (v) => v as num),
      );
      return val;
    });

Map<String, dynamic> _$RateRangeUpdateToJson(RateRangeUpdate instance) =>
    <String, dynamic>{
      'role': _$CreativeRoleEnumMap[instance.role]!,
      'budgetTier': _$BudgetTierEnumMap[instance.budgetTier]!,
      'minRate': instance.minRate,
      'maxRate': instance.maxRate,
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
