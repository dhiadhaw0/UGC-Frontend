//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/tag_view.dart';
import 'package:yougc_api/src/model/social_platform.dart';
import 'package:yougc_api/src/model/creator_tier.dart';
import 'package:yougc_api/src/model/named_ref.dart';
import 'package:json_annotation/json_annotation.dart';

part 'ugc_profile_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class UgcProfileView {
  /// Returns a new [UgcProfileView] instance.
  UgcProfileView({

     this.id,

     this.creatorId,

     this.handle,

     this.platform,

     this.tier,

     this.avgViews,

     this.engagementRate,

     this.postingFrequency,

     this.audienceGeo,

     this.audienceAge,

     this.audienceGender,

     this.performanceScore,

     this.reliabilityScore,

     this.acceptanceRate,

     this.deliveryTimeDays,

     this.pricePerVideo,

     this.acceptsGifted,

     this.acceptsPaid,

     this.categories,

     this.tags,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'creatorId',
    required: false,
    includeIfNull: false,
  )


  final String? creatorId;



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
    
    name: r'postingFrequency',
    required: false,
    includeIfNull: false,
  )


  final num? postingFrequency;



  @JsonKey(
    
    name: r'audienceGeo',
    required: false,
    includeIfNull: false,
  )


  final Map<String, double>? audienceGeo;



  @JsonKey(
    
    name: r'audienceAge',
    required: false,
    includeIfNull: false,
  )


  final Map<String, double>? audienceAge;



  @JsonKey(
    
    name: r'audienceGender',
    required: false,
    includeIfNull: false,
  )


  final Map<String, double>? audienceGender;



  @JsonKey(
    
    name: r'performanceScore',
    required: false,
    includeIfNull: false,
  )


  final num? performanceScore;



  @JsonKey(
    
    name: r'reliabilityScore',
    required: false,
    includeIfNull: false,
  )


  final num? reliabilityScore;



  @JsonKey(
    
    name: r'acceptanceRate',
    required: false,
    includeIfNull: false,
  )


  final num? acceptanceRate;



  @JsonKey(
    
    name: r'deliveryTimeDays',
    required: false,
    includeIfNull: false,
  )


  final int? deliveryTimeDays;



  @JsonKey(
    
    name: r'pricePerVideo',
    required: false,
    includeIfNull: false,
  )


  final num? pricePerVideo;



  @JsonKey(
    
    name: r'acceptsGifted',
    required: false,
    includeIfNull: false,
  )


  final bool? acceptsGifted;



  @JsonKey(
    
    name: r'acceptsPaid',
    required: false,
    includeIfNull: false,
  )


  final bool? acceptsPaid;



  @JsonKey(
    
    name: r'categories',
    required: false,
    includeIfNull: false,
  )


  final List<NamedRef>? categories;



  @JsonKey(
    
    name: r'tags',
    required: false,
    includeIfNull: false,
  )


  final List<TagView>? tags;





    @override
    bool operator ==(Object other) => identical(this, other) || other is UgcProfileView &&
      other.id == id &&
      other.creatorId == creatorId &&
      other.handle == handle &&
      other.platform == platform &&
      other.tier == tier &&
      other.avgViews == avgViews &&
      other.engagementRate == engagementRate &&
      other.postingFrequency == postingFrequency &&
      other.audienceGeo == audienceGeo &&
      other.audienceAge == audienceAge &&
      other.audienceGender == audienceGender &&
      other.performanceScore == performanceScore &&
      other.reliabilityScore == reliabilityScore &&
      other.acceptanceRate == acceptanceRate &&
      other.deliveryTimeDays == deliveryTimeDays &&
      other.pricePerVideo == pricePerVideo &&
      other.acceptsGifted == acceptsGifted &&
      other.acceptsPaid == acceptsPaid &&
      other.categories == categories &&
      other.tags == tags;

    @override
    int get hashCode =>
        id.hashCode +
        creatorId.hashCode +
        handle.hashCode +
        platform.hashCode +
        tier.hashCode +
        avgViews.hashCode +
        engagementRate.hashCode +
        postingFrequency.hashCode +
        audienceGeo.hashCode +
        audienceAge.hashCode +
        audienceGender.hashCode +
        performanceScore.hashCode +
        reliabilityScore.hashCode +
        acceptanceRate.hashCode +
        deliveryTimeDays.hashCode +
        pricePerVideo.hashCode +
        acceptsGifted.hashCode +
        acceptsPaid.hashCode +
        categories.hashCode +
        tags.hashCode;

  factory UgcProfileView.fromJson(Map<String, dynamic> json) => _$UgcProfileViewFromJson(json);

  Map<String, dynamic> toJson() => _$UgcProfileViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

