// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'insight_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InsightRequest _$InsightRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('InsightRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['postUrl', 'views']);
      final val = InsightRequest(
        postUrl: $checkedConvert('postUrl', (v) => v as String),
        views: $checkedConvert('views', (v) => (v as num).toInt()),
        likes: $checkedConvert('likes', (v) => (v as num?)?.toInt()),
        comments: $checkedConvert('comments', (v) => (v as num?)?.toInt()),
        shares: $checkedConvert('shares', (v) => (v as num?)?.toInt()),
        saves: $checkedConvert('saves', (v) => (v as num?)?.toInt()),
      );
      return val;
    });

Map<String, dynamic> _$InsightRequestToJson(InsightRequest instance) =>
    <String, dynamic>{
      'postUrl': instance.postUrl,
      'views': instance.views,
      'likes': ?instance.likes,
      'comments': ?instance.comments,
      'shares': ?instance.shares,
      'saves': ?instance.saves,
    };
