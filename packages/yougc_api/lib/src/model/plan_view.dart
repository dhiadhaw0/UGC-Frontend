//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'plan_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PlanView {
  /// Returns a new [PlanView] instance.
  PlanView({

     this.expectedCreators,

     this.budgetTotal,

     this.estimatedReach,

     this.avgPricePerVideo,

     this.avgViewsPerVideo,

     this.basedOnCreatorPool,
  });

  @JsonKey(
    
    name: r'expectedCreators',
    required: false,
    includeIfNull: false,
  )


  final int? expectedCreators;



  @JsonKey(
    
    name: r'budgetTotal',
    required: false,
    includeIfNull: false,
  )


  final num? budgetTotal;



  @JsonKey(
    
    name: r'estimatedReach',
    required: false,
    includeIfNull: false,
  )


  final int? estimatedReach;



  @JsonKey(
    
    name: r'avgPricePerVideo',
    required: false,
    includeIfNull: false,
  )


  final num? avgPricePerVideo;



  @JsonKey(
    
    name: r'avgViewsPerVideo',
    required: false,
    includeIfNull: false,
  )


  final int? avgViewsPerVideo;



  @JsonKey(
    
    name: r'basedOnCreatorPool',
    required: false,
    includeIfNull: false,
  )


  final bool? basedOnCreatorPool;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PlanView &&
      other.expectedCreators == expectedCreators &&
      other.budgetTotal == budgetTotal &&
      other.estimatedReach == estimatedReach &&
      other.avgPricePerVideo == avgPricePerVideo &&
      other.avgViewsPerVideo == avgViewsPerVideo &&
      other.basedOnCreatorPool == basedOnCreatorPool;

    @override
    int get hashCode =>
        expectedCreators.hashCode +
        budgetTotal.hashCode +
        estimatedReach.hashCode +
        avgPricePerVideo.hashCode +
        avgViewsPerVideo.hashCode +
        basedOnCreatorPool.hashCode;

  factory PlanView.fromJson(Map<String, dynamic> json) => _$PlanViewFromJson(json);

  Map<String, dynamic> toJson() => _$PlanViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

