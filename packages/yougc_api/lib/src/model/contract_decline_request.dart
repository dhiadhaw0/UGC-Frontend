//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'contract_decline_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ContractDeclineRequest {
  /// Returns a new [ContractDeclineRequest] instance.
  ContractDeclineRequest({

    required  this.reason,
  });

  @JsonKey(
    
    name: r'reason',
    required: true,
    includeIfNull: false,
  )


  final String reason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ContractDeclineRequest &&
      other.reason == reason;

    @override
    int get hashCode =>
        reason.hashCode;

  factory ContractDeclineRequest.fromJson(Map<String, dynamic> json) => _$ContractDeclineRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ContractDeclineRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

