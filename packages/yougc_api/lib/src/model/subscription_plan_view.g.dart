// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_plan_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubscriptionPlanView _$SubscriptionPlanViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SubscriptionPlanView', json, ($checkedConvert) {
  final val = SubscriptionPlanView(
    id: $checkedConvert('id', (v) => v as String?),
    code: $checkedConvert('code', (v) => v as String?),
    name: $checkedConvert('name', (v) => v as String?),
    description: $checkedConvert('description', (v) => v as String?),
    monthlyPrice: $checkedConvert('monthlyPrice', (v) => v as num?),
    currency: $checkedConvert('currency', (v) => v as String?),
    commissionPercent: $checkedConvert('commissionPercent', (v) => v as num?),
    active: $checkedConvert('active', (v) => v as bool?),
    sortOrder: $checkedConvert('sortOrder', (v) => (v as num?)?.toInt()),
  );
  return val;
});

Map<String, dynamic> _$SubscriptionPlanViewToJson(
  SubscriptionPlanView instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'code': ?instance.code,
  'name': ?instance.name,
  'description': ?instance.description,
  'monthlyPrice': ?instance.monthlyPrice,
  'currency': ?instance.currency,
  'commissionPercent': ?instance.commissionPercent,
  'active': ?instance.active,
  'sortOrder': ?instance.sortOrder,
};
