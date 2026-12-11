//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'plan_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PlanRequest {
  /// Returns a new [PlanRequest] instance.
  PlanRequest({

     this.targetReach,

     this.budgetTotal,

     this.expectedCreators,
  });

  @JsonKey(
    
    name: r'targetReach',
    required: false,
    includeIfNull: false,
  )


  final int? targetReach;



  @JsonKey(
    
    name: r'budgetTotal',
    required: false,
    includeIfNull: false,
  )


  final num? budgetTotal;



          // minimum: 1
  @JsonKey(
    
    name: r'expectedCreators',
    required: false,
    includeIfNull: false,
  )


  final int? expectedCreators;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PlanRequest &&
      other.targetReach == targetReach &&
      other.budgetTotal == budgetTotal &&
      other.expectedCreators == expectedCreators;

    @override
    int get hashCode =>
        targetReach.hashCode +
        budgetTotal.hashCode +
        expectedCreators.hashCode;

  factory PlanRequest.fromJson(Map<String, dynamic> json) => _$PlanRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PlanRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

