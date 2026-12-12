// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meeting_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MeetingView _$MeetingViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MeetingView', json, ($checkedConvert) {
      final val = MeetingView(
        id: $checkedConvert('id', (v) => v as String?),
        bookingId: $checkedConvert('bookingId', (v) => v as String?),
        title: $checkedConvert('title', (v) => v as String?),
        description: $checkedConvert('description', (v) => v as String?),
        startsAt: $checkedConvert(
          'startsAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        endsAt: $checkedConvert(
          'endsAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        durationMinutes: $checkedConvert(
          'durationMinutes',
          (v) => (v as num?)?.toInt(),
        ),
        meetingUrl: $checkedConvert('meetingUrl', (v) => v as String?),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$MeetingStatusEnumMap,
            v,
            unknownValue: MeetingStatus.unknownDefaultOpenApi,
          ),
        ),
        organizerName: $checkedConvert('organizerName', (v) => v as String?),
        organizerRole: $checkedConvert('organizerRole', (v) => v as String?),
        attendees: $checkedConvert(
          'attendees',
          (v) => (v as List<dynamic>?)
              ?.map(
                (e) => MeetingAttendeeView.fromJson(e as Map<String, dynamic>),
              )
              .toList(),
        ),
        myResponse: $checkedConvert(
          'myResponse',
          (v) => $enumDecodeNullable(
            _$MeetingResponseEnumMap,
            v,
            unknownValue: MeetingResponse.unknownDefaultOpenApi,
          ),
        ),
        canManage: $checkedConvert('canManage', (v) => v as bool?),
        conflicts: $checkedConvert(
          'conflicts',
          (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
        ),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MeetingViewToJson(MeetingView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'bookingId': ?instance.bookingId,
      'title': ?instance.title,
      'description': ?instance.description,
      'startsAt': ?instance.startsAt?.toIso8601String(),
      'endsAt': ?instance.endsAt?.toIso8601String(),
      'durationMinutes': ?instance.durationMinutes,
      'meetingUrl': ?instance.meetingUrl,
      'status': ?_$MeetingStatusEnumMap[instance.status],
      'organizerName': ?instance.organizerName,
      'organizerRole': ?instance.organizerRole,
      'attendees': ?instance.attendees?.map((e) => e.toJson()).toList(),
      'myResponse': ?_$MeetingResponseEnumMap[instance.myResponse],
      'canManage': ?instance.canManage,
      'conflicts': ?instance.conflicts,
      'createdAt': ?instance.createdAt?.toIso8601String(),
    };

const _$MeetingStatusEnumMap = {
  MeetingStatus.SCHEDULED: 'SCHEDULED',
  MeetingStatus.CANCELLED: 'CANCELLED',
  MeetingStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$MeetingResponseEnumMap = {
  MeetingResponse.INVITED: 'INVITED',
  MeetingResponse.ACCEPTED: 'ACCEPTED',
  MeetingResponse.DECLINED: 'DECLINED',
  MeetingResponse.unknownDefaultOpenApi: 'unknown_default_open_api',
};
