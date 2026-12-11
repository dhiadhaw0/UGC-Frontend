//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/creator_campaign_status.dart';
import 'package:yougc_api/src/model/insight_source.dart';
import 'package:json_annotation/json_annotation.dart';

part 'creator_insight_row.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CreatorInsightRow {
  /// Returns a new [CreatorInsightRow] instance.
  CreatorInsightRow({

     this.rank,

     this.campaignCreatorId,

     this.creatorId,

     this.displayName,

     this.status,

     this.price,

     this.views,

     this.likes,

     this.comments,

     this.shares,

     this.saves,

     this.engagementRate,

     this.cpm,

     this.estimatedViews,

     this.postUrl,

     this.source_,

     this.fetchedAt,
  });

  @JsonKey(
    
    name: r'rank',
    required: false,
    includeIfNull: false,
  )


  final int? rank;



  @JsonKey(
    
    name: r'campaignCreatorId',
    required: false,
    includeIfNull: false,
  )


  final String? campaignCreatorId;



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
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: CreatorCampaignStatus.unknownDefaultOpenApi,
  )


  final CreatorCampaignStatus? status;



  @JsonKey(
    
    name: r'price',
    required: false,
    includeIfNull: false,
  )


  final num? price;



  @JsonKey(
    
    name: r'views',
    required: false,
    includeIfNull: false,
  )


  final int? views;



  @JsonKey(
    
    name: r'likes',
    required: false,
    includeIfNull: false,
  )


  final int? likes;



  @JsonKey(
    
    name: r'comments',
    required: false,
    includeIfNull: false,
  )


  final int? comments;



  @JsonKey(
    
    name: r'shares',
    required: false,
    includeIfNull: false,
  )


  final int? shares;



  @JsonKey(
    
    name: r'saves',
    required: false,
    includeIfNull: false,
  )


  final int? saves;



  @JsonKey(
    
    name: r'engagementRate',
    required: false,
    includeIfNull: false,
  )


  final num? engagementRate;



  @JsonKey(
    
    name: r'cpm',
    required: false,
    includeIfNull: false,
  )


  final num? cpm;



  @JsonKey(
    
    name: r'estimatedViews',
    required: false,
    includeIfNull: false,
  )


  final int? estimatedViews;



  @JsonKey(
    
    name: r'postUrl',
    required: false,
    includeIfNull: false,
  )


  final String? postUrl;



  @JsonKey(
    
    name: r'source',
    required: false,
    includeIfNull: false,
  unknownEnumValue: InsightSource.unknownDefaultOpenApi,
  )


  final InsightSource? source_;



  @JsonKey(
    
    name: r'fetchedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? fetchedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CreatorInsightRow &&
      other.rank == rank &&
      other.campaignCreatorId == campaignCreatorId &&
      other.creatorId == creatorId &&
      other.displayName == displayName &&
      other.status == status &&
      other.price == price &&
      other.views == views &&
      other.likes == likes &&
      other.comments == comments &&
      other.shares == shares &&
      other.saves == saves &&
      other.engagementRate == engagementRate &&
      other.cpm == cpm &&
      other.estimatedViews == estimatedViews &&
      other.postUrl == postUrl &&
      other.source_ == source_ &&
      other.fetchedAt == fetchedAt;

    @override
    int get hashCode =>
        rank.hashCode +
        campaignCreatorId.hashCode +
        creatorId.hashCode +
        displayName.hashCode +
        status.hashCode +
        price.hashCode +
        views.hashCode +
        likes.hashCode +
        comments.hashCode +
        shares.hashCode +
        saves.hashCode +
        engagementRate.hashCode +
        cpm.hashCode +
        estimatedViews.hashCode +
        postUrl.hashCode +
        source_.hashCode +
        fetchedAt.hashCode;

  factory CreatorInsightRow.fromJson(Map<String, dynamic> json) => _$CreatorInsightRowFromJson(json);

  Map<String, dynamic> toJson() => _$CreatorInsightRowToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

