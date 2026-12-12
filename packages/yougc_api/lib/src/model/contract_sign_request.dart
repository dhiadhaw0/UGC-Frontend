//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'contract_sign_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ContractSignRequest {
  /// Returns a new [ContractSignRequest] instance.
  ContractSignRequest({

    required  this.signedName,

    required  this.accepted,
  });

  @JsonKey(
    
    name: r'signedName',
    required: true,
    includeIfNull: false,
  )


  final String signedName;



  @JsonKey(
    
    name: r'accepted',
    required: true,
    includeIfNull: false,
  )


  final bool accepted;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ContractSignRequest &&
      other.signedName == signedName &&
      other.accepted == accepted;

    @override
    int get hashCode =>
        signedName.hashCode +
        accepted.hashCode;

  factory ContractSignRequest.fromJson(Map<String, dynamic> json) => _$ContractSignRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ContractSignRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

