// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'brand_subscription_row.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BrandSubscriptionRow _$BrandSubscriptionRowFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('BrandSubscriptionRow', json, ($checkedConvert) {
  final val = BrandSubscriptionRow(
    id: $checkedConvert('id', (v) => v as String?),
    brandId: $checkedConvert('brandId', (v) => v as String?),
    companyName: $checkedConvert('companyName', (v) => v as String?),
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
    commissionPercent: $checkedConvert('commissionPercent', (v) => v as num?),
    periodStart: $checkedConvert(
      'periodStart',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    periodEnd: $checkedConvert(
      'periodEnd',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
  );
  return val;
});

Map<String, dynamic> _$BrandSubscriptionRowToJson(
  BrandSubscriptionRow instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'brandId': ?instance.brandId,
  'companyName': ?instance.companyName,
  'planId': ?instance.planId,
  'planName': ?instance.planName,
  'status': ?_$SubscriptionStatusEnumMap[instance.status],
  'price': ?instance.price,
  'currency': ?instance.currency,
  'commissionPercent': ?instance.commissionPercent,
  'periodStart': ?instance.periodStart?.toIso8601String(),
  'periodEnd': ?instance.periodEnd?.toIso8601String(),
};

const _$SubscriptionStatusEnumMap = {
  SubscriptionStatus.PENDING: 'PENDING',
  SubscriptionStatus.ACTIVE: 'ACTIVE',
  SubscriptionStatus.FAILED: 'FAILED',
  SubscriptionStatus.EXPIRED: 'EXPIRED',
  SubscriptionStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
