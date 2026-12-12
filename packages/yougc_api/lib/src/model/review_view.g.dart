// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReviewView _$ReviewViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ReviewView', json, ($checkedConvert) {
      final val = ReviewView(
        id: $checkedConvert('id', (v) => v as String?),
        bookingId: $checkedConvert('bookingId', (v) => v as String?),
        reviewerId: $checkedConvert('reviewerId', (v) => v as String?),
        revieweeId: $checkedConvert('revieweeId', (v) => v as String?),
        rating: $checkedConvert('rating', (v) => (v as num?)?.toInt()),
        comment: $checkedConvert('comment', (v) => v as String?),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        reply: $checkedConvert('reply', (v) => v as String?),
        repliedAt: $checkedConvert(
          'repliedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ReviewViewToJson(ReviewView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'bookingId': ?instance.bookingId,
      'reviewerId': ?instance.reviewerId,
      'revieweeId': ?instance.revieweeId,
      'rating': ?instance.rating,
      'comment': ?instance.comment,
      'createdAt': ?instance.createdAt?.toIso8601String(),
      'reply': ?instance.reply,
      'repliedAt': ?instance.repliedAt?.toIso8601String(),
    };
