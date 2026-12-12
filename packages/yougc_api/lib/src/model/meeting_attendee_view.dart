//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/meeting_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'meeting_attendee_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MeetingAttendeeView {
  /// Returns a new [MeetingAttendeeView] instance.
  MeetingAttendeeView({

     this.name,

     this.role,

     this.response,

     this.you,
  });

  @JsonKey(
    
    name: r'name',
    required: false,
    includeIfNull: false,
  )


  final String? name;



  @JsonKey(
    
    name: r'role',
    required: false,
    includeIfNull: false,
  )


  final String? role;



  @JsonKey(
    
    name: r'response',
    required: false,
    includeIfNull: false,
  unknownEnumValue: MeetingResponse.unknownDefaultOpenApi,
  )


  final MeetingResponse? response;



  @JsonKey(
    
    name: r'you',
    required: false,
    includeIfNull: false,
  )


  final bool? you;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MeetingAttendeeView &&
      other.name == name &&
      other.role == role &&
      other.response == response &&
      other.you == you;

    @override
    int get hashCode =>
        name.hashCode +
        role.hashCode +
        response.hashCode +
        you.hashCode;

  factory MeetingAttendeeView.fromJson(Map<String, dynamic> json) => _$MeetingAttendeeViewFromJson(json);

  Map<String, dynamic> toJson() => _$MeetingAttendeeViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

