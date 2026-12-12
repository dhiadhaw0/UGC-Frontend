// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meeting_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MeetingRequest _$MeetingRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MeetingRequest', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['title', 'startsAt', 'durationMinutes'],
      );
      final val = MeetingRequest(
        title: $checkedConvert('title', (v) => v as String),
        description: $checkedConvert('description', (v) => v as String?),
        startsAt: $checkedConvert(
          'startsAt',
          (v) => DateTime.parse(v as String),
        ),
        durationMinutes: $checkedConvert(
          'durationMinutes',
          (v) => (v as num).toInt(),
        ),
        creatorIds: $checkedConvert(
          'creatorIds',
          (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
        ),
        meetingUrl: $checkedConvert('meetingUrl', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MeetingRequestToJson(MeetingRequest instance) =>
    <String, dynamic>{
      'title': instance.title,
      'description': ?instance.description,
      'startsAt': instance.startsAt.toIso8601String(),
      'durationMinutes': instance.durationMinutes,
      'creatorIds': ?instance.creatorIds,
      'meetingUrl': ?instance.meetingUrl,
    };
