// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_member_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TeamMemberView _$TeamMemberViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('TeamMemberView', json, ($checkedConvert) {
      final val = TeamMemberView(
        creatorId: $checkedConvert('creatorId', (v) => v as String?),
        displayName: $checkedConvert('displayName', (v) => v as String?),
        username: $checkedConvert('username', (v) => v as String?),
        role: $checkedConvert(
          'role',
          (v) => $enumDecodeNullable(
            _$CreativeRoleEnumMap,
            v,
            unknownValue: CreativeRole.unknownDefaultOpenApi,
          ),
        ),
        rate: $checkedConvert('rate', (v) => v as num?),
        location: $checkedConvert('location', (v) => v as String?),
        ratingAvg: $checkedConvert('ratingAvg', (v) => v as num?),
        ratingCount: $checkedConvert(
          'ratingCount',
          (v) => (v as num?)?.toInt(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$TeamMemberViewToJson(TeamMemberView instance) =>
    <String, dynamic>{
      'creatorId': ?instance.creatorId,
      'displayName': ?instance.displayName,
      'username': ?instance.username,
      'role': ?_$CreativeRoleEnumMap[instance.role],
      'rate': ?instance.rate,
      'location': ?instance.location,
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
