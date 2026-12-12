//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/project_task_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'project_task_status_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ProjectTaskStatusRequest {
  /// Returns a new [ProjectTaskStatusRequest] instance.
  ProjectTaskStatusRequest({

    required  this.status,
  });

  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  unknownEnumValue: ProjectTaskStatus.unknownDefaultOpenApi,
  )


  final ProjectTaskStatus status;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ProjectTaskStatusRequest &&
      other.status == status;

    @override
    int get hashCode =>
        status.hashCode;

  factory ProjectTaskStatusRequest.fromJson(Map<String, dynamic> json) => _$ProjectTaskStatusRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ProjectTaskStatusRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

