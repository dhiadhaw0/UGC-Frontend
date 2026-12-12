// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_plan_create_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubscriptionPlanCreateRequest _$SubscriptionPlanCreateRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SubscriptionPlanCreateRequest', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['code', 'name', 'monthlyPrice', 'commissionPercent'],
  );
  final val = SubscriptionPlanCreateRequest(
    code: $checkedConvert('code', (v) => v as String),
    name: $checkedConvert('name', (v) => v as String),
    description: $checkedConvert('description', (v) => v as String?),
    monthlyPrice: $checkedConvert('monthlyPrice', (v) => v as num),
    currency: $checkedConvert('currency', (v) => v as String?),
    commissionPercent: $checkedConvert('commissionPercent', (v) => v as num),
    sortOrder: $checkedConvert('sortOrder', (v) => (v as num?)?.toInt()),
  );
  return val;
});

Map<String, dynamic> _$SubscriptionPlanCreateRequestToJson(
  SubscriptionPlanCreateRequest instance,
) => <String, dynamic>{
  'code': instance.code,
  'name': instance.name,
  'description': ?instance.description,
  'monthlyPrice': instance.monthlyPrice,
  'currency': ?instance.currency,
  'commissionPercent': instance.commissionPercent,
  'sortOrder': ?instance.sortOrder,
};
