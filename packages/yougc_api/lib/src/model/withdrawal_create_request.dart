//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'withdrawal_create_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class WithdrawalCreateRequest {
  /// Returns a new [WithdrawalCreateRequest] instance.
  WithdrawalCreateRequest({

    required  this.amount,

     this.currency,
  });

          // minimum: 0.001
  @JsonKey(
    
    name: r'amount',
    required: true,
    includeIfNull: false,
  )


  final num amount;



  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;





    @override
    bool operator ==(Object other) => identical(this, other) || other is WithdrawalCreateRequest &&
      other.amount == amount &&
      other.currency == currency;

    @override
    int get hashCode =>
        amount.hashCode +
        currency.hashCode;

  factory WithdrawalCreateRequest.fromJson(Map<String, dynamic> json) => _$WithdrawalCreateRequestFromJson(json);

  Map<String, dynamic> toJson() => _$WithdrawalCreateRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

