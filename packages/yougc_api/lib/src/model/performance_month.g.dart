// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'performance_month.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PerformanceMonth _$PerformanceMonthFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PerformanceMonth', json, ($checkedConvert) {
      final val = PerformanceMonth(
        month: $checkedConvert('month', (v) => v as String?),
        currency: $checkedConvert('currency', (v) => v as String?),
        amount: $checkedConvert('amount', (v) => v as num?),
        count: $checkedConvert('count', (v) => (v as num?)?.toInt()),
      );
      return val;
    });

Map<String, dynamic> _$PerformanceMonthToJson(PerformanceMonth instance) =>
    <String, dynamic>{
      'month': ?instance.month,
      'currency': ?instance.currency,
      'amount': ?instance.amount,
      'count': ?instance.count,
    };
