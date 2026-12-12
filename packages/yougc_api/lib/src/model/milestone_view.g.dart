// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'milestone_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MilestoneView _$MilestoneViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MilestoneView', json, ($checkedConvert) {
      final val = MilestoneView(
        id: $checkedConvert('id', (v) => v as String?),
        title: $checkedConvert('title', (v) => v as String?),
        description: $checkedConvert('description', (v) => v as String?),
        dueDate: $checkedConvert(
          'dueDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$MilestoneStatusEnumMap,
            v,
            unknownValue: MilestoneStatus.unknownDefaultOpenApi,
          ),
        ),
        taskCount: $checkedConvert('taskCount', (v) => (v as num?)?.toInt()),
        doneTaskCount: $checkedConvert(
          'doneTaskCount',
          (v) => (v as num?)?.toInt(),
        ),
        eventCount: $checkedConvert('eventCount', (v) => (v as num?)?.toInt()),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MilestoneViewToJson(MilestoneView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'title': ?instance.title,
      'description': ?instance.description,
      'dueDate': ?instance.dueDate?.toIso8601String(),
      'status': ?_$MilestoneStatusEnumMap[instance.status],
      'taskCount': ?instance.taskCount,
      'doneTaskCount': ?instance.doneTaskCount,
      'eventCount': ?instance.eventCount,
      'createdAt': ?instance.createdAt?.toIso8601String(),
    };

const _$MilestoneStatusEnumMap = {
  MilestoneStatus.PLANNED: 'PLANNED',
  MilestoneStatus.IN_PROGRESS: 'IN_PROGRESS',
  MilestoneStatus.SUBMITTED: 'SUBMITTED',
  MilestoneStatus.CHANGES_REQUESTED: 'CHANGES_REQUESTED',
  MilestoneStatus.APPROVED: 'APPROVED',
  MilestoneStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
