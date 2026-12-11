// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'earnings_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EarningsView _$EarningsViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('EarningsView', json, ($checkedConvert) {
      final val = EarningsView(
        totals: $checkedConvert(
          'totals',
          (v) => (v as List<dynamic>?)
              ?.map((e) => EarningsTotal.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        items: $checkedConvert(
          'items',
          (v) => v == null
              ? null
              : PageResponseEarningItem.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$EarningsViewToJson(EarningsView instance) =>
    <String, dynamic>{
      'totals': ?instance.totals?.map((e) => e.toJson()).toList(),
      'items': ?instance.items?.toJson(),
    };
