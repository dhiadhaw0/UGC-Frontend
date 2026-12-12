//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'meeting_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MeetingRequest {
  /// Returns a new [MeetingRequest] instance.
  MeetingRequest({

    required  this.title,

     this.description,

    required  this.startsAt,

    required  this.durationMinutes,

     this.creatorIds,

     this.meetingUrl,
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
    
    name: r'startsAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime startsAt;



          // minimum: 15
          // maximum: 480
  @JsonKey(
    
    name: r'durationMinutes',
    required: true,
    includeIfNull: false,
  )


  final int durationMinutes;



  @JsonKey(
    
    name: r'creatorIds',
    required: false,
    includeIfNull: false,
  )


  final List<String>? creatorIds;



  @JsonKey(
    
    name: r'meetingUrl',
    required: false,
    includeIfNull: false,
  )


  final String? meetingUrl;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MeetingRequest &&
      other.title == title &&
      other.description == description &&
      other.startsAt == startsAt &&
      other.durationMinutes == durationMinutes &&
      other.creatorIds == creatorIds &&
      other.meetingUrl == meetingUrl;

    @override
    int get hashCode =>
        title.hashCode +
        description.hashCode +
        startsAt.hashCode +
        durationMinutes.hashCode +
        creatorIds.hashCode +
        meetingUrl.hashCode;

  factory MeetingRequest.fromJson(Map<String, dynamic> json) => _$MeetingRequestFromJson(json);

  Map<String, dynamic> toJson() => _$MeetingRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

