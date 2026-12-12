//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/subscription_view.dart';
import 'package:json_annotation/json_annotation.dart';

part 'my_subscription_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MySubscriptionView {
  /// Returns a new [MySubscriptionView] instance.
  MySubscriptionView({

     this.current,

     this.next,

     this.effectiveCommissionPercent,

     this.standardCommissionPercent,
  });

  @JsonKey(
    
    name: r'current',
    required: false,
    includeIfNull: false,
  )


  final SubscriptionView? current;



  @JsonKey(
    
    name: r'next',
    required: false,
    includeIfNull: false,
  )


  final SubscriptionView? next;



  @JsonKey(
    
    name: r'effectiveCommissionPercent',
    required: false,
    includeIfNull: false,
  )


  final num? effectiveCommissionPercent;



  @JsonKey(
    
    name: r'standardCommissionPercent',
    required: false,
    includeIfNull: false,
  )


  final num? standardCommissionPercent;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MySubscriptionView &&
      other.current == current &&
      other.next == next &&
      other.effectiveCommissionPercent == effectiveCommissionPercent &&
      other.standardCommissionPercent == standardCommissionPercent;

    @override
    int get hashCode =>
        current.hashCode +
        next.hashCode +
        effectiveCommissionPercent.hashCode +
        standardCommissionPercent.hashCode;

  factory MySubscriptionView.fromJson(Map<String, dynamic> json) => _$MySubscriptionViewFromJson(json);

  Map<String, dynamic> toJson() => _$MySubscriptionViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

