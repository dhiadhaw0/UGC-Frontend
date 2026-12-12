//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'milestone_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MilestoneRequest {
  /// Returns a new [MilestoneRequest] instance.
  MilestoneRequest({

    required  this.title,

     this.description,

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
    
    name: r'dueDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? dueDate;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MilestoneRequest &&
      other.title == title &&
      other.description == description &&
      other.dueDate == dueDate;

    @override
    int get hashCode =>
        title.hashCode +
        description.hashCode +
        dueDate.hashCode;

  factory MilestoneRequest.fromJson(Map<String, dynamic> json) => _$MilestoneRequestFromJson(json);

  Map<String, dynamic> toJson() => _$MilestoneRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

