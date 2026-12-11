//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'agency_invite_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AgencyInviteRequest {
  /// Returns a new [AgencyInviteRequest] instance.
  AgencyInviteRequest({

    required  this.creatorId,
  });

  @JsonKey(
    
    name: r'creatorId',
    required: true,
    includeIfNull: false,
  )


  final String creatorId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AgencyInviteRequest &&
      other.creatorId == creatorId;

    @override
    int get hashCode =>
        creatorId.hashCode;

  factory AgencyInviteRequest.fromJson(Map<String, dynamic> json) => _$AgencyInviteRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AgencyInviteRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

