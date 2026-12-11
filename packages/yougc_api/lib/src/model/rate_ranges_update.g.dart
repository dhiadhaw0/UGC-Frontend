// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rate_ranges_update.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RateRangesUpdate _$RateRangesUpdateFromJson(Map<String, dynamic> json) =>
    $checkedCreate('RateRangesUpdate', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['ranges']);
      final val = RateRangesUpdate(
        ranges: $checkedConvert(
          'ranges',
          (v) => (v as List<dynamic>)
              .map((e) => RateRangeUpdate.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$RateRangesUpdateToJson(RateRangesUpdate instance) =>
    <String, dynamic>{
      'ranges': instance.ranges.map((e) => e.toJson()).toList(),
    };
