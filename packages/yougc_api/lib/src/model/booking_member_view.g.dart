// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_member_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BookingMemberView _$BookingMemberViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('BookingMemberView', json, ($checkedConvert) {
      final val = BookingMemberView(
        id: $checkedConvert('id', (v) => v as String?),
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
        inviteStatus: $checkedConvert(
          'inviteStatus',
          (v) => $enumDecodeNullable(
            _$MemberInviteStatusEnumMap,
            v,
            unknownValue: MemberInviteStatus.unknownDefaultOpenApi,
          ),
        ),
        respondedAt: $checkedConvert(
          'respondedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        expiresAt: $checkedConvert(
          'expiresAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        replacedByMemberId: $checkedConvert(
          'replacedByMemberId',
          (v) => v as String?,
        ),
      );
      return val;
    });

Map<String, dynamic> _$BookingMemberViewToJson(BookingMemberView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'creatorId': ?instance.creatorId,
      'displayName': ?instance.displayName,
      'username': ?instance.username,
      'role': ?_$CreativeRoleEnumMap[instance.role],
      'rate': ?instance.rate,
      'inviteStatus': ?_$MemberInviteStatusEnumMap[instance.inviteStatus],
      'respondedAt': ?instance.respondedAt?.toIso8601String(),
      'expiresAt': ?instance.expiresAt?.toIso8601String(),
      'replacedByMemberId': ?instance.replacedByMemberId,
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

const _$MemberInviteStatusEnumMap = {
  MemberInviteStatus.INVITED: 'INVITED',
  MemberInviteStatus.ACCEPTED: 'ACCEPTED',
  MemberInviteStatus.DECLINED: 'DECLINED',
  MemberInviteStatus.EXPIRED: 'EXPIRED',
  MemberInviteStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
