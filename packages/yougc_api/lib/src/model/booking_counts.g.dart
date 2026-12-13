// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_counts.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BookingCounts _$BookingCountsFromJson(Map<String, dynamic> json) =>
    $checkedCreate('BookingCounts', json, ($checkedConvert) {
      final val = BookingCounts(
        total: $checkedConvert('total', (v) => (v as num?)?.toInt()),
        active: $checkedConvert('active', (v) => (v as num?)?.toInt()),
        completed: $checkedConvert('completed', (v) => (v as num?)?.toInt()),
        cancelled: $checkedConvert('cancelled', (v) => (v as num?)?.toInt()),
        disputed: $checkedConvert('disputed', (v) => (v as num?)?.toInt()),
      );
      return val;
    });

Map<String, dynamic> _$BookingCountsToJson(BookingCounts instance) =>
    <String, dynamic>{
      'total': ?instance.total,
      'active': ?instance.active,
      'completed': ?instance.completed,
      'cancelled': ?instance.cancelled,
      'disputed': ?instance.disputed,
    };
