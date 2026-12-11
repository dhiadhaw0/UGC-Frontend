//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'refund_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RefundRequest {
  /// Returns a new [RefundRequest] instance.
  RefundRequest({

     this.amount,

     this.reason,
  });

          // minimum: 0.01
  @JsonKey(
    
    name: r'amount',
    required: false,
    includeIfNull: false,
  )


  final num? amount;



  @JsonKey(
    
    name: r'reason',
    required: false,
    includeIfNull: false,
  )


  final String? reason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RefundRequest &&
      other.amount == amount &&
      other.reason == reason;

    @override
    int get hashCode =>
        amount.hashCode +
        reason.hashCode;

  factory RefundRequest.fromJson(Map<String, dynamic> json) => _$RefundRequestFromJson(json);

  Map<String, dynamic> toJson() => _$RefundRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

