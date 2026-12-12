//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'withholding_exemption_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class WithholdingExemptionRequest {
  /// Returns a new [WithholdingExemptionRequest] instance.
  WithholdingExemptionRequest({

    required  this.exempt,
  });

  @JsonKey(
    
    name: r'exempt',
    required: true,
    includeIfNull: false,
  )


  final bool exempt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is WithholdingExemptionRequest &&
      other.exempt == exempt;

    @override
    int get hashCode =>
        exempt.hashCode;

  factory WithholdingExemptionRequest.fromJson(Map<String, dynamic> json) => _$WithholdingExemptionRequestFromJson(json);

  Map<String, dynamic> toJson() => _$WithholdingExemptionRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

