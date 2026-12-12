// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'retainer_cycle_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RetainerCycleView _$RetainerCycleViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('RetainerCycleView', json, ($checkedConvert) {
      final val = RetainerCycleView(
        dueOn: $checkedConvert(
          'dueOn',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        bookingId: $checkedConvert('bookingId', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$RetainerCycleViewToJson(RetainerCycleView instance) =>
    <String, dynamic>{
      'dueOn': ?instance.dueOn?.toIso8601String(),
      'bookingId': ?instance.bookingId,
    };
