//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/creator_insight_row.dart';
import 'package:json_annotation/json_annotation.dart';

part 'campaign_insights_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CampaignInsightsView {
  /// Returns a new [CampaignInsightsView] instance.
  CampaignInsightsView({

     this.campaignId,

     this.campaignName,

     this.creatorsTotal,

     this.creatorsReporting,

     this.views,

     this.likes,

     this.comments,

     this.shares,

     this.saves,

     this.engagementRate,

     this.reportedSpend,

     this.cpm,

     this.benchmarkCpm,

     this.estimatedMediaValue,

     this.roi,

     this.targetReach,

     this.reachAchievedPercent,

     this.ranking,
  });

  @JsonKey(
    
    name: r'campaignId',
    required: false,
    includeIfNull: false,
  )


  final String? campaignId;



  @JsonKey(
    
    name: r'campaignName',
    required: false,
    includeIfNull: false,
  )


  final String? campaignName;



  @JsonKey(
    
    name: r'creatorsTotal',
    required: false,
    includeIfNull: false,
  )


  final int? creatorsTotal;



  @JsonKey(
    
    name: r'creatorsReporting',
    required: false,
    includeIfNull: false,
  )


  final int? creatorsReporting;



  @JsonKey(
    
    name: r'views',
    required: false,
    includeIfNull: false,
  )


  final int? views;



  @JsonKey(
    
    name: r'likes',
    required: false,
    includeIfNull: false,
  )


  final int? likes;



  @JsonKey(
    
    name: r'comments',
    required: false,
    includeIfNull: false,
  )


  final int? comments;



  @JsonKey(
    
    name: r'shares',
    required: false,
    includeIfNull: false,
  )


  final int? shares;



  @JsonKey(
    
    name: r'saves',
    required: false,
    includeIfNull: false,
  )


  final int? saves;



  @JsonKey(
    
    name: r'engagementRate',
    required: false,
    includeIfNull: false,
  )


  final num? engagementRate;



  @JsonKey(
    
    name: r'reportedSpend',
    required: false,
    includeIfNull: false,
  )


  final num? reportedSpend;



  @JsonKey(
    
    name: r'cpm',
    required: false,
    includeIfNull: false,
  )


  final num? cpm;



  @JsonKey(
    
    name: r'benchmarkCpm',
    required: false,
    includeIfNull: false,
  )


  final num? benchmarkCpm;



  @JsonKey(
    
    name: r'estimatedMediaValue',
    required: false,
    includeIfNull: false,
  )


  final num? estimatedMediaValue;



  @JsonKey(
    
    name: r'roi',
    required: false,
    includeIfNull: false,
  )


  final num? roi;



  @JsonKey(
    
    name: r'targetReach',
    required: false,
    includeIfNull: false,
  )


  final int? targetReach;



  @JsonKey(
    
    name: r'reachAchievedPercent',
    required: false,
    includeIfNull: false,
  )


  final num? reachAchievedPercent;



  @JsonKey(
    
    name: r'ranking',
    required: false,
    includeIfNull: false,
  )


  final List<CreatorInsightRow>? ranking;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CampaignInsightsView &&
      other.campaignId == campaignId &&
      other.campaignName == campaignName &&
      other.creatorsTotal == creatorsTotal &&
      other.creatorsReporting == creatorsReporting &&
      other.views == views &&
      other.likes == likes &&
      other.comments == comments &&
      other.shares == shares &&
      other.saves == saves &&
      other.engagementRate == engagementRate &&
      other.reportedSpend == reportedSpend &&
      other.cpm == cpm &&
      other.benchmarkCpm == benchmarkCpm &&
      other.estimatedMediaValue == estimatedMediaValue &&
      other.roi == roi &&
      other.targetReach == targetReach &&
      other.reachAchievedPercent == reachAchievedPercent &&
      other.ranking == ranking;

    @override
    int get hashCode =>
        campaignId.hashCode +
        campaignName.hashCode +
        creatorsTotal.hashCode +
        creatorsReporting.hashCode +
        views.hashCode +
        likes.hashCode +
        comments.hashCode +
        shares.hashCode +
        saves.hashCode +
        engagementRate.hashCode +
        reportedSpend.hashCode +
        cpm.hashCode +
        benchmarkCpm.hashCode +
        estimatedMediaValue.hashCode +
        roi.hashCode +
        targetReach.hashCode +
        reachAchievedPercent.hashCode +
        ranking.hashCode;

  factory CampaignInsightsView.fromJson(Map<String, dynamic> json) => _$CampaignInsightsViewFromJson(json);

  Map<String, dynamic> toJson() => _$CampaignInsightsViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

