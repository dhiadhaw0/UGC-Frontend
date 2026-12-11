//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'insight_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class InsightRequest {
  /// Returns a new [InsightRequest] instance.
  InsightRequest({

    required  this.postUrl,

    required  this.views,

     this.likes,

     this.comments,

     this.shares,

     this.saves,
  });

  @JsonKey(
    
    name: r'postUrl',
    required: true,
    includeIfNull: false,
  )


  final String postUrl;



          // minimum: 0
  @JsonKey(
    
    name: r'views',
    required: true,
    includeIfNull: false,
  )


  final int views;



          // minimum: 0
  @JsonKey(
    
    name: r'likes',
    required: false,
    includeIfNull: false,
  )


  final int? likes;



          // minimum: 0
  @JsonKey(
    
    name: r'comments',
    required: false,
    includeIfNull: false,
  )


  final int? comments;



          // minimum: 0
  @JsonKey(
    
    name: r'shares',
    required: false,
    includeIfNull: false,
  )


  final int? shares;



          // minimum: 0
  @JsonKey(
    
    name: r'saves',
    required: false,
    includeIfNull: false,
  )


  final int? saves;





    @override
    bool operator ==(Object other) => identical(this, other) || other is InsightRequest &&
      other.postUrl == postUrl &&
      other.views == views &&
      other.likes == likes &&
      other.comments == comments &&
      other.shares == shares &&
      other.saves == saves;

    @override
    int get hashCode =>
        postUrl.hashCode +
        views.hashCode +
        likes.hashCode +
        comments.hashCode +
        shares.hashCode +
        saves.hashCode;

  factory InsightRequest.fromJson(Map<String, dynamic> json) => _$InsightRequestFromJson(json);

  Map<String, dynamic> toJson() => _$InsightRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

