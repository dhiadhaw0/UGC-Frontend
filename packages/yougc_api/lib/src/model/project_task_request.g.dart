// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_task_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProjectTaskRequest _$ProjectTaskRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ProjectTaskRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['title']);
      final val = ProjectTaskRequest(
        title: $checkedConvert('title', (v) => v as String),
        description: $checkedConvert('description', (v) => v as String?),
        milestoneId: $checkedConvert('milestoneId', (v) => v as String?),
        assigneeCreatorId: $checkedConvert(
          'assigneeCreatorId',
          (v) => v as String?,
        ),
        dueDate: $checkedConvert(
          'dueDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ProjectTaskRequestToJson(ProjectTaskRequest instance) =>
    <String, dynamic>{
      'title': instance.title,
      'description': ?instance.description,
      'milestoneId': ?instance.milestoneId,
      'assigneeCreatorId': ?instance.assigneeCreatorId,
      'dueDate': ?instance.dueDate?.toIso8601String(),
    };
