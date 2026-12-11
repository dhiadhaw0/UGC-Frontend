// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creator_insight_row.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreatorInsightRow _$CreatorInsightRowFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CreatorInsightRow', json, ($checkedConvert) {
      final val = CreatorInsightRow(
        rank: $checkedConvert('rank', (v) => (v as num?)?.toInt()),
        campaignCreatorId: $checkedConvert(
          'campaignCreatorId',
          (v) => v as String?,
        ),
        creatorId: $checkedConvert('creatorId', (v) => v as String?),
        displayName: $checkedConvert('displayName', (v) => v as String?),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$CreatorCampaignStatusEnumMap,
            v,
            unknownValue: CreatorCampaignStatus.unknownDefaultOpenApi,
          ),
        ),
        price: $checkedConvert('price', (v) => v as num?),
        views: $checkedConvert('views', (v) => (v as num?)?.toInt()),
        likes: $checkedConvert('likes', (v) => (v as num?)?.toInt()),
        comments: $checkedConvert('comments', (v) => (v as num?)?.toInt()),
        shares: $checkedConvert('shares', (v) => (v as num?)?.toInt()),
        saves: $checkedConvert('saves', (v) => (v as num?)?.toInt()),
        engagementRate: $checkedConvert('engagementRate', (v) => v as num?),
        cpm: $checkedConvert('cpm', (v) => v as num?),
        estimatedViews: $checkedConvert(
          'estimatedViews',
          (v) => (v as num?)?.toInt(),
        ),
        postUrl: $checkedConvert('postUrl', (v) => v as String?),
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

Map<String, dynamic> _$CreatorInsightRowToJson(CreatorInsightRow instance) =>
    <String, dynamic>{
      'rank': ?instance.rank,
      'campaignCreatorId': ?instance.campaignCreatorId,
      'creatorId': ?instance.creatorId,
      'displayName': ?instance.displayName,
      'status': ?_$CreatorCampaignStatusEnumMap[instance.status],
      'price': ?instance.price,
      'views': ?instance.views,
      'likes': ?instance.likes,
      'comments': ?instance.comments,
      'shares': ?instance.shares,
      'saves': ?instance.saves,
      'engagementRate': ?instance.engagementRate,
      'cpm': ?instance.cpm,
      'estimatedViews': ?instance.estimatedViews,
      'postUrl': ?instance.postUrl,
      'source': ?_$InsightSourceEnumMap[instance.source_],
      'fetchedAt': ?instance.fetchedAt?.toIso8601String(),
    };

const _$CreatorCampaignStatusEnumMap = {
  CreatorCampaignStatus.PENDING: 'PENDING',
  CreatorCampaignStatus.ACCEPTED: 'ACCEPTED',
  CreatorCampaignStatus.DECLINED: 'DECLINED',
  CreatorCampaignStatus.REPLACED: 'REPLACED',
  CreatorCampaignStatus.DELIVERED: 'DELIVERED',
  CreatorCampaignStatus.PAID: 'PAID',
  CreatorCampaignStatus.REMOVED: 'REMOVED',
  CreatorCampaignStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$InsightSourceEnumMap = {
  InsightSource.API: 'API',
  InsightSource.MANUAL: 'MANUAL',
  InsightSource.unknownDefaultOpenApi: 'unknown_default_open_api',
};
