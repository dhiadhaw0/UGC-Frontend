//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/insight_source.dart';
import 'package:json_annotation/json_annotation.dart';

part 'insight_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class InsightView {
  /// Returns a new [InsightView] instance.
  InsightView({

     this.id,

     this.campaignCreatorId,

     this.postUrl,

     this.views,

     this.likes,

     this.comments,

     this.shares,

     this.saves,

     this.engagementRate,

     this.source_,

     this.fetchedAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'campaignCreatorId',
    required: false,
    includeIfNull: false,
  )


  final String? campaignCreatorId;



  @JsonKey(
    
    name: r'postUrl',
    required: false,
    includeIfNull: false,
  )


  final String? postUrl;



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
    bool operator ==(Object other) => identical(this, other) || other is InsightView &&
      other.id == id &&
      other.campaignCreatorId == campaignCreatorId &&
      other.postUrl == postUrl &&
      other.views == views &&
      other.likes == likes &&
      other.comments == comments &&
      other.shares == shares &&
      other.saves == saves &&
      other.engagementRate == engagementRate &&
      other.source_ == source_ &&
      other.fetchedAt == fetchedAt;

    @override
    int get hashCode =>
        id.hashCode +
        campaignCreatorId.hashCode +
        postUrl.hashCode +
        views.hashCode +
        likes.hashCode +
        comments.hashCode +
        shares.hashCode +
        saves.hashCode +
        engagementRate.hashCode +
        source_.hashCode +
        fetchedAt.hashCode;

  factory InsightView.fromJson(Map<String, dynamic> json) => _$InsightViewFromJson(json);

  Map<String, dynamic> toJson() => _$InsightViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

