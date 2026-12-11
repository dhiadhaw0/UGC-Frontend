//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/refund_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'refund_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RefundView {
  /// Returns a new [RefundView] instance.
  RefundView({

     this.id,

     this.amount,

     this.currency,

     this.reason,

     this.status,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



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
    
    name: r'reason',
    required: false,
    includeIfNull: false,
  )


  final String? reason;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: RefundStatus.unknownDefaultOpenApi,
  )


  final RefundStatus? status;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RefundView &&
      other.id == id &&
      other.amount == amount &&
      other.currency == currency &&
      other.reason == reason &&
      other.status == status &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        amount.hashCode +
        currency.hashCode +
        reason.hashCode +
        status.hashCode +
        createdAt.hashCode;

  factory RefundView.fromJson(Map<String, dynamic> json) => _$RefundViewFromJson(json);

  Map<String, dynamic> toJson() => _$RefundViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

