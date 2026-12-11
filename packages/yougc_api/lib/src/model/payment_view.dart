//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/refund_view.dart';
import 'package:yougc_api/src/model/split_view.dart';
import 'package:yougc_api/src/model/payment_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'payment_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PaymentView {
  /// Returns a new [PaymentView] instance.
  PaymentView({

     this.id,

     this.bookingId,

     this.amount,

     this.platformFee,

     this.currency,

     this.status,

     this.paidAt,

     this.escrowBalance,

     this.splits,

     this.refunds,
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



  @JsonKey(
    
    name: r'splits',
    required: false,
    includeIfNull: false,
  )


  final List<SplitView>? splits;



  @JsonKey(
    
    name: r'refunds',
    required: false,
    includeIfNull: false,
  )


  final List<RefundView>? refunds;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PaymentView &&
      other.id == id &&
      other.bookingId == bookingId &&
      other.amount == amount &&
      other.platformFee == platformFee &&
      other.currency == currency &&
      other.status == status &&
      other.paidAt == paidAt &&
      other.escrowBalance == escrowBalance &&
      other.splits == splits &&
      other.refunds == refunds;

    @override
    int get hashCode =>
        id.hashCode +
        bookingId.hashCode +
        amount.hashCode +
        platformFee.hashCode +
        currency.hashCode +
        status.hashCode +
        paidAt.hashCode +
        escrowBalance.hashCode +
        splits.hashCode +
        refunds.hashCode;

  factory PaymentView.fromJson(Map<String, dynamic> json) => _$PaymentViewFromJson(json);

  Map<String, dynamic> toJson() => _$PaymentViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

