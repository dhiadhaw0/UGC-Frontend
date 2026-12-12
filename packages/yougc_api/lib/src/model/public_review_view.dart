//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'public_review_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PublicReviewView {
  /// Returns a new [PublicReviewView] instance.
  PublicReviewView({

     this.id,

     this.rating,

     this.comment,

     this.reviewerName,

     this.createdAt,

     this.reply,

     this.repliedAt,

     this.canReply,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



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
    
    name: r'reviewerName',
    required: false,
    includeIfNull: false,
  )


  final String? reviewerName;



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



  @JsonKey(
    
    name: r'canReply',
    required: false,
    includeIfNull: false,
  )


  final bool? canReply;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PublicReviewView &&
      other.id == id &&
      other.rating == rating &&
      other.comment == comment &&
      other.reviewerName == reviewerName &&
      other.createdAt == createdAt &&
      other.reply == reply &&
      other.repliedAt == repliedAt &&
      other.canReply == canReply;

    @override
    int get hashCode =>
        id.hashCode +
        rating.hashCode +
        comment.hashCode +
        reviewerName.hashCode +
        createdAt.hashCode +
        reply.hashCode +
        repliedAt.hashCode +
        canReply.hashCode;

  factory PublicReviewView.fromJson(Map<String, dynamic> json) => _$PublicReviewViewFromJson(json);

  Map<String, dynamic> toJson() => _$PublicReviewViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

