//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'agency_share_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AgencyShareRequest {
  /// Returns a new [AgencyShareRequest] instance.
  AgencyShareRequest({

    required  this.creatorId,

     this.shareBps,
  });

  @JsonKey(
    
    name: r'creatorId',
    required: true,
    includeIfNull: false,
  )


  final String creatorId;



          // minimum: 0
          // maximum: 10000
  @JsonKey(
    
    name: r'shareBps',
    required: false,
    includeIfNull: false,
  )


  final int? shareBps;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AgencyShareRequest &&
      other.creatorId == creatorId &&
      other.shareBps == shareBps;

    @override
    int get hashCode =>
        creatorId.hashCode +
        shareBps.hashCode;

  factory AgencyShareRequest.fromJson(Map<String, dynamic> json) => _$AgencyShareRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AgencyShareRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

