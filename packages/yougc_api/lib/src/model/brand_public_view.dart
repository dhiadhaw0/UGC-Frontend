//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/brand_stats_view.dart';
import 'package:json_annotation/json_annotation.dart';

part 'brand_public_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BrandPublicView {
  /// Returns a new [BrandPublicView] instance.
  BrandPublicView({

     this.id,

     this.companyName,

     this.industry,

     this.website,

     this.description,

     this.logoUrl,

     this.location,

     this.ratingAvg,

     this.ratingCount,

     this.stats,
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
    
    name: r'ratingAvg',
    required: false,
    includeIfNull: false,
  )


  final num? ratingAvg;



  @JsonKey(
    
    name: r'ratingCount',
    required: false,
    includeIfNull: false,
  )


  final int? ratingCount;



  @JsonKey(
    
    name: r'stats',
    required: false,
    includeIfNull: false,
  )


  final BrandStatsView? stats;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BrandPublicView &&
      other.id == id &&
      other.companyName == companyName &&
      other.industry == industry &&
      other.website == website &&
      other.description == description &&
      other.logoUrl == logoUrl &&
      other.location == location &&
      other.ratingAvg == ratingAvg &&
      other.ratingCount == ratingCount &&
      other.stats == stats;

    @override
    int get hashCode =>
        id.hashCode +
        companyName.hashCode +
        industry.hashCode +
        website.hashCode +
        description.hashCode +
        logoUrl.hashCode +
        location.hashCode +
        ratingAvg.hashCode +
        ratingCount.hashCode +
        stats.hashCode;

  factory BrandPublicView.fromJson(Map<String, dynamic> json) => _$BrandPublicViewFromJson(json);

  Map<String, dynamic> toJson() => _$BrandPublicViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

