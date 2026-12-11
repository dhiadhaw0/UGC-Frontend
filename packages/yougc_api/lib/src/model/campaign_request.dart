//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/campaign_objective.dart';
import 'package:yougc_api/src/model/social_platform.dart';
import 'package:json_annotation/json_annotation.dart';

part 'campaign_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CampaignRequest {
  /// Returns a new [CampaignRequest] instance.
  CampaignRequest({

    required  this.name,

    required  this.objective,

    required  this.productType,

     this.productDescription,

     this.targetReach,

     this.budgetTotal,

     this.expectedCreators,

     this.startDate,

     this.endDate,

     this.tone,

     this.platforms,

     this.targetCountries,

     this.formats,

     this.shipsProduct,
  });

  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final String name;



  @JsonKey(
    
    name: r'objective',
    required: true,
    includeIfNull: false,
  unknownEnumValue: CampaignObjective.unknownDefaultOpenApi,
  )


  final CampaignObjective objective;



  @JsonKey(
    
    name: r'productType',
    required: true,
    includeIfNull: false,
  )


  final String productType;



  @JsonKey(
    
    name: r'productDescription',
    required: false,
    includeIfNull: false,
  )


  final String? productDescription;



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



          // minimum: 1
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


  final List<SocialPlatform>? platforms;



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





    @override
    bool operator ==(Object other) => identical(this, other) || other is CampaignRequest &&
      other.name == name &&
      other.objective == objective &&
      other.productType == productType &&
      other.productDescription == productDescription &&
      other.targetReach == targetReach &&
      other.budgetTotal == budgetTotal &&
      other.expectedCreators == expectedCreators &&
      other.startDate == startDate &&
      other.endDate == endDate &&
      other.tone == tone &&
      other.platforms == platforms &&
      other.targetCountries == targetCountries &&
      other.formats == formats &&
      other.shipsProduct == shipsProduct;

    @override
    int get hashCode =>
        name.hashCode +
        objective.hashCode +
        productType.hashCode +
        productDescription.hashCode +
        targetReach.hashCode +
        budgetTotal.hashCode +
        expectedCreators.hashCode +
        startDate.hashCode +
        endDate.hashCode +
        tone.hashCode +
        platforms.hashCode +
        targetCountries.hashCode +
        formats.hashCode +
        shipsProduct.hashCode;

  factory CampaignRequest.fromJson(Map<String, dynamic> json) => _$CampaignRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CampaignRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

