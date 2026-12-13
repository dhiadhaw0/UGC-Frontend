//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/verification_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'batch_verify_creators_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BatchVerifyCreatorsRequest {
  /// Returns a new [BatchVerifyCreatorsRequest] instance.
  BatchVerifyCreatorsRequest({

    required  this.creatorIds,

    required  this.decision,

     this.reason,
  });

  @JsonKey(
    
    name: r'creatorIds',
    required: true,
    includeIfNull: false,
  )


  final List<String> creatorIds;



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
    bool operator ==(Object other) => identical(this, other) || other is BatchVerifyCreatorsRequest &&
      other.creatorIds == creatorIds &&
      other.decision == decision &&
      other.reason == reason;

    @override
    int get hashCode =>
        creatorIds.hashCode +
        decision.hashCode +
        reason.hashCode;

  factory BatchVerifyCreatorsRequest.fromJson(Map<String, dynamic> json) => _$BatchVerifyCreatorsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$BatchVerifyCreatorsRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

