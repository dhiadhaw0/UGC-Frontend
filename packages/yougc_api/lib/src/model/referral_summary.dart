//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'referral_summary.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ReferralSummary {
  /// Returns a new [ReferralSummary] instance.
  ReferralSummary({

     this.code,

     this.referred,

     this.rewardEnabled,

     this.rewardPercent,

     this.rewardDays,

     this.referredCount,

     this.rewardedCount,
  });

  @JsonKey(
    
    name: r'code',
    required: false,
    includeIfNull: false,
  )


  final String? code;



  @JsonKey(
    
    name: r'referred',
    required: false,
    includeIfNull: false,
  )


  final bool? referred;



  @JsonKey(
    
    name: r'rewardEnabled',
    required: false,
    includeIfNull: false,
  )


  final bool? rewardEnabled;



  @JsonKey(
    
    name: r'rewardPercent',
    required: false,
    includeIfNull: false,
  )


  final num? rewardPercent;



  @JsonKey(
    
    name: r'rewardDays',
    required: false,
    includeIfNull: false,
  )


  final int? rewardDays;



  @JsonKey(
    
    name: r'referredCount',
    required: false,
    includeIfNull: false,
  )


  final int? referredCount;



  @JsonKey(
    
    name: r'rewardedCount',
    required: false,
    includeIfNull: false,
  )


  final int? rewardedCount;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ReferralSummary &&
      other.code == code &&
      other.referred == referred &&
      other.rewardEnabled == rewardEnabled &&
      other.rewardPercent == rewardPercent &&
      other.rewardDays == rewardDays &&
      other.referredCount == referredCount &&
      other.rewardedCount == rewardedCount;

    @override
    int get hashCode =>
        code.hashCode +
        referred.hashCode +
        rewardEnabled.hashCode +
        rewardPercent.hashCode +
        rewardDays.hashCode +
        referredCount.hashCode +
        rewardedCount.hashCode;

  factory ReferralSummary.fromJson(Map<String, dynamic> json) => _$ReferralSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$ReferralSummaryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

