// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'earnings_total.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EarningsTotal _$EarningsTotalFromJson(Map<String, dynamic> json) =>
    $checkedCreate('EarningsTotal', json, ($checkedConvert) {
      final val = EarningsTotal(
        currency: $checkedConvert('currency', (v) => v as String?),
        inEscrow: $checkedConvert('inEscrow', (v) => v as num?),
        released: $checkedConvert('released', (v) => v as num?),
        platformFees: $checkedConvert('platformFees', (v) => v as num?),
        refunded: $checkedConvert('refunded', (v) => v as num?),
        withheld: $checkedConvert('withheld', (v) => v as num?),
      );
      return val;
    });

Map<String, dynamic> _$EarningsTotalToJson(EarningsTotal instance) =>
    <String, dynamic>{
      'currency': ?instance.currency,
      'inEscrow': ?instance.inEscrow,
      'released': ?instance.released,
      'platformFees': ?instance.platformFees,
      'refunded': ?instance.refunded,
      'withheld': ?instance.withheld,
    };
