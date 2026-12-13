// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'performance_rating.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PerformanceRating _$PerformanceRatingFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PerformanceRating', json, ($checkedConvert) {
      final val = PerformanceRating(
        average: $checkedConvert('average', (v) => v as num?),
        count: $checkedConvert('count', (v) => (v as num?)?.toInt()),
      );
      return val;
    });

Map<String, dynamic> _$PerformanceRatingToJson(PerformanceRating instance) =>
    <String, dynamic>{'average': ?instance.average, 'count': ?instance.count};
