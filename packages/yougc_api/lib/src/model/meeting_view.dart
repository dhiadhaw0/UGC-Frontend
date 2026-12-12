//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/meeting_attendee_view.dart';
import 'package:yougc_api/src/model/meeting_response.dart';
import 'package:yougc_api/src/model/meeting_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'meeting_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MeetingView {
  /// Returns a new [MeetingView] instance.
  MeetingView({

     this.id,

     this.bookingId,

     this.title,

     this.description,

     this.startsAt,

     this.endsAt,

     this.durationMinutes,

     this.meetingUrl,

     this.status,

     this.organizerName,

     this.organizerRole,

     this.attendees,

     this.myResponse,

     this.canManage,

     this.conflicts,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'bookingId',
    required: false,
    includeIfNull: false,
  )


  final String? bookingId;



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
    
    name: r'startsAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? startsAt;



  @JsonKey(
    
    name: r'endsAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? endsAt;



  @JsonKey(
    
    name: r'durationMinutes',
    required: false,
    includeIfNull: false,
  )


  final int? durationMinutes;



  @JsonKey(
    
    name: r'meetingUrl',
    required: false,
    includeIfNull: false,
  )


  final String? meetingUrl;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: MeetingStatus.unknownDefaultOpenApi,
  )


  final MeetingStatus? status;



  @JsonKey(
    
    name: r'organizerName',
    required: false,
    includeIfNull: false,
  )


  final String? organizerName;



  @JsonKey(
    
    name: r'organizerRole',
    required: false,
    includeIfNull: false,
  )


  final String? organizerRole;



  @JsonKey(
    
    name: r'attendees',
    required: false,
    includeIfNull: false,
  )


  final List<MeetingAttendeeView>? attendees;



  @JsonKey(
    
    name: r'myResponse',
    required: false,
    includeIfNull: false,
  unknownEnumValue: MeetingResponse.unknownDefaultOpenApi,
  )


  final MeetingResponse? myResponse;



  @JsonKey(
    
    name: r'canManage',
    required: false,
    includeIfNull: false,
  )


  final bool? canManage;



  @JsonKey(
    
    name: r'conflicts',
    required: false,
    includeIfNull: false,
  )


  final List<String>? conflicts;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MeetingView &&
      other.id == id &&
      other.bookingId == bookingId &&
      other.title == title &&
      other.description == description &&
      other.startsAt == startsAt &&
      other.endsAt == endsAt &&
      other.durationMinutes == durationMinutes &&
      other.meetingUrl == meetingUrl &&
      other.status == status &&
      other.organizerName == organizerName &&
      other.organizerRole == organizerRole &&
      other.attendees == attendees &&
      other.myResponse == myResponse &&
      other.canManage == canManage &&
      other.conflicts == conflicts &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        bookingId.hashCode +
        title.hashCode +
        description.hashCode +
        startsAt.hashCode +
        endsAt.hashCode +
        durationMinutes.hashCode +
        meetingUrl.hashCode +
        status.hashCode +
        organizerName.hashCode +
        organizerRole.hashCode +
        attendees.hashCode +
        myResponse.hashCode +
        canManage.hashCode +
        conflicts.hashCode +
        createdAt.hashCode;

  factory MeetingView.fromJson(Map<String, dynamic> json) => _$MeetingViewFromJson(json);

  Map<String, dynamic> toJson() => _$MeetingViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

