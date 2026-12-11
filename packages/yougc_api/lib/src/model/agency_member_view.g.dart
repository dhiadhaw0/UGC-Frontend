// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agency_member_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AgencyMemberView _$AgencyMemberViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AgencyMemberView', json, ($checkedConvert) {
      final val = AgencyMemberView(
        memberId: $checkedConvert('memberId', (v) => v as String?),
        creator: $checkedConvert(
          'creator',
          (v) => v == null
              ? null
              : MarketplaceCreatorView.fromJson(v as Map<String, dynamic>),
        ),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$AgencyMemberStatusEnumMap,
            v,
            unknownValue: AgencyMemberStatus.unknownDefaultOpenApi,
          ),
        ),
        shareBps: $checkedConvert('shareBps', (v) => (v as num?)?.toInt()),
        owner: $checkedConvert('owner', (v) => v as bool?),
        accountManager: $checkedConvert('accountManager', (v) => v as bool?),
        joinedAt: $checkedConvert(
          'joinedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AgencyMemberViewToJson(AgencyMemberView instance) =>
    <String, dynamic>{
      'memberId': ?instance.memberId,
      'creator': ?instance.creator?.toJson(),
      'status': ?_$AgencyMemberStatusEnumMap[instance.status],
      'shareBps': ?instance.shareBps,
      'owner': ?instance.owner,
      'accountManager': ?instance.accountManager,
      'joinedAt': ?instance.joinedAt?.toIso8601String(),
    };

const _$AgencyMemberStatusEnumMap = {
  AgencyMemberStatus.INVITED: 'INVITED',
  AgencyMemberStatus.ACTIVE: 'ACTIVE',
  AgencyMemberStatus.DECLINED: 'DECLINED',
  AgencyMemberStatus.LEFT: 'LEFT',
  AgencyMemberStatus.REMOVED: 'REMOVED',
  AgencyMemberStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
