//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'project_task_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ProjectTaskRequest {
  /// Returns a new [ProjectTaskRequest] instance.
  ProjectTaskRequest({

    required  this.title,

     this.description,

     this.milestoneId,

     this.assigneeCreatorId,

     this.dueDate,
  });

  @JsonKey(
    
    name: r'title',
    required: true,
    includeIfNull: false,
  )


  final String title;



  @JsonKey(
    
    name: r'description',
    required: false,
    includeIfNull: false,
  )


  final String? description;



  @JsonKey(
    
    name: r'milestoneId',
    required: false,
    includeIfNull: false,
  )


  final String? milestoneId;



  @JsonKey(
    
    name: r'assigneeCreatorId',
    required: false,
    includeIfNull: false,
  )


  final String? assigneeCreatorId;



  @JsonKey(
    
    name: r'dueDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? dueDate;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ProjectTaskRequest &&
      other.title == title &&
      other.description == description &&
      other.milestoneId == milestoneId &&
      other.assigneeCreatorId == assigneeCreatorId &&
      other.dueDate == dueDate;

    @override
    int get hashCode =>
        title.hashCode +
        description.hashCode +
        milestoneId.hashCode +
        assigneeCreatorId.hashCode +
        dueDate.hashCode;

  factory ProjectTaskRequest.fromJson(Map<String, dynamic> json) => _$ProjectTaskRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ProjectTaskRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

