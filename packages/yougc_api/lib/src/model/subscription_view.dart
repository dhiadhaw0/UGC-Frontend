//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/subscription_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'subscription_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SubscriptionView {
  /// Returns a new [SubscriptionView] instance.
  SubscriptionView({

     this.id,

     this.planId,

     this.planName,

     this.status,

     this.price,

     this.currency,

     this.commissionPercent,

     this.periodStart,

     this.periodEnd,

     this.paidAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'planId',
    required: false,
    includeIfNull: false,
  )


  final String? planId;



  @JsonKey(
    
    name: r'planName',
    required: false,
    includeIfNull: false,
  )


  final String? planName;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: SubscriptionStatus.unknownDefaultOpenApi,
  )


  final SubscriptionStatus? status;



  @JsonKey(
    
    name: r'price',
    required: false,
    includeIfNull: false,
  )


  final num? price;



  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;



  @JsonKey(
    
    name: r'commissionPercent',
    required: false,
    includeIfNull: false,
  )


  final num? commissionPercent;



  @JsonKey(
    
    name: r'periodStart',
    required: false,
    includeIfNull: false,
  )


  final DateTime? periodStart;



  @JsonKey(
    
    name: r'periodEnd',
    required: false,
    includeIfNull: false,
  )


  final DateTime? periodEnd;



  @JsonKey(
    
    name: r'paidAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? paidAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SubscriptionView &&
      other.id == id &&
      other.planId == planId &&
      other.planName == planName &&
      other.status == status &&
      other.price == price &&
      other.currency == currency &&
      other.commissionPercent == commissionPercent &&
      other.periodStart == periodStart &&
      other.periodEnd == periodEnd &&
      other.paidAt == paidAt;

    @override
    int get hashCode =>
        id.hashCode +
        planId.hashCode +
        planName.hashCode +
        status.hashCode +
        price.hashCode +
        currency.hashCode +
        commissionPercent.hashCode +
        periodStart.hashCode +
        periodEnd.hashCode +
        paidAt.hashCode;

  factory SubscriptionView.fromJson(Map<String, dynamic> json) => _$SubscriptionViewFromJson(json);

  Map<String, dynamic> toJson() => _$SubscriptionViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

