// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'milestone_event_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MilestoneEventView _$MilestoneEventViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MilestoneEventView', json, ($checkedConvert) {
      final val = MilestoneEventView(
        id: $checkedConvert('id', (v) => v as String?),
        kind: $checkedConvert(
          'kind',
          (v) => $enumDecodeNullable(
            _$MilestoneEventKindEnumMap,
            v,
            unknownValue: MilestoneEventKind.unknownDefaultOpenApi,
          ),
        ),
        message: $checkedConvert('message', (v) => v as String?),
        authorName: $checkedConvert('authorName', (v) => v as String?),
        authorRole: $checkedConvert('authorRole', (v) => v as String?),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MilestoneEventViewToJson(MilestoneEventView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'kind': ?_$MilestoneEventKindEnumMap[instance.kind],
      'message': ?instance.message,
      'authorName': ?instance.authorName,
      'authorRole': ?instance.authorRole,
      'createdAt': ?instance.createdAt?.toIso8601String(),
    };

const _$MilestoneEventKindEnumMap = {
  MilestoneEventKind.SUBMITTED: 'SUBMITTED',
  MilestoneEventKind.APPROVED: 'APPROVED',
  MilestoneEventKind.CHANGES_REQUESTED: 'CHANGES_REQUESTED',
  MilestoneEventKind.COMMENT: 'COMMENT',
  MilestoneEventKind.unknownDefaultOpenApi: 'unknown_default_open_api',
};
