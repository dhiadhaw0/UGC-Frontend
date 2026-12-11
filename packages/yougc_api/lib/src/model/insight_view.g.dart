// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'insight_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InsightView _$InsightViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('InsightView', json, ($checkedConvert) {
      final val = InsightView(
        id: $checkedConvert('id', (v) => v as String?),
        campaignCreatorId: $checkedConvert(
          'campaignCreatorId',
          (v) => v as String?,
        ),
        postUrl: $checkedConvert('postUrl', (v) => v as String?),
        views: $checkedConvert('views', (v) => (v as num?)?.toInt()),
        likes: $checkedConvert('likes', (v) => (v as num?)?.toInt()),
        comments: $checkedConvert('comments', (v) => (v as num?)?.toInt()),
        shares: $checkedConvert('shares', (v) => (v as num?)?.toInt()),
        saves: $checkedConvert('saves', (v) => (v as num?)?.toInt()),
        engagementRate: $checkedConvert('engagementRate', (v) => v as num?),
        source_: $checkedConvert(
          'source',
          (v) => $enumDecodeNullable(
            _$InsightSourceEnumMap,
            v,
            unknownValue: InsightSource.unknownDefaultOpenApi,
          ),
        ),
        fetchedAt: $checkedConvert(
          'fetchedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    }, fieldKeyMap: const {'source_': 'source'});

Map<String, dynamic> _$InsightViewToJson(InsightView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'campaignCreatorId': ?instance.campaignCreatorId,
      'postUrl': ?instance.postUrl,
      'views': ?instance.views,
      'likes': ?instance.likes,
      'comments': ?instance.comments,
      'shares': ?instance.shares,
      'saves': ?instance.saves,
      'engagementRate': ?instance.engagementRate,
      'source': ?_$InsightSourceEnumMap[instance.source_],
      'fetchedAt': ?instance.fetchedAt?.toIso8601String(),
    };

const _$InsightSourceEnumMap = {
  InsightSource.API: 'API',
  InsightSource.MANUAL: 'MANUAL',
  InsightSource.unknownDefaultOpenApi: 'unknown_default_open_api',
};
