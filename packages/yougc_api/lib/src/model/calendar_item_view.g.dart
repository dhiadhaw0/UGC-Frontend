// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calendar_item_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CalendarItemView _$CalendarItemViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CalendarItemView', json, ($checkedConvert) {
      final val = CalendarItemView(
        kind: $checkedConvert(
          'kind',
          (v) => $enumDecodeNullable(
            _$CalendarItemKindEnumMap,
            v,
            unknownValue: CalendarItemKind.unknownDefaultOpenApi,
          ),
        ),
        id: $checkedConvert('id', (v) => v as String?),
        bookingId: $checkedConvert('bookingId', (v) => v as String?),
        bookingTitle: $checkedConvert('bookingTitle', (v) => v as String?),
        title: $checkedConvert('title', (v) => v as String?),
        date: $checkedConvert(
          'date',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        startsAt: $checkedConvert(
          'startsAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        durationMinutes: $checkedConvert(
          'durationMinutes',
          (v) => (v as num?)?.toInt(),
        ),
        allDay: $checkedConvert('allDay', (v) => v as bool?),
        status: $checkedConvert('status', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$CalendarItemViewToJson(CalendarItemView instance) =>
    <String, dynamic>{
      'kind': ?_$CalendarItemKindEnumMap[instance.kind],
      'id': ?instance.id,
      'bookingId': ?instance.bookingId,
      'bookingTitle': ?instance.bookingTitle,
      'title': ?instance.title,
      'date': ?instance.date?.toIso8601String(),
      'startsAt': ?instance.startsAt?.toIso8601String(),
      'durationMinutes': ?instance.durationMinutes,
      'allDay': ?instance.allDay,
      'status': ?instance.status,
    };

const _$CalendarItemKindEnumMap = {
  CalendarItemKind.MEETING: 'MEETING',
  CalendarItemKind.MILESTONE: 'MILESTONE',
  CalendarItemKind.TASK: 'TASK',
  CalendarItemKind.SHOOT: 'SHOOT',
  CalendarItemKind.unknownDefaultOpenApi: 'unknown_default_open_api',
};
