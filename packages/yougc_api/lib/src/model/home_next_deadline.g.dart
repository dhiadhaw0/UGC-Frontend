// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_next_deadline.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HomeNextDeadline _$HomeNextDeadlineFromJson(Map<String, dynamic> json) =>
    $checkedCreate('HomeNextDeadline', json, ($checkedConvert) {
      final val = HomeNextDeadline(
        kind: $checkedConvert(
          'kind',
          (v) => $enumDecodeNullable(
            _$CalendarItemKindEnumMap,
            v,
            unknownValue: CalendarItemKind.unknownDefaultOpenApi,
          ),
        ),
        itemId: $checkedConvert('itemId', (v) => v as String?),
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
      );
      return val;
    });

Map<String, dynamic> _$HomeNextDeadlineToJson(HomeNextDeadline instance) =>
    <String, dynamic>{
      'kind': ?_$CalendarItemKindEnumMap[instance.kind],
      'itemId': ?instance.itemId,
      'bookingId': ?instance.bookingId,
      'bookingTitle': ?instance.bookingTitle,
      'title': ?instance.title,
      'date': ?instance.date?.toIso8601String(),
      'startsAt': ?instance.startsAt?.toIso8601String(),
    };

const _$CalendarItemKindEnumMap = {
  CalendarItemKind.MEETING: 'MEETING',
  CalendarItemKind.MILESTONE: 'MILESTONE',
  CalendarItemKind.TASK: 'TASK',
  CalendarItemKind.SHOOT: 'SHOOT',
  CalendarItemKind.unknownDefaultOpenApi: 'unknown_default_open_api',
};
