// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_selection.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MemberSelection _$MemberSelectionFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MemberSelection', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['creatorId', 'role']);
      final val = MemberSelection(
        creatorId: $checkedConvert('creatorId', (v) => v as String),
        role: $checkedConvert(
          'role',
          (v) => $enumDecode(
            _$CreativeRoleEnumMap,
            v,
            unknownValue: CreativeRole.unknownDefaultOpenApi,
          ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MemberSelectionToJson(MemberSelection instance) =>
    <String, dynamic>{
      'creatorId': instance.creatorId,
      'role': _$CreativeRoleEnumMap[instance.role]!,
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
