// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'public_review_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PublicReviewView _$PublicReviewViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PublicReviewView', json, ($checkedConvert) {
      final val = PublicReviewView(
        id: $checkedConvert('id', (v) => v as String?),
        rating: $checkedConvert('rating', (v) => (v as num?)?.toInt()),
        comment: $checkedConvert('comment', (v) => v as String?),
        reviewerName: $checkedConvert('reviewerName', (v) => v as String?),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        reply: $checkedConvert('reply', (v) => v as String?),
        repliedAt: $checkedConvert(
          'repliedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        canReply: $checkedConvert('canReply', (v) => v as bool?),
      );
      return val;
    });

Map<String, dynamic> _$PublicReviewViewToJson(PublicReviewView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'rating': ?instance.rating,
      'comment': ?instance.comment,
      'reviewerName': ?instance.reviewerName,
      'createdAt': ?instance.createdAt?.toIso8601String(),
      'reply': ?instance.reply,
      'repliedAt': ?instance.repliedAt?.toIso8601String(),
      'canReply': ?instance.canReply,
    };
