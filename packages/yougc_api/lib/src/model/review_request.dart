//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'review_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ReviewRequest {
  /// Returns a new [ReviewRequest] instance.
  ReviewRequest({

     this.creatorId,

    required  this.rating,

     this.comment,
  });

  @JsonKey(
    
    name: r'creatorId',
    required: false,
    includeIfNull: false,
  )


  final String? creatorId;



          // minimum: 1
          // maximum: 5
  @JsonKey(
    
    name: r'rating',
    required: true,
    includeIfNull: false,
  )


  final int rating;



  @JsonKey(
    
    name: r'comment',
    required: false,
    includeIfNull: false,
  )


  final String? comment;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ReviewRequest &&
      other.creatorId == creatorId &&
      other.rating == rating &&
      other.comment == comment;

    @override
    int get hashCode =>
        creatorId.hashCode +
        rating.hashCode +
        comment.hashCode;

  factory ReviewRequest.fromJson(Map<String, dynamic> json) => _$ReviewRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ReviewRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

