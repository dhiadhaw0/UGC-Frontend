// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReviewRequest _$ReviewRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ReviewRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['rating']);
      final val = ReviewRequest(
        creatorId: $checkedConvert('creatorId', (v) => v as String?),
        rating: $checkedConvert('rating', (v) => (v as num).toInt()),
        comment: $checkedConvert('comment', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$ReviewRequestToJson(ReviewRequest instance) =>
    <String, dynamic>{
      'creatorId': ?instance.creatorId,
      'rating': instance.rating,
      'comment': ?instance.comment,
    };
