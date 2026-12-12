// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_subscription_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MySubscriptionView _$MySubscriptionViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MySubscriptionView', json, ($checkedConvert) {
      final val = MySubscriptionView(
        current: $checkedConvert(
          'current',
          (v) => v == null
              ? null
              : SubscriptionView.fromJson(v as Map<String, dynamic>),
        ),
        next: $checkedConvert(
          'next',
          (v) => v == null
              ? null
              : SubscriptionView.fromJson(v as Map<String, dynamic>),
        ),
        effectiveCommissionPercent: $checkedConvert(
          'effectiveCommissionPercent',
          (v) => v as num?,
        ),
        standardCommissionPercent: $checkedConvert(
          'standardCommissionPercent',
          (v) => v as num?,
        ),
      );
      return val;
    });

Map<String, dynamic> _$MySubscriptionViewToJson(MySubscriptionView instance) =>
    <String, dynamic>{
      'current': ?instance.current?.toJson(),
      'next': ?instance.next?.toJson(),
      'effectiveCommissionPercent': ?instance.effectiveCommissionPercent,
      'standardCommissionPercent': ?instance.standardCommissionPercent,
    };
