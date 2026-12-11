//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/campaign_objective.dart';
import 'package:yougc_api/src/model/campaign_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'campaign_summary_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CampaignSummaryView {
  /// Returns a new [CampaignSummaryView] instance.
  CampaignSummaryView({

     this.id,

     this.name,

     this.objective,

     this.status,

     this.budgetTotal,

     this.expectedCreators,

     this.createdAt,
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
    
    name: r'objective',
    required: false,
    includeIfNull: false,
  unknownEnumValue: CampaignObjective.unknownDefaultOpenApi,
  )


  final CampaignObjective? objective;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: CampaignStatus.unknownDefaultOpenApi,
  )


  final CampaignStatus? status;



  @JsonKey(
    
    name: r'budgetTotal',
    required: false,
    includeIfNull: false,
  )


  final num? budgetTotal;



  @JsonKey(
    
    name: r'expectedCreators',
    required: false,
    includeIfNull: false,
  )


  final int? expectedCreators;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CampaignSummaryView &&
      other.id == id &&
      other.name == name &&
      other.objective == objective &&
      other.status == status &&
      other.budgetTotal == budgetTotal &&
      other.expectedCreators == expectedCreators &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        name.hashCode +
        objective.hashCode +
        status.hashCode +
        budgetTotal.hashCode +
        expectedCreators.hashCode +
        createdAt.hashCode;

  factory CampaignSummaryView.fromJson(Map<String, dynamic> json) => _$CampaignSummaryViewFromJson(json);

  Map<String, dynamic> toJson() => _$CampaignSummaryViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

