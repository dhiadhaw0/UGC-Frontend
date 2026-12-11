//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/team_view.dart';
import 'package:json_annotation/json_annotation.dart';

part 'basket_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BasketView {
  /// Returns a new [BasketView] instance.
  BasketView({

     this.team,

     this.briefBudget,

     this.remaining,

     this.withinBudget,
  });

  @JsonKey(
    
    name: r'team',
    required: false,
    includeIfNull: false,
  )


  final TeamView? team;



  @JsonKey(
    
    name: r'briefBudget',
    required: false,
    includeIfNull: false,
  )


  final num? briefBudget;



  @JsonKey(
    
    name: r'remaining',
    required: false,
    includeIfNull: false,
  )


  final num? remaining;



  @JsonKey(
    
    name: r'withinBudget',
    required: false,
    includeIfNull: false,
  )


  final bool? withinBudget;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BasketView &&
      other.team == team &&
      other.briefBudget == briefBudget &&
      other.remaining == remaining &&
      other.withinBudget == withinBudget;

    @override
    int get hashCode =>
        team.hashCode +
        briefBudget.hashCode +
        remaining.hashCode +
        withinBudget.hashCode;

  factory BasketView.fromJson(Map<String, dynamic> json) => _$BasketViewFromJson(json);

  Map<String, dynamic> toJson() => _$BasketViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

