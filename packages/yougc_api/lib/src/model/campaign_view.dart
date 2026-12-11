//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/campaign_objective.dart';
import 'package:yougc_api/src/model/campaign_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'campaign_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CampaignView {
  /// Returns a new [CampaignView] instance.
  CampaignView({

     this.id,

     this.brandId,

     this.name,

     this.objective,

     this.productType,

     this.productDescription,

     this.status,

     this.targetReach,

     this.budgetTotal,

     this.currency,

     this.expectedCreators,

     this.startDate,

     this.endDate,

     this.tone,

     this.platforms,

     this.targetCountries,

     this.formats,

     this.shipsProduct,

     this.activatedAt,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'brandId',
    required: false,
    includeIfNull: false,
  )


  final String? brandId;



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
    
    name: r'productType',
    required: false,
    includeIfNull: false,
  )


  final String? productType;



  @JsonKey(
    
    name: r'productDescription',
    required: false,
    includeIfNull: false,
  )


  final String? productDescription;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: CampaignStatus.unknownDefaultOpenApi,
  )


  final CampaignStatus? status;



  @JsonKey(
    
    name: r'targetReach',
    required: false,
    includeIfNull: false,
  )


  final int? targetReach;



  @JsonKey(
    
    name: r'budgetTotal',
    required: false,
    includeIfNull: false,
  )


  final num? budgetTotal;



  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;



  @JsonKey(
    
    name: r'expectedCreators',
    required: false,
    includeIfNull: false,
  )


  final int? expectedCreators;



  @JsonKey(
    
    name: r'startDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? startDate;



  @JsonKey(
    
    name: r'endDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? endDate;



  @JsonKey(
    
    name: r'tone',
    required: false,
    includeIfNull: false,
  )


  final String? tone;



  @JsonKey(
    
    name: r'platforms',
    required: false,
    includeIfNull: false,
  )


  final List<String>? platforms;



  @JsonKey(
    
    name: r'targetCountries',
    required: false,
    includeIfNull: false,
  )


  final List<String>? targetCountries;



  @JsonKey(
    
    name: r'formats',
    required: false,
    includeIfNull: false,
  )


  final List<String>? formats;



  @JsonKey(
    
    name: r'shipsProduct',
    required: false,
    includeIfNull: false,
  )


  final bool? shipsProduct;



  @JsonKey(
    
    name: r'activatedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? activatedAt;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CampaignView &&
      other.id == id &&
      other.brandId == brandId &&
      other.name == name &&
      other.objective == objective &&
      other.productType == productType &&
      other.productDescription == productDescription &&
      other.status == status &&
      other.targetReach == targetReach &&
      other.budgetTotal == budgetTotal &&
      other.currency == currency &&
      other.expectedCreators == expectedCreators &&
      other.startDate == startDate &&
      other.endDate == endDate &&
      other.tone == tone &&
      other.platforms == platforms &&
      other.targetCountries == targetCountries &&
      other.formats == formats &&
      other.shipsProduct == shipsProduct &&
      other.activatedAt == activatedAt &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        brandId.hashCode +
        name.hashCode +
        objective.hashCode +
        productType.hashCode +
        productDescription.hashCode +
        status.hashCode +
        targetReach.hashCode +
        budgetTotal.hashCode +
        currency.hashCode +
        expectedCreators.hashCode +
        startDate.hashCode +
        endDate.hashCode +
        tone.hashCode +
        platforms.hashCode +
        targetCountries.hashCode +
        formats.hashCode +
        shipsProduct.hashCode +
        activatedAt.hashCode +
        createdAt.hashCode;

  factory CampaignView.fromJson(Map<String, dynamic> json) => _$CampaignViewFromJson(json);

  Map<String, dynamic> toJson() => _$CampaignViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

