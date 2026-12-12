// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'referral_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReferralSummary _$ReferralSummaryFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ReferralSummary', json, ($checkedConvert) {
      final val = ReferralSummary(
        code: $checkedConvert('code', (v) => v as String?),
        referred: $checkedConvert('referred', (v) => v as bool?),
        rewardEnabled: $checkedConvert('rewardEnabled', (v) => v as bool?),
        rewardPercent: $checkedConvert('rewardPercent', (v) => v as num?),
        rewardDays: $checkedConvert('rewardDays', (v) => (v as num?)?.toInt()),
        referredCount: $checkedConvert(
          'referredCount',
          (v) => (v as num?)?.toInt(),
        ),
        rewardedCount: $checkedConvert(
          'rewardedCount',
          (v) => (v as num?)?.toInt(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ReferralSummaryToJson(ReferralSummary instance) =>
    <String, dynamic>{
      'code': ?instance.code,
      'referred': ?instance.referred,
      'rewardEnabled': ?instance.rewardEnabled,
      'rewardPercent': ?instance.rewardPercent,
      'rewardDays': ?instance.rewardDays,
      'referredCount': ?instance.referredCount,
      'rewardedCount': ?instance.rewardedCount,
    };
