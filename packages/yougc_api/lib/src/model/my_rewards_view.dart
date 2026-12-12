//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/referral_summary.dart';
import 'package:yougc_api/src/model/reward_grant_view.dart';
import 'package:json_annotation/json_annotation.dart';

part 'my_rewards_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MyRewardsView {
  /// Returns a new [MyRewardsView] instance.
  MyRewardsView({

     this.appliedPercent,

     this.standardPercent,

     this.grants,

     this.referral,
  });

  @JsonKey(
    
    name: r'appliedPercent',
    required: false,
    includeIfNull: false,
  )


  final num? appliedPercent;



  @JsonKey(
    
    name: r'standardPercent',
    required: false,
    includeIfNull: false,
  )


  final num? standardPercent;



  @JsonKey(
    
    name: r'grants',
    required: false,
    includeIfNull: false,
  )


  final List<RewardGrantView>? grants;



  @JsonKey(
    
    name: r'referral',
    required: false,
    includeIfNull: false,
  )


  final ReferralSummary? referral;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MyRewardsView &&
      other.appliedPercent == appliedPercent &&
      other.standardPercent == standardPercent &&
      other.grants == grants &&
      other.referral == referral;

    @override
    int get hashCode =>
        appliedPercent.hashCode +
        standardPercent.hashCode +
        grants.hashCode +
        referral.hashCode;

  factory MyRewardsView.fromJson(Map<String, dynamic> json) => _$MyRewardsViewFromJson(json);

  Map<String, dynamic> toJson() => _$MyRewardsViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

