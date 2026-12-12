//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/milestone_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'milestone_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MilestoneView {
  /// Returns a new [MilestoneView] instance.
  MilestoneView({

     this.id,

     this.title,

     this.description,

     this.dueDate,

     this.status,

     this.taskCount,

     this.doneTaskCount,

     this.eventCount,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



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
    
    name: r'dueDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? dueDate;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: MilestoneStatus.unknownDefaultOpenApi,
  )


  final MilestoneStatus? status;



  @JsonKey(
    
    name: r'taskCount',
    required: false,
    includeIfNull: false,
  )


  final int? taskCount;



  @JsonKey(
    
    name: r'doneTaskCount',
    required: false,
    includeIfNull: false,
  )


  final int? doneTaskCount;



  @JsonKey(
    
    name: r'eventCount',
    required: false,
    includeIfNull: false,
  )


  final int? eventCount;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MilestoneView &&
      other.id == id &&
      other.title == title &&
      other.description == description &&
      other.dueDate == dueDate &&
      other.status == status &&
      other.taskCount == taskCount &&
      other.doneTaskCount == doneTaskCount &&
      other.eventCount == eventCount &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        title.hashCode +
        description.hashCode +
        dueDate.hashCode +
        status.hashCode +
        taskCount.hashCode +
        doneTaskCount.hashCode +
        eventCount.hashCode +
        createdAt.hashCode;

  factory MilestoneView.fromJson(Map<String, dynamic> json) => _$MilestoneViewFromJson(json);

  Map<String, dynamic> toJson() => _$MilestoneViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

