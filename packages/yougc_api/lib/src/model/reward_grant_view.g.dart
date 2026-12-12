// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reward_grant_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RewardGrantView _$RewardGrantViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('RewardGrantView', json, ($checkedConvert) {
      final val = RewardGrantView(
        id: $checkedConvert('id', (v) => v as String?),
        source_: $checkedConvert(
          'source',
          (v) => $enumDecodeNullable(
            _$RewardSourceEnumMap,
            v,
            unknownValue: RewardSource.unknownDefaultOpenApi,
          ),
        ),
        commissionPercent: $checkedConvert(
          'commissionPercent',
          (v) => v as num?,
        ),
        startsAt: $checkedConvert(
          'startsAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        endsAt: $checkedConvert(
          'endsAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        active: $checkedConvert('active', (v) => v as bool?),
      );
      return val;
    }, fieldKeyMap: const {'source_': 'source'});

Map<String, dynamic> _$RewardGrantViewToJson(RewardGrantView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'source': ?_$RewardSourceEnumMap[instance.source_],
      'commissionPercent': ?instance.commissionPercent,
      'startsAt': ?instance.startsAt?.toIso8601String(),
      'endsAt': ?instance.endsAt?.toIso8601String(),
      'active': ?instance.active,
    };

const _$RewardSourceEnumMap = {
  RewardSource.PROMO: 'PROMO',
  RewardSource.REFERRAL: 'REFERRAL',
  RewardSource.unknownDefaultOpenApi: 'unknown_default_open_api',
};
