//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/social_platform.dart';
import 'package:json_annotation/json_annotation.dart';

part 'ugc_profile_update.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class UgcProfileUpdate {
  /// Returns a new [UgcProfileUpdate] instance.
  UgcProfileUpdate({

    required  this.handle,

    required  this.platform,

    required  this.avgViews,

    required  this.engagementRate,

     this.postingFrequency,

     this.audienceGeo,

     this.audienceAge,

     this.audienceGender,

    required  this.pricePerVideo,

     this.acceptsGifted,

     this.acceptsPaid,

     this.categoryIds,

     this.tagIds,
  });

  @JsonKey(
    
    name: r'handle',
    required: true,
    includeIfNull: false,
  )


  final String handle;



  @JsonKey(
    
    name: r'platform',
    required: true,
    includeIfNull: false,
  unknownEnumValue: SocialPlatform.unknownDefaultOpenApi,
  )


  final SocialPlatform platform;



          // minimum: 0
  @JsonKey(
    
    name: r'avgViews',
    required: true,
    includeIfNull: false,
  )


  final int avgViews;



          // minimum: 0
          // maximum: 1
  @JsonKey(
    
    name: r'engagementRate',
    required: true,
    includeIfNull: false,
  )


  final num engagementRate;



          // minimum: 0
          // maximum: 100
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
    
    name: r'pricePerVideo',
    required: true,
    includeIfNull: false,
  )


  final num pricePerVideo;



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
    
    name: r'categoryIds',
    required: false,
    includeIfNull: false,
  )


  final List<String>? categoryIds;



  @JsonKey(
    
    name: r'tagIds',
    required: false,
    includeIfNull: false,
  )


  final List<String>? tagIds;





    @override
    bool operator ==(Object other) => identical(this, other) || other is UgcProfileUpdate &&
      other.handle == handle &&
      other.platform == platform &&
      other.avgViews == avgViews &&
      other.engagementRate == engagementRate &&
      other.postingFrequency == postingFrequency &&
      other.audienceGeo == audienceGeo &&
      other.audienceAge == audienceAge &&
      other.audienceGender == audienceGender &&
      other.pricePerVideo == pricePerVideo &&
      other.acceptsGifted == acceptsGifted &&
      other.acceptsPaid == acceptsPaid &&
      other.categoryIds == categoryIds &&
      other.tagIds == tagIds;

    @override
    int get hashCode =>
        handle.hashCode +
        platform.hashCode +
        avgViews.hashCode +
        engagementRate.hashCode +
        postingFrequency.hashCode +
        audienceGeo.hashCode +
        audienceAge.hashCode +
        audienceGender.hashCode +
        pricePerVideo.hashCode +
        acceptsGifted.hashCode +
        acceptsPaid.hashCode +
        categoryIds.hashCode +
        tagIds.hashCode;

  factory UgcProfileUpdate.fromJson(Map<String, dynamic> json) => _$UgcProfileUpdateFromJson(json);

  Map<String, dynamic> toJson() => _$UgcProfileUpdateToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

