//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/budget_tier.dart';
import 'package:yougc_api/src/model/campaign_size.dart';
import 'package:yougc_api/src/model/proposal_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'campaign_proposal_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CampaignProposalView {
  /// Returns a new [CampaignProposalView] instance.
  CampaignProposalView({

     this.id,

     this.briefId,

     this.campaignSize,

     this.name,

     this.budgetTier,

     this.moodboardUrl,

     this.totalCost,

     this.currency,

     this.deliverablesDescription,

     this.status,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'briefId',
    required: false,
    includeIfNull: false,
  )


  final String? briefId;



  @JsonKey(
    
    name: r'campaignSize',
    required: false,
    includeIfNull: false,
  unknownEnumValue: CampaignSize.unknownDefaultOpenApi,
  )


  final CampaignSize? campaignSize;



  @JsonKey(
    
    name: r'name',
    required: false,
    includeIfNull: false,
  )


  final String? name;



  @JsonKey(
    
    name: r'budgetTier',
    required: false,
    includeIfNull: false,
  unknownEnumValue: BudgetTier.unknownDefaultOpenApi,
  )


  final BudgetTier? budgetTier;



  @JsonKey(
    
    name: r'moodboardUrl',
    required: false,
    includeIfNull: false,
  )


  final String? moodboardUrl;



  @JsonKey(
    
    name: r'totalCost',
    required: false,
    includeIfNull: false,
  )


  final num? totalCost;



  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;



  @JsonKey(
    
    name: r'deliverablesDescription',
    required: false,
    includeIfNull: false,
  )


  final String? deliverablesDescription;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: ProposalStatus.unknownDefaultOpenApi,
  )


  final ProposalStatus? status;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CampaignProposalView &&
      other.id == id &&
      other.briefId == briefId &&
      other.campaignSize == campaignSize &&
      other.name == name &&
      other.budgetTier == budgetTier &&
      other.moodboardUrl == moodboardUrl &&
      other.totalCost == totalCost &&
      other.currency == currency &&
      other.deliverablesDescription == deliverablesDescription &&
      other.status == status;

    @override
    int get hashCode =>
        id.hashCode +
        briefId.hashCode +
        campaignSize.hashCode +
        name.hashCode +
        budgetTier.hashCode +
        moodboardUrl.hashCode +
        totalCost.hashCode +
        currency.hashCode +
        deliverablesDescription.hashCode +
        status.hashCode;

  factory CampaignProposalView.fromJson(Map<String, dynamic> json) => _$CampaignProposalViewFromJson(json);

  Map<String, dynamic> toJson() => _$CampaignProposalViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

