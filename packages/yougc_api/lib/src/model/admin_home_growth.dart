//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/admin_home_signup_day.dart';
import 'package:yougc_api/src/model/admin_home_top_brand.dart';
import 'package:yougc_api/src/model/admin_home_top_creator.dart';
import 'package:yougc_api/src/model/admin_home_volume_series.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_home_growth.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminHomeGrowth {
  /// Returns a new [AdminHomeGrowth] instance.
  AdminHomeGrowth({

     this.signups,

     this.paymentVolume,

     this.topBrands,

     this.topCreators,
  });

  @JsonKey(
    
    name: r'signups',
    required: false,
    includeIfNull: false,
  )


  final List<AdminHomeSignupDay>? signups;



  @JsonKey(
    
    name: r'paymentVolume',
    required: false,
    includeIfNull: false,
  )


  final List<AdminHomeVolumeSeries>? paymentVolume;



  @JsonKey(
    
    name: r'topBrands',
    required: false,
    includeIfNull: false,
  )


  final List<AdminHomeTopBrand>? topBrands;



  @JsonKey(
    
    name: r'topCreators',
    required: false,
    includeIfNull: false,
  )


  final List<AdminHomeTopCreator>? topCreators;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminHomeGrowth &&
      other.signups == signups &&
      other.paymentVolume == paymentVolume &&
      other.topBrands == topBrands &&
      other.topCreators == topCreators;

    @override
    int get hashCode =>
        signups.hashCode +
        paymentVolume.hashCode +
        topBrands.hashCode +
        topCreators.hashCode;

  factory AdminHomeGrowth.fromJson(Map<String, dynamic> json) => _$AdminHomeGrowthFromJson(json);

  Map<String, dynamic> toJson() => _$AdminHomeGrowthToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

