// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'milestone_required_note_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MilestoneRequiredNoteRequest _$MilestoneRequiredNoteRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MilestoneRequiredNoteRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['message']);
  final val = MilestoneRequiredNoteRequest(
    message: $checkedConvert('message', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$MilestoneRequiredNoteRequestToJson(
  MilestoneRequiredNoteRequest instance,
) => <String, dynamic>{'message': instance.message};
