//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'subscription_plan_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SubscriptionPlanView {
  /// Returns a new [SubscriptionPlanView] instance.
  SubscriptionPlanView({

     this.id,

     this.code,

     this.name,

     this.description,

     this.monthlyPrice,

     this.currency,

     this.commissionPercent,

     this.active,

     this.sortOrder,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'code',
    required: false,
    includeIfNull: false,
  )


  final String? code;



  @JsonKey(
    
    name: r'name',
    required: false,
    includeIfNull: false,
  )


  final String? name;



  @JsonKey(
    
    name: r'description',
    required: false,
    includeIfNull: false,
  )


  final String? description;



  @JsonKey(
    
    name: r'monthlyPrice',
    required: false,
    includeIfNull: false,
  )


  final num? monthlyPrice;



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
    
    name: r'active',
    required: false,
    includeIfNull: false,
  )


  final bool? active;



  @JsonKey(
    
    name: r'sortOrder',
    required: false,
    includeIfNull: false,
  )


  final int? sortOrder;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SubscriptionPlanView &&
      other.id == id &&
      other.code == code &&
      other.name == name &&
      other.description == description &&
      other.monthlyPrice == monthlyPrice &&
      other.currency == currency &&
      other.commissionPercent == commissionPercent &&
      other.active == active &&
      other.sortOrder == sortOrder;

    @override
    int get hashCode =>
        id.hashCode +
        code.hashCode +
        name.hashCode +
        description.hashCode +
        monthlyPrice.hashCode +
        currency.hashCode +
        commissionPercent.hashCode +
        active.hashCode +
        sortOrder.hashCode;

  factory SubscriptionPlanView.fromJson(Map<String, dynamic> json) => _$SubscriptionPlanViewFromJson(json);

  Map<String, dynamic> toJson() => _$SubscriptionPlanViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

