//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'meeting_response_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MeetingResponseRequest {
  /// Returns a new [MeetingResponseRequest] instance.
  MeetingResponseRequest({

    required  this.accept,
  });

  @JsonKey(
    
    name: r'accept',
    required: true,
    includeIfNull: false,
  )


  final bool accept;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MeetingResponseRequest &&
      other.accept == accept;

    @override
    int get hashCode =>
        accept.hashCode;

  factory MeetingResponseRequest.fromJson(Map<String, dynamic> json) => _$MeetingResponseRequestFromJson(json);

  Map<String, dynamic> toJson() => _$MeetingResponseRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

