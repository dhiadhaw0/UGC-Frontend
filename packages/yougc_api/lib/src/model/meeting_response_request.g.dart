// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meeting_response_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MeetingResponseRequest _$MeetingResponseRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MeetingResponseRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['accept']);
  final val = MeetingResponseRequest(
    accept: $checkedConvert('accept', (v) => v as bool),
  );
  return val;
});

Map<String, dynamic> _$MeetingResponseRequestToJson(
  MeetingResponseRequest instance,
) => <String, dynamic>{'accept': instance.accept};
