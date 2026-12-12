// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_rewards_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MyRewardsView _$MyRewardsViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MyRewardsView', json, ($checkedConvert) {
      final val = MyRewardsView(
        appliedPercent: $checkedConvert('appliedPercent', (v) => v as num?),
        standardPercent: $checkedConvert('standardPercent', (v) => v as num?),
        grants: $checkedConvert(
          'grants',
          (v) => (v as List<dynamic>?)
              ?.map((e) => RewardGrantView.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        referral: $checkedConvert(
          'referral',
          (v) => v == null
              ? null
              : ReferralSummary.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MyRewardsViewToJson(MyRewardsView instance) =>
    <String, dynamic>{
      'appliedPercent': ?instance.appliedPercent,
      'standardPercent': ?instance.standardPercent,
      'grants': ?instance.grants?.map((e) => e.toJson()).toList(),
      'referral': ?instance.referral?.toJson(),
    };
