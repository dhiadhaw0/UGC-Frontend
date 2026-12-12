// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubscriptionView _$SubscriptionViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SubscriptionView', json, ($checkedConvert) {
      final val = SubscriptionView(
        id: $checkedConvert('id', (v) => v as String?),
        planId: $checkedConvert('planId', (v) => v as String?),
        planName: $checkedConvert('planName', (v) => v as String?),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$SubscriptionStatusEnumMap,
            v,
            unknownValue: SubscriptionStatus.unknownDefaultOpenApi,
          ),
        ),
        price: $checkedConvert('price', (v) => v as num?),
        currency: $checkedConvert('currency', (v) => v as String?),
        commissionPercent: $checkedConvert(
          'commissionPercent',
          (v) => v as num?,
        ),
        periodStart: $checkedConvert(
          'periodStart',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        periodEnd: $checkedConvert(
          'periodEnd',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        paidAt: $checkedConvert(
          'paidAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$SubscriptionViewToJson(SubscriptionView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'planId': ?instance.planId,
      'planName': ?instance.planName,
      'status': ?_$SubscriptionStatusEnumMap[instance.status],
      'price': ?instance.price,
      'currency': ?instance.currency,
      'commissionPercent': ?instance.commissionPercent,
      'periodStart': ?instance.periodStart?.toIso8601String(),
      'periodEnd': ?instance.periodEnd?.toIso8601String(),
      'paidAt': ?instance.paidAt?.toIso8601String(),
    };

const _$SubscriptionStatusEnumMap = {
  SubscriptionStatus.PENDING: 'PENDING',
  SubscriptionStatus.ACTIVE: 'ACTIVE',
  SubscriptionStatus.FAILED: 'FAILED',
  SubscriptionStatus.EXPIRED: 'EXPIRED',
  SubscriptionStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
