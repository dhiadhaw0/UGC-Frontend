//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'brand_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BrandView {
  /// Returns a new [BrandView] instance.
  BrandView({

     this.id,

     this.companyName,

     this.industry,

     this.website,

     this.description,

     this.logoUrl,

     this.location,

     this.targetGeo,

     this.targetAge,

     this.targetGender,

     this.defaultBudget,

     this.currency,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'companyName',
    required: false,
    includeIfNull: false,
  )


  final String? companyName;



  @JsonKey(
    
    name: r'industry',
    required: false,
    includeIfNull: false,
  )


  final String? industry;



  @JsonKey(
    
    name: r'website',
    required: false,
    includeIfNull: false,
  )


  final String? website;



  @JsonKey(
    
    name: r'description',
    required: false,
    includeIfNull: false,
  )


  final String? description;



  @JsonKey(
    
    name: r'logoUrl',
    required: false,
    includeIfNull: false,
  )


  final String? logoUrl;



  @JsonKey(
    
    name: r'location',
    required: false,
    includeIfNull: false,
  )


  final String? location;



  @JsonKey(
    
    name: r'targetGeo',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? targetGeo;



  @JsonKey(
    
    name: r'targetAge',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? targetAge;



  @JsonKey(
    
    name: r'targetGender',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? targetGender;



  @JsonKey(
    
    name: r'defaultBudget',
    required: false,
    includeIfNull: false,
  )


  final num? defaultBudget;



  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BrandView &&
      other.id == id &&
      other.companyName == companyName &&
      other.industry == industry &&
      other.website == website &&
      other.description == description &&
      other.logoUrl == logoUrl &&
      other.location == location &&
      other.targetGeo == targetGeo &&
      other.targetAge == targetAge &&
      other.targetGender == targetGender &&
      other.defaultBudget == defaultBudget &&
      other.currency == currency;

    @override
    int get hashCode =>
        id.hashCode +
        companyName.hashCode +
        industry.hashCode +
        website.hashCode +
        description.hashCode +
        logoUrl.hashCode +
        location.hashCode +
        targetGeo.hashCode +
        targetAge.hashCode +
        targetGender.hashCode +
        defaultBudget.hashCode +
        currency.hashCode;

  factory BrandView.fromJson(Map<String, dynamic> json) => _$BrandViewFromJson(json);

  Map<String, dynamic> toJson() => _$BrandViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

