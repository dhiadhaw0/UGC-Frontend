//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/payment_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_payment_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminPaymentView {
  /// Returns a new [AdminPaymentView] instance.
  AdminPaymentView({

     this.id,

     this.bookingId,

     this.brandId,

     this.amount,

     this.platformFee,

     this.currency,

     this.status,

     this.paidAt,

     this.escrowBalance,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'bookingId',
    required: false,
    includeIfNull: false,
  )


  final String? bookingId;



  @JsonKey(
    
    name: r'brandId',
    required: false,
    includeIfNull: false,
  )


  final String? brandId;



  @JsonKey(
    
    name: r'amount',
    required: false,
    includeIfNull: false,
  )


  final num? amount;



  @JsonKey(
    
    name: r'platformFee',
    required: false,
    includeIfNull: false,
  )


  final num? platformFee;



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



  @JsonKey(
    
    name: r'paidAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? paidAt;



  @JsonKey(
    
    name: r'escrowBalance',
    required: false,
    includeIfNull: false,
  )


  final num? escrowBalance;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminPaymentView &&
      other.id == id &&
      other.bookingId == bookingId &&
      other.brandId == brandId &&
      other.amount == amount &&
      other.platformFee == platformFee &&
      other.currency == currency &&
      other.status == status &&
      other.paidAt == paidAt &&
      other.escrowBalance == escrowBalance;

    @override
    int get hashCode =>
        id.hashCode +
        bookingId.hashCode +
        brandId.hashCode +
        amount.hashCode +
        platformFee.hashCode +
        currency.hashCode +
        status.hashCode +
        paidAt.hashCode +
        escrowBalance.hashCode;

  factory AdminPaymentView.fromJson(Map<String, dynamic> json) => _$AdminPaymentViewFromJson(json);

  Map<String, dynamic> toJson() => _$AdminPaymentViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

