//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/verification_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'verify_creator_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class VerifyCreatorRequest {
  /// Returns a new [VerifyCreatorRequest] instance.
  VerifyCreatorRequest({

    required  this.decision,

     this.reason,
  });

  @JsonKey(
    
    name: r'decision',
    required: true,
    includeIfNull: false,
  unknownEnumValue: VerificationStatus.unknownDefaultOpenApi,
  )


  final VerificationStatus decision;



  @JsonKey(
    
    name: r'reason',
    required: false,
    includeIfNull: false,
  )


  final String? reason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is VerifyCreatorRequest &&
      other.decision == decision &&
      other.reason == reason;

    @override
    int get hashCode =>
        decision.hashCode +
        reason.hashCode;

  factory VerifyCreatorRequest.fromJson(Map<String, dynamic> json) => _$VerifyCreatorRequestFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyCreatorRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

