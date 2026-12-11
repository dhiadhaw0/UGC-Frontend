//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/budget_tier.dart';
import 'package:yougc_api/src/model/creative_role.dart';
import 'package:json_annotation/json_annotation.dart';

part 'rate_range_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RateRangeView {
  /// Returns a new [RateRangeView] instance.
  RateRangeView({

     this.role,

     this.budgetTier,

     this.minRate,

     this.maxRate,

     this.currency,
  });

  @JsonKey(
    
    name: r'role',
    required: false,
    includeIfNull: false,
  unknownEnumValue: CreativeRole.unknownDefaultOpenApi,
  )


  final CreativeRole? role;



  @JsonKey(
    
    name: r'budgetTier',
    required: false,
    includeIfNull: false,
  unknownEnumValue: BudgetTier.unknownDefaultOpenApi,
  )


  final BudgetTier? budgetTier;



  @JsonKey(
    
    name: r'minRate',
    required: false,
    includeIfNull: false,
  )


  final num? minRate;



  @JsonKey(
    
    name: r'maxRate',
    required: false,
    includeIfNull: false,
  )


  final num? maxRate;



  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RateRangeView &&
      other.role == role &&
      other.budgetTier == budgetTier &&
      other.minRate == minRate &&
      other.maxRate == maxRate &&
      other.currency == currency;

    @override
    int get hashCode =>
        role.hashCode +
        budgetTier.hashCode +
        minRate.hashCode +
        maxRate.hashCode +
        currency.hashCode;

  factory RateRangeView.fromJson(Map<String, dynamic> json) => _$RateRangeViewFromJson(json);

  Map<String, dynamic> toJson() => _$RateRangeViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

