//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'subscription_plan_update_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SubscriptionPlanUpdateRequest {
  /// Returns a new [SubscriptionPlanUpdateRequest] instance.
  SubscriptionPlanUpdateRequest({

    required  this.name,

     this.description,

    required  this.monthlyPrice,

    required  this.commissionPercent,

     this.sortOrder,

    required  this.active,
  });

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



  @JsonKey(
    
    name: r'active',
    required: true,
    includeIfNull: false,
  )


  final bool active;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SubscriptionPlanUpdateRequest &&
      other.name == name &&
      other.description == description &&
      other.monthlyPrice == monthlyPrice &&
      other.commissionPercent == commissionPercent &&
      other.sortOrder == sortOrder &&
      other.active == active;

    @override
    int get hashCode =>
        name.hashCode +
        description.hashCode +
        monthlyPrice.hashCode +
        commissionPercent.hashCode +
        sortOrder.hashCode +
        active.hashCode;

  factory SubscriptionPlanUpdateRequest.fromJson(Map<String, dynamic> json) => _$SubscriptionPlanUpdateRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SubscriptionPlanUpdateRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

