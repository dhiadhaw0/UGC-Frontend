//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/project_task_view.dart';
import 'package:yougc_api/src/model/milestone_view.dart';
import 'package:json_annotation/json_annotation.dart';

part 'project_board_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ProjectBoardView {
  /// Returns a new [ProjectBoardView] instance.
  ProjectBoardView({

     this.bookingId,

     this.open,

     this.milestones,

     this.tasks,
  });

  @JsonKey(
    
    name: r'bookingId',
    required: false,
    includeIfNull: false,
  )


  final String? bookingId;



  @JsonKey(
    
    name: r'open',
    required: false,
    includeIfNull: false,
  )


  final bool? open;



  @JsonKey(
    
    name: r'milestones',
    required: false,
    includeIfNull: false,
  )


  final List<MilestoneView>? milestones;



  @JsonKey(
    
    name: r'tasks',
    required: false,
    includeIfNull: false,
  )


  final List<ProjectTaskView>? tasks;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ProjectBoardView &&
      other.bookingId == bookingId &&
      other.open == open &&
      other.milestones == milestones &&
      other.tasks == tasks;

    @override
    int get hashCode =>
        bookingId.hashCode +
        open.hashCode +
        milestones.hashCode +
        tasks.hashCode;

  factory ProjectBoardView.fromJson(Map<String, dynamic> json) => _$ProjectBoardViewFromJson(json);

  Map<String, dynamic> toJson() => _$ProjectBoardViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

