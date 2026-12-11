//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/campaign_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'campaign_dashboard_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CampaignDashboardView {
  /// Returns a new [CampaignDashboardView] instance.
  CampaignDashboardView({

     this.campaignId,

     this.status,

     this.expectedCreators,

     this.budgetTotal,

     this.committedAmount,

     this.escrowedAmount,

     this.releasedAmount,

     this.targetReach,

     this.estimatedReach,

     this.creatorsByStatus,

     this.offersQueued,

     this.offersSent,

     this.contentsToReview,

     this.shippingByStatus,

     this.progressPercent,
  });

  @JsonKey(
    
    name: r'campaignId',
    required: false,
    includeIfNull: false,
  )


  final String? campaignId;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: CampaignStatus.unknownDefaultOpenApi,
  )


  final CampaignStatus? status;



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
    
    name: r'committedAmount',
    required: false,
    includeIfNull: false,
  )


  final num? committedAmount;



  @JsonKey(
    
    name: r'escrowedAmount',
    required: false,
    includeIfNull: false,
  )


  final num? escrowedAmount;



  @JsonKey(
    
    name: r'releasedAmount',
    required: false,
    includeIfNull: false,
  )


  final num? releasedAmount;



  @JsonKey(
    
    name: r'targetReach',
    required: false,
    includeIfNull: false,
  )


  final int? targetReach;



  @JsonKey(
    
    name: r'estimatedReach',
    required: false,
    includeIfNull: false,
  )


  final int? estimatedReach;



  @JsonKey(
    
    name: r'creatorsByStatus',
    required: false,
    includeIfNull: false,
  )


  final Map<String, int>? creatorsByStatus;



  @JsonKey(
    
    name: r'offersQueued',
    required: false,
    includeIfNull: false,
  )


  final int? offersQueued;



  @JsonKey(
    
    name: r'offersSent',
    required: false,
    includeIfNull: false,
  )


  final int? offersSent;



  @JsonKey(
    
    name: r'contentsToReview',
    required: false,
    includeIfNull: false,
  )


  final int? contentsToReview;



  @JsonKey(
    
    name: r'shippingByStatus',
    required: false,
    includeIfNull: false,
  )


  final Map<String, int>? shippingByStatus;



  @JsonKey(
    
    name: r'progressPercent',
    required: false,
    includeIfNull: false,
  )


  final int? progressPercent;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CampaignDashboardView &&
      other.campaignId == campaignId &&
      other.status == status &&
      other.expectedCreators == expectedCreators &&
      other.budgetTotal == budgetTotal &&
      other.committedAmount == committedAmount &&
      other.escrowedAmount == escrowedAmount &&
      other.releasedAmount == releasedAmount &&
      other.targetReach == targetReach &&
      other.estimatedReach == estimatedReach &&
      other.creatorsByStatus == creatorsByStatus &&
      other.offersQueued == offersQueued &&
      other.offersSent == offersSent &&
      other.contentsToReview == contentsToReview &&
      other.shippingByStatus == shippingByStatus &&
      other.progressPercent == progressPercent;

    @override
    int get hashCode =>
        campaignId.hashCode +
        status.hashCode +
        expectedCreators.hashCode +
        budgetTotal.hashCode +
        committedAmount.hashCode +
        escrowedAmount.hashCode +
        releasedAmount.hashCode +
        targetReach.hashCode +
        estimatedReach.hashCode +
        creatorsByStatus.hashCode +
        offersQueued.hashCode +
        offersSent.hashCode +
        contentsToReview.hashCode +
        shippingByStatus.hashCode +
        progressPercent.hashCode;

  factory CampaignDashboardView.fromJson(Map<String, dynamic> json) => _$CampaignDashboardViewFromJson(json);

  Map<String, dynamic> toJson() => _$CampaignDashboardViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

