//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'create_booking_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CreateBookingRequest {
  /// Returns a new [CreateBookingRequest] instance.
  CreateBookingRequest({

    required  this.briefId,

     this.teamId,

     this.campaignProposalId,
  });

  @JsonKey(
    
    name: r'briefId',
    required: true,
    includeIfNull: false,
  )


  final String briefId;



  @JsonKey(
    
    name: r'teamId',
    required: false,
    includeIfNull: false,
  )


  final String? teamId;



  @JsonKey(
    
    name: r'campaignProposalId',
    required: false,
    includeIfNull: false,
  )


  final String? campaignProposalId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CreateBookingRequest &&
      other.briefId == briefId &&
      other.teamId == teamId &&
      other.campaignProposalId == campaignProposalId;

    @override
    int get hashCode =>
        briefId.hashCode +
        teamId.hashCode +
        campaignProposalId.hashCode;

  factory CreateBookingRequest.fromJson(Map<String, dynamic> json) => _$CreateBookingRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateBookingRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

