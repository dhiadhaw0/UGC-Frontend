// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_task_status_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProjectTaskStatusRequest _$ProjectTaskStatusRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ProjectTaskStatusRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['status']);
  final val = ProjectTaskStatusRequest(
    status: $checkedConvert(
      'status',
      (v) => $enumDecode(
        _$ProjectTaskStatusEnumMap,
        v,
        unknownValue: ProjectTaskStatus.unknownDefaultOpenApi,
      ),
    ),
  );
  return val;
});

Map<String, dynamic> _$ProjectTaskStatusRequestToJson(
  ProjectTaskStatusRequest instance,
) => <String, dynamic>{'status': _$ProjectTaskStatusEnumMap[instance.status]!};

const _$ProjectTaskStatusEnumMap = {
  ProjectTaskStatus.TODO: 'TODO',
  ProjectTaskStatus.DOING: 'DOING',
  ProjectTaskStatus.DONE: 'DONE',
  ProjectTaskStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
