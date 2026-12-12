//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/milestone_event_kind.dart';
import 'package:json_annotation/json_annotation.dart';

part 'milestone_event_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MilestoneEventView {
  /// Returns a new [MilestoneEventView] instance.
  MilestoneEventView({

     this.id,

     this.kind,

     this.message,

     this.authorName,

     this.authorRole,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'kind',
    required: false,
    includeIfNull: false,
  unknownEnumValue: MilestoneEventKind.unknownDefaultOpenApi,
  )


  final MilestoneEventKind? kind;



  @JsonKey(
    
    name: r'message',
    required: false,
    includeIfNull: false,
  )


  final String? message;



  @JsonKey(
    
    name: r'authorName',
    required: false,
    includeIfNull: false,
  )


  final String? authorName;



  @JsonKey(
    
    name: r'authorRole',
    required: false,
    includeIfNull: false,
  )


  final String? authorRole;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MilestoneEventView &&
      other.id == id &&
      other.kind == kind &&
      other.message == message &&
      other.authorName == authorName &&
      other.authorRole == authorRole &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        kind.hashCode +
        message.hashCode +
        authorName.hashCode +
        authorRole.hashCode +
        createdAt.hashCode;

  factory MilestoneEventView.fromJson(Map<String, dynamic> json) => _$MilestoneEventViewFromJson(json);

  Map<String, dynamic> toJson() => _$MilestoneEventViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

