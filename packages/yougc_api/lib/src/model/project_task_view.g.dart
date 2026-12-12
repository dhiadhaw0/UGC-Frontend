// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_task_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProjectTaskView _$ProjectTaskViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ProjectTaskView', json, ($checkedConvert) {
      final val = ProjectTaskView(
        id: $checkedConvert('id', (v) => v as String?),
        milestoneId: $checkedConvert('milestoneId', (v) => v as String?),
        title: $checkedConvert('title', (v) => v as String?),
        description: $checkedConvert('description', (v) => v as String?),
        assigneeCreatorId: $checkedConvert(
          'assigneeCreatorId',
          (v) => v as String?,
        ),
        assigneeName: $checkedConvert('assigneeName', (v) => v as String?),
        dueDate: $checkedConvert(
          'dueDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$ProjectTaskStatusEnumMap,
            v,
            unknownValue: ProjectTaskStatus.unknownDefaultOpenApi,
          ),
        ),
        canDelete: $checkedConvert('canDelete', (v) => v as bool?),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ProjectTaskViewToJson(ProjectTaskView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'milestoneId': ?instance.milestoneId,
      'title': ?instance.title,
      'description': ?instance.description,
      'assigneeCreatorId': ?instance.assigneeCreatorId,
      'assigneeName': ?instance.assigneeName,
      'dueDate': ?instance.dueDate?.toIso8601String(),
      'status': ?_$ProjectTaskStatusEnumMap[instance.status],
      'canDelete': ?instance.canDelete,
      'createdAt': ?instance.createdAt?.toIso8601String(),
    };

const _$ProjectTaskStatusEnumMap = {
  ProjectTaskStatus.TODO: 'TODO',
  ProjectTaskStatus.DOING: 'DOING',
  ProjectTaskStatus.DONE: 'DONE',
  ProjectTaskStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
