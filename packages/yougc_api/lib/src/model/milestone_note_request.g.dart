// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'milestone_note_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MilestoneNoteRequest _$MilestoneNoteRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MilestoneNoteRequest', json, ($checkedConvert) {
  final val = MilestoneNoteRequest(
    message: $checkedConvert('message', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$MilestoneNoteRequestToJson(
  MilestoneNoteRequest instance,
) => <String, dynamic>{'message': ?instance.message};
