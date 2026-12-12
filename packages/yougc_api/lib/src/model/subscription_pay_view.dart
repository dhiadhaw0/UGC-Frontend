//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/payment_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'subscription_pay_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SubscriptionPayView {
  /// Returns a new [SubscriptionPayView] instance.
  SubscriptionPayView({

     this.subscriptionId,

     this.paymentId,

     this.paymentIntentId,

     this.clientSecret,

     this.amount,

     this.currency,

     this.status,
  });

  @JsonKey(
    
    name: r'subscriptionId',
    required: false,
    includeIfNull: false,
  )


  final String? subscriptionId;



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
    bool operator ==(Object other) => identical(this, other) || other is SubscriptionPayView &&
      other.subscriptionId == subscriptionId &&
      other.paymentId == paymentId &&
      other.paymentIntentId == paymentIntentId &&
      other.clientSecret == clientSecret &&
      other.amount == amount &&
      other.currency == currency &&
      other.status == status;

    @override
    int get hashCode =>
        subscriptionId.hashCode +
        paymentId.hashCode +
        paymentIntentId.hashCode +
        clientSecret.hashCode +
        amount.hashCode +
        currency.hashCode +
        status.hashCode;

  factory SubscriptionPayView.fromJson(Map<String, dynamic> json) => _$SubscriptionPayViewFromJson(json);

  Map<String, dynamic> toJson() => _$SubscriptionPayViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

