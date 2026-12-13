// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'size_role_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SizeRoleRequest _$SizeRoleRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SizeRoleRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['role']);
      final val = SizeRoleRequest(
        role: $checkedConvert(
          'role',
          (v) => $enumDecode(
            _$CreativeRoleEnumMap,
            v,
            unknownValue: CreativeRole.unknownDefaultOpenApi,
          ),
        ),
        quantity: $checkedConvert('quantity', (v) => (v as num?)?.toInt()),
      );
      return val;
    });

Map<String, dynamic> _$SizeRoleRequestToJson(SizeRoleRequest instance) =>
    <String, dynamic>{
      'role': _$CreativeRoleEnumMap[instance.role]!,
      'quantity': ?instance.quantity,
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
