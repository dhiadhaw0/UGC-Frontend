//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'referral_apply_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ReferralApplyRequest {
  /// Returns a new [ReferralApplyRequest] instance.
  ReferralApplyRequest({

    required  this.code,
  });

  @JsonKey(
    
    name: r'code',
    required: true,
    includeIfNull: false,
  )


  final String code;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ReferralApplyRequest &&
      other.code == code;

    @override
    int get hashCode =>
        code.hashCode;

  factory ReferralApplyRequest.fromJson(Map<String, dynamic> json) => _$ReferralApplyRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ReferralApplyRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

