//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/subscription_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'brand_subscription_row.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BrandSubscriptionRow {
  /// Returns a new [BrandSubscriptionRow] instance.
  BrandSubscriptionRow({

     this.id,

     this.brandId,

     this.companyName,

     this.planId,

     this.planName,

     this.status,

     this.price,

     this.currency,

     this.commissionPercent,

     this.periodStart,

     this.periodEnd,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'brandId',
    required: false,
    includeIfNull: false,
  )


  final String? brandId;



  @JsonKey(
    
    name: r'companyName',
    required: false,
    includeIfNull: false,
  )


  final String? companyName;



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





    @override
    bool operator ==(Object other) => identical(this, other) || other is BrandSubscriptionRow &&
      other.id == id &&
      other.brandId == brandId &&
      other.companyName == companyName &&
      other.planId == planId &&
      other.planName == planName &&
      other.status == status &&
      other.price == price &&
      other.currency == currency &&
      other.commissionPercent == commissionPercent &&
      other.periodStart == periodStart &&
      other.periodEnd == periodEnd;

    @override
    int get hashCode =>
        id.hashCode +
        brandId.hashCode +
        companyName.hashCode +
        planId.hashCode +
        planName.hashCode +
        status.hashCode +
        price.hashCode +
        currency.hashCode +
        commissionPercent.hashCode +
        periodStart.hashCode +
        periodEnd.hashCode;

  factory BrandSubscriptionRow.fromJson(Map<String, dynamic> json) => _$BrandSubscriptionRowFromJson(json);

  Map<String, dynamic> toJson() => _$BrandSubscriptionRowToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

