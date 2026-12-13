//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'home_best_content.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class HomeBestContent {
  /// Returns a new [HomeBestContent] instance.
  HomeBestContent({

     this.campaignId,

     this.campaignName,

     this.campaignCreatorId,

     this.creatorName,

     this.views,

     this.engagementRate,

     this.postUrl,

     this.thumbnailUrl,
  });

  @JsonKey(
    
    name: r'campaignId',
    required: false,
    includeIfNull: false,
  )


  final String? campaignId;



  @JsonKey(
    
    name: r'campaignName',
    required: false,
    includeIfNull: false,
  )


  final String? campaignName;



  @JsonKey(
    
    name: r'campaignCreatorId',
    required: false,
    includeIfNull: false,
  )


  final String? campaignCreatorId;



  @JsonKey(
    
    name: r'creatorName',
    required: false,
    includeIfNull: false,
  )


  final String? creatorName;



  @JsonKey(
    
    name: r'views',
    required: false,
    includeIfNull: false,
  )


  final int? views;



  @JsonKey(
    
    name: r'engagementRate',
    required: false,
    includeIfNull: false,
  )


  final num? engagementRate;



  @JsonKey(
    
    name: r'postUrl',
    required: false,
    includeIfNull: false,
  )


  final String? postUrl;



  @JsonKey(
    
    name: r'thumbnailUrl',
    required: false,
    includeIfNull: false,
  )


  final String? thumbnailUrl;





    @override
    bool operator ==(Object other) => identical(this, other) || other is HomeBestContent &&
      other.campaignId == campaignId &&
      other.campaignName == campaignName &&
      other.campaignCreatorId == campaignCreatorId &&
      other.creatorName == creatorName &&
      other.views == views &&
      other.engagementRate == engagementRate &&
      other.postUrl == postUrl &&
      other.thumbnailUrl == thumbnailUrl;

    @override
    int get hashCode =>
        campaignId.hashCode +
        campaignName.hashCode +
        campaignCreatorId.hashCode +
        creatorName.hashCode +
        views.hashCode +
        engagementRate.hashCode +
        postUrl.hashCode +
        thumbnailUrl.hashCode;

  factory HomeBestContent.fromJson(Map<String, dynamic> json) => _$HomeBestContentFromJson(json);

  Map<String, dynamic> toJson() => _$HomeBestContentToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

