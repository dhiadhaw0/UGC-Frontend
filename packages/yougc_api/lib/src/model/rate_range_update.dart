//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/budget_tier.dart';
import 'package:yougc_api/src/model/creative_role.dart';
import 'package:json_annotation/json_annotation.dart';

part 'rate_range_update.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RateRangeUpdate {
  /// Returns a new [RateRangeUpdate] instance.
  RateRangeUpdate({

    required  this.role,

    required  this.budgetTier,

    required  this.minRate,

    required  this.maxRate,
  });

  @JsonKey(
    
    name: r'role',
    required: true,
    includeIfNull: false,
  unknownEnumValue: CreativeRole.unknownDefaultOpenApi,
  )


  final CreativeRole role;



  @JsonKey(
    
    name: r'budgetTier',
    required: true,
    includeIfNull: false,
  unknownEnumValue: BudgetTier.unknownDefaultOpenApi,
  )


  final BudgetTier budgetTier;



  @JsonKey(
    
    name: r'minRate',
    required: true,
    includeIfNull: false,
  )


  final num minRate;



  @JsonKey(
    
    name: r'maxRate',
    required: true,
    includeIfNull: false,
  )


  final num maxRate;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RateRangeUpdate &&
      other.role == role &&
      other.budgetTier == budgetTier &&
      other.minRate == minRate &&
      other.maxRate == maxRate;

    @override
    int get hashCode =>
        role.hashCode +
        budgetTier.hashCode +
        minRate.hashCode +
        maxRate.hashCode;

  factory RateRangeUpdate.fromJson(Map<String, dynamic> json) => _$RateRangeUpdateFromJson(json);

  Map<String, dynamic> toJson() => _$RateRangeUpdateToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

