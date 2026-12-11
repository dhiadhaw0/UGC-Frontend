//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/social_platform.dart';
import 'package:yougc_api/src/model/creator_tier.dart';
import 'package:json_annotation/json_annotation.dart';

part 'shortlist_entry.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ShortlistEntry {
  /// Returns a new [ShortlistEntry] instance.
  ShortlistEntry({

     this.creatorId,

     this.displayName,

     this.handle,

     this.platform,

     this.tier,

     this.avgViews,

     this.engagementRate,

     this.pricePerVideo,

     this.brandFitScore,

     this.estimatedViews,
  });

  @JsonKey(
    
    name: r'creatorId',
    required: false,
    includeIfNull: false,
  )


  final String? creatorId;



  @JsonKey(
    
    name: r'displayName',
    required: false,
    includeIfNull: false,
  )


  final String? displayName;



  @JsonKey(
    
    name: r'handle',
    required: false,
    includeIfNull: false,
  )


  final String? handle;



  @JsonKey(
    
    name: r'platform',
    required: false,
    includeIfNull: false,
  unknownEnumValue: SocialPlatform.unknownDefaultOpenApi,
  )


  final SocialPlatform? platform;



  @JsonKey(
    
    name: r'tier',
    required: false,
    includeIfNull: false,
  unknownEnumValue: CreatorTier.unknownDefaultOpenApi,
  )


  final CreatorTier? tier;



  @JsonKey(
    
    name: r'avgViews',
    required: false,
    includeIfNull: false,
  )


  final int? avgViews;



  @JsonKey(
    
    name: r'engagementRate',
    required: false,
    includeIfNull: false,
  )


  final num? engagementRate;



  @JsonKey(
    
    name: r'pricePerVideo',
    required: false,
    includeIfNull: false,
  )


  final num? pricePerVideo;



  @JsonKey(
    
    name: r'brandFitScore',
    required: false,
    includeIfNull: false,
  )


  final double? brandFitScore;



  @JsonKey(
    
    name: r'estimatedViews',
    required: false,
    includeIfNull: false,
  )


  final int? estimatedViews;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ShortlistEntry &&
      other.creatorId == creatorId &&
      other.displayName == displayName &&
      other.handle == handle &&
      other.platform == platform &&
      other.tier == tier &&
      other.avgViews == avgViews &&
      other.engagementRate == engagementRate &&
      other.pricePerVideo == pricePerVideo &&
      other.brandFitScore == brandFitScore &&
      other.estimatedViews == estimatedViews;

    @override
    int get hashCode =>
        creatorId.hashCode +
        displayName.hashCode +
        handle.hashCode +
        platform.hashCode +
        tier.hashCode +
        avgViews.hashCode +
        engagementRate.hashCode +
        pricePerVideo.hashCode +
        brandFitScore.hashCode +
        estimatedViews.hashCode;

  factory ShortlistEntry.fromJson(Map<String, dynamic> json) => _$ShortlistEntryFromJson(json);

  Map<String, dynamic> toJson() => _$ShortlistEntryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

