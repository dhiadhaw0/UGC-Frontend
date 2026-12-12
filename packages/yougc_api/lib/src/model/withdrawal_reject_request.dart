//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'withdrawal_reject_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class WithdrawalRejectRequest {
  /// Returns a new [WithdrawalRejectRequest] instance.
  WithdrawalRejectRequest({

    required  this.reason,
  });

  @JsonKey(
    
    name: r'reason',
    required: true,
    includeIfNull: false,
  )


  final String reason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is WithdrawalRejectRequest &&
      other.reason == reason;

    @override
    int get hashCode =>
        reason.hashCode;

  factory WithdrawalRejectRequest.fromJson(Map<String, dynamic> json) => _$WithdrawalRejectRequestFromJson(json);

  Map<String, dynamic> toJson() => _$WithdrawalRejectRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

