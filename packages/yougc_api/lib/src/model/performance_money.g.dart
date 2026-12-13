// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'performance_money.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PerformanceMoney _$PerformanceMoneyFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PerformanceMoney', json, ($checkedConvert) {
      final val = PerformanceMoney(
        currency: $checkedConvert('currency', (v) => v as String?),
        amount: $checkedConvert('amount', (v) => v as num?),
      );
      return val;
    });

Map<String, dynamic> _$PerformanceMoneyToJson(PerformanceMoney instance) =>
    <String, dynamic>{
      'currency': ?instance.currency,
      'amount': ?instance.amount,
    };
