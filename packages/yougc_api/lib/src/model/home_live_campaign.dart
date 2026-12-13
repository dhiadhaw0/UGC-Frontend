//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/campaign_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'home_live_campaign.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class HomeLiveCampaign {
  /// Returns a new [HomeLiveCampaign] instance.
  HomeLiveCampaign({

     this.id,

     this.name,

     this.status,

     this.currency,

     this.budgetTotal,

     this.committedAmount,

     this.committedPercent,

     this.budgetAlert,

     this.creatorsExpected,

     this.creatorsDelivered,

     this.creatorsReporting,

     this.views,

     this.roi,

     this.engagementRate,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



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
    
    name: r'committedAmount',
    required: false,
    includeIfNull: false,
  )


  final num? committedAmount;



  @JsonKey(
    
    name: r'committedPercent',
    required: false,
    includeIfNull: false,
  )


  final int? committedPercent;



  @JsonKey(
    
    name: r'budgetAlert',
    required: false,
    includeIfNull: false,
  )


  final bool? budgetAlert;



  @JsonKey(
    
    name: r'creatorsExpected',
    required: false,
    includeIfNull: false,
  )


  final int? creatorsExpected;



  @JsonKey(
    
    name: r'creatorsDelivered',
    required: false,
    includeIfNull: false,
  )


  final int? creatorsDelivered;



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
    
    name: r'roi',
    required: false,
    includeIfNull: false,
  )


  final num? roi;



  @JsonKey(
    
    name: r'engagementRate',
    required: false,
    includeIfNull: false,
  )


  final num? engagementRate;





    @override
    bool operator ==(Object other) => identical(this, other) || other is HomeLiveCampaign &&
      other.id == id &&
      other.name == name &&
      other.status == status &&
      other.currency == currency &&
      other.budgetTotal == budgetTotal &&
      other.committedAmount == committedAmount &&
      other.committedPercent == committedPercent &&
      other.budgetAlert == budgetAlert &&
      other.creatorsExpected == creatorsExpected &&
      other.creatorsDelivered == creatorsDelivered &&
      other.creatorsReporting == creatorsReporting &&
      other.views == views &&
      other.roi == roi &&
      other.engagementRate == engagementRate;

    @override
    int get hashCode =>
        id.hashCode +
        name.hashCode +
        status.hashCode +
        currency.hashCode +
        budgetTotal.hashCode +
        committedAmount.hashCode +
        committedPercent.hashCode +
        budgetAlert.hashCode +
        creatorsExpected.hashCode +
        creatorsDelivered.hashCode +
        creatorsReporting.hashCode +
        views.hashCode +
        roi.hashCode +
        engagementRate.hashCode;

  factory HomeLiveCampaign.fromJson(Map<String, dynamic> json) => _$HomeLiveCampaignFromJson(json);

  Map<String, dynamic> toJson() => _$HomeLiveCampaignToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

