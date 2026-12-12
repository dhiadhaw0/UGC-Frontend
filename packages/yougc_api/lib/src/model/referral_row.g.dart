// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'referral_row.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReferralRow _$ReferralRowFromJson(Map<String, dynamic> json) => $checkedCreate(
  'ReferralRow',
  json,
  ($checkedConvert) {
    final val = ReferralRow(
      id: $checkedConvert('id', (v) => v as String?),
      referrerCompany: $checkedConvert('referrerCompany', (v) => v as String?),
      referredCompany: $checkedConvert('referredCompany', (v) => v as String?),
      status: $checkedConvert(
        'status',
        (v) => $enumDecodeNullable(
          _$ReferralStatusEnumMap,
          v,
          unknownValue: ReferralStatus.unknownDefaultOpenApi,
        ),
      ),
      createdAt: $checkedConvert(
        'createdAt',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      rewardedAt: $checkedConvert(
        'rewardedAt',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
    );
    return val;
  },
);

Map<String, dynamic> _$ReferralRowToJson(ReferralRow instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'referrerCompany': ?instance.referrerCompany,
      'referredCompany': ?instance.referredCompany,
      'status': ?_$ReferralStatusEnumMap[instance.status],
      'createdAt': ?instance.createdAt?.toIso8601String(),
      'rewardedAt': ?instance.rewardedAt?.toIso8601String(),
    };

const _$ReferralStatusEnumMap = {
  ReferralStatus.PENDING: 'PENDING',
  ReferralStatus.REWARDED: 'REWARDED',
  ReferralStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
