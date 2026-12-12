//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'subscription_plan_create_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SubscriptionPlanCreateRequest {
  /// Returns a new [SubscriptionPlanCreateRequest] instance.
  SubscriptionPlanCreateRequest({

    required  this.code,

    required  this.name,

     this.description,

    required  this.monthlyPrice,

     this.currency,

    required  this.commissionPercent,

     this.sortOrder,
  });

  @JsonKey(
    
    name: r'code',
    required: true,
    includeIfNull: false,
  )


  final String code;



  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final String name;



  @JsonKey(
    
    name: r'description',
    required: false,
    includeIfNull: false,
  )


  final String? description;



          // minimum: 0.001
  @JsonKey(
    
    name: r'monthlyPrice',
    required: true,
    includeIfNull: false,
  )


  final num monthlyPrice;



  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;



          // minimum: 0
          // maximum: 100
  @JsonKey(
    
    name: r'commissionPercent',
    required: true,
    includeIfNull: false,
  )


  final num commissionPercent;



  @JsonKey(
    
    name: r'sortOrder',
    required: false,
    includeIfNull: false,
  )


  final int? sortOrder;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SubscriptionPlanCreateRequest &&
      other.code == code &&
      other.name == name &&
      other.description == description &&
      other.monthlyPrice == monthlyPrice &&
      other.currency == currency &&
      other.commissionPercent == commissionPercent &&
      other.sortOrder == sortOrder;

    @override
    int get hashCode =>
        code.hashCode +
        name.hashCode +
        description.hashCode +
        monthlyPrice.hashCode +
        currency.hashCode +
        commissionPercent.hashCode +
        sortOrder.hashCode;

  factory SubscriptionPlanCreateRequest.fromJson(Map<String, dynamic> json) => _$SubscriptionPlanCreateRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SubscriptionPlanCreateRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

