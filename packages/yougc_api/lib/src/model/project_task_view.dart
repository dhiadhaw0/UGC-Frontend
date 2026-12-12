//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/project_task_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'project_task_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ProjectTaskView {
  /// Returns a new [ProjectTaskView] instance.
  ProjectTaskView({

     this.id,

     this.milestoneId,

     this.title,

     this.description,

     this.assigneeCreatorId,

     this.assigneeName,

     this.dueDate,

     this.status,

     this.canDelete,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'milestoneId',
    required: false,
    includeIfNull: false,
  )


  final String? milestoneId;



  @JsonKey(
    
    name: r'title',
    required: false,
    includeIfNull: false,
  )


  final String? title;



  @JsonKey(
    
    name: r'description',
    required: false,
    includeIfNull: false,
  )


  final String? description;



  @JsonKey(
    
    name: r'assigneeCreatorId',
    required: false,
    includeIfNull: false,
  )


  final String? assigneeCreatorId;



  @JsonKey(
    
    name: r'assigneeName',
    required: false,
    includeIfNull: false,
  )


  final String? assigneeName;



  @JsonKey(
    
    name: r'dueDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? dueDate;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: ProjectTaskStatus.unknownDefaultOpenApi,
  )


  final ProjectTaskStatus? status;



  @JsonKey(
    
    name: r'canDelete',
    required: false,
    includeIfNull: false,
  )


  final bool? canDelete;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ProjectTaskView &&
      other.id == id &&
      other.milestoneId == milestoneId &&
      other.title == title &&
      other.description == description &&
      other.assigneeCreatorId == assigneeCreatorId &&
      other.assigneeName == assigneeName &&
      other.dueDate == dueDate &&
      other.status == status &&
      other.canDelete == canDelete &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        milestoneId.hashCode +
        title.hashCode +
        description.hashCode +
        assigneeCreatorId.hashCode +
        assigneeName.hashCode +
        dueDate.hashCode +
        status.hashCode +
        canDelete.hashCode +
        createdAt.hashCode;

  factory ProjectTaskView.fromJson(Map<String, dynamic> json) => _$ProjectTaskViewFromJson(json);

  Map<String, dynamic> toJson() => _$ProjectTaskViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

