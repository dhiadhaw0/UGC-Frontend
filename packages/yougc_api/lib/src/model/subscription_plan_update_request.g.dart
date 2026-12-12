// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_plan_update_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubscriptionPlanUpdateRequest _$SubscriptionPlanUpdateRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SubscriptionPlanUpdateRequest', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['name', 'monthlyPrice', 'commissionPercent', 'active'],
  );
  final val = SubscriptionPlanUpdateRequest(
    name: $checkedConvert('name', (v) => v as String),
    description: $checkedConvert('description', (v) => v as String?),
    monthlyPrice: $checkedConvert('monthlyPrice', (v) => v as num),
    commissionPercent: $checkedConvert('commissionPercent', (v) => v as num),
    sortOrder: $checkedConvert('sortOrder', (v) => (v as num?)?.toInt()),
    active: $checkedConvert('active', (v) => v as bool),
  );
  return val;
});

Map<String, dynamic> _$SubscriptionPlanUpdateRequestToJson(
  SubscriptionPlanUpdateRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': ?instance.description,
  'monthlyPrice': instance.monthlyPrice,
  'commissionPercent': instance.commissionPercent,
  'sortOrder': ?instance.sortOrder,
  'active': instance.active,
};
