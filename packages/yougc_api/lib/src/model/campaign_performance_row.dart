//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/campaign_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'campaign_performance_row.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CampaignPerformanceRow {
  /// Returns a new [CampaignPerformanceRow] instance.
  CampaignPerformanceRow({

     this.campaignId,

     this.name,

     this.status,

     this.currency,

     this.budgetTotal,

     this.startDate,

     this.creatorsTotal,

     this.creatorsReporting,

     this.views,

     this.engagementRate,

     this.reportedSpend,

     this.cpm,

     this.roi,

     this.reachAchievedPercent,
  });

  @JsonKey(
    
    name: r'campaignId',
    required: false,
    includeIfNull: false,
  )


  final String? campaignId;



  @JsonKey(
    
    name: r'name',
    required: false,
    includeIfNull: false,
  )


  final String? name;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: CampaignStatus.unknownDefaultOpenApi,
  )


  final CampaignStatus? status;



  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;



  @JsonKey(
    
    name: r'budgetTotal',
    required: false,
    includeIfNull: false,
  )


  final num? budgetTotal;



  @JsonKey(
    
    name: r'startDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? startDate;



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
    
    name: r'roi',
    required: false,
    includeIfNull: false,
  )


  final num? roi;



  @JsonKey(
    
    name: r'reachAchievedPercent',
    required: false,
    includeIfNull: false,
  )


  final num? reachAchievedPercent;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CampaignPerformanceRow &&
      other.campaignId == campaignId &&
      other.name == name &&
      other.status == status &&
      other.currency == currency &&
      other.budgetTotal == budgetTotal &&
      other.startDate == startDate &&
      other.creatorsTotal == creatorsTotal &&
      other.creatorsReporting == creatorsReporting &&
      other.views == views &&
      other.engagementRate == engagementRate &&
      other.reportedSpend == reportedSpend &&
      other.cpm == cpm &&
      other.roi == roi &&
      other.reachAchievedPercent == reachAchievedPercent;

    @override
    int get hashCode =>
        campaignId.hashCode +
        name.hashCode +
        status.hashCode +
        currency.hashCode +
        budgetTotal.hashCode +
        startDate.hashCode +
        creatorsTotal.hashCode +
        creatorsReporting.hashCode +
        views.hashCode +
        engagementRate.hashCode +
        reportedSpend.hashCode +
        cpm.hashCode +
        roi.hashCode +
        reachAchievedPercent.hashCode;

  factory CampaignPerformanceRow.fromJson(Map<String, dynamic> json) => _$CampaignPerformanceRowFromJson(json);

  Map<String, dynamic> toJson() => _$CampaignPerformanceRowToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

