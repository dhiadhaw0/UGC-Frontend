// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meeting_attendee_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MeetingAttendeeView _$MeetingAttendeeViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MeetingAttendeeView', json, ($checkedConvert) {
      final val = MeetingAttendeeView(
        name: $checkedConvert('name', (v) => v as String?),
        role: $checkedConvert('role', (v) => v as String?),
        response: $checkedConvert(
          'response',
          (v) => $enumDecodeNullable(
            _$MeetingResponseEnumMap,
            v,
            unknownValue: MeetingResponse.unknownDefaultOpenApi,
          ),
        ),
        you: $checkedConvert('you', (v) => v as bool?),
      );
      return val;
    });

Map<String, dynamic> _$MeetingAttendeeViewToJson(
  MeetingAttendeeView instance,
) => <String, dynamic>{
  'name': ?instance.name,
  'role': ?instance.role,
  'response': ?_$MeetingResponseEnumMap[instance.response],
  'you': ?instance.you,
};

const _$MeetingResponseEnumMap = {
  MeetingResponse.INVITED: 'INVITED',
  MeetingResponse.ACCEPTED: 'ACCEPTED',
  MeetingResponse.DECLINED: 'DECLINED',
  MeetingResponse.unknownDefaultOpenApi: 'unknown_default_open_api',
};
