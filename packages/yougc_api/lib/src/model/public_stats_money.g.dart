// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'public_stats_money.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PublicStatsMoney _$PublicStatsMoneyFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PublicStatsMoney', json, ($checkedConvert) {
      final val = PublicStatsMoney(
        currency: $checkedConvert('currency', (v) => v as String?),
        amount: $checkedConvert('amount', (v) => v as num?),
      );
      return val;
    });

Map<String, dynamic> _$PublicStatsMoneyToJson(PublicStatsMoney instance) =>
    <String, dynamic>{
      'currency': ?instance.currency,
      'amount': ?instance.amount,
    };
