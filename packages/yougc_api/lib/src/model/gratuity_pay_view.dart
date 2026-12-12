//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/payment_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'gratuity_pay_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class GratuityPayView {
  /// Returns a new [GratuityPayView] instance.
  GratuityPayView({

     this.gratuityId,

     this.paymentId,

     this.paymentIntentId,

     this.clientSecret,

     this.amount,

     this.currency,

     this.status,
  });

  @JsonKey(
    
    name: r'gratuityId',
    required: false,
    includeIfNull: false,
  )


  final String? gratuityId;



  @JsonKey(
    
    name: r'paymentId',
    required: false,
    includeIfNull: false,
  )


  final String? paymentId;



  @JsonKey(
    
    name: r'paymentIntentId',
    required: false,
    includeIfNull: false,
  )


  final String? paymentIntentId;



  @JsonKey(
    
    name: r'clientSecret',
    required: false,
    includeIfNull: false,
  )


  final String? clientSecret;



  @JsonKey(
    
    name: r'amount',
    required: false,
    includeIfNull: false,
  )


  final num? amount;



  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: PaymentStatus.unknownDefaultOpenApi,
  )


  final PaymentStatus? status;





    @override
    bool operator ==(Object other) => identical(this, other) || other is GratuityPayView &&
      other.gratuityId == gratuityId &&
      other.paymentId == paymentId &&
      other.paymentIntentId == paymentIntentId &&
      other.clientSecret == clientSecret &&
      other.amount == amount &&
      other.currency == currency &&
      other.status == status;

    @override
    int get hashCode =>
        gratuityId.hashCode +
        paymentId.hashCode +
        paymentIntentId.hashCode +
        clientSecret.hashCode +
        amount.hashCode +
        currency.hashCode +
        status.hashCode;

  factory GratuityPayView.fromJson(Map<String, dynamic> json) => _$GratuityPayViewFromJson(json);

  Map<String, dynamic> toJson() => _$GratuityPayViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

