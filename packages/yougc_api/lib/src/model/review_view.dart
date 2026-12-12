//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'review_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ReviewView {
  /// Returns a new [ReviewView] instance.
  ReviewView({

     this.id,

     this.bookingId,

     this.reviewerId,

     this.revieweeId,

     this.rating,

     this.comment,

     this.createdAt,

     this.reply,

     this.repliedAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'bookingId',
    required: false,
    includeIfNull: false,
  )


  final String? bookingId;



  @JsonKey(
    
    name: r'reviewerId',
    required: false,
    includeIfNull: false,
  )


  final String? reviewerId;



  @JsonKey(
    
    name: r'revieweeId',
    required: false,
    includeIfNull: false,
  )


  final String? revieweeId;



  @JsonKey(
    
    name: r'rating',
    required: false,
    includeIfNull: false,
  )


  final int? rating;



  @JsonKey(
    
    name: r'comment',
    required: false,
    includeIfNull: false,
  )


  final String? comment;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;



  @JsonKey(
    
    name: r'reply',
    required: false,
    includeIfNull: false,
  )


  final String? reply;



  @JsonKey(
    
    name: r'repliedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? repliedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ReviewView &&
      other.id == id &&
      other.bookingId == bookingId &&
      other.reviewerId == reviewerId &&
      other.revieweeId == revieweeId &&
      other.rating == rating &&
      other.comment == comment &&
      other.createdAt == createdAt &&
      other.reply == reply &&
      other.repliedAt == repliedAt;

    @override
    int get hashCode =>
        id.hashCode +
        bookingId.hashCode +
        reviewerId.hashCode +
        revieweeId.hashCode +
        rating.hashCode +
        comment.hashCode +
        createdAt.hashCode +
        reply.hashCode +
        repliedAt.hashCode;

  factory ReviewView.fromJson(Map<String, dynamic> json) => _$ReviewViewFromJson(json);

  Map<String, dynamic> toJson() => _$ReviewViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

