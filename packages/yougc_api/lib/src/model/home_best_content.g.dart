// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_best_content.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HomeBestContent _$HomeBestContentFromJson(Map<String, dynamic> json) =>
    $checkedCreate('HomeBestContent', json, ($checkedConvert) {
      final val = HomeBestContent(
        campaignId: $checkedConvert('campaignId', (v) => v as String?),
        campaignName: $checkedConvert('campaignName', (v) => v as String?),
        campaignCreatorId: $checkedConvert(
          'campaignCreatorId',
          (v) => v as String?,
        ),
        creatorName: $checkedConvert('creatorName', (v) => v as String?),
        views: $checkedConvert('views', (v) => (v as num?)?.toInt()),
        engagementRate: $checkedConvert('engagementRate', (v) => v as num?),
        postUrl: $checkedConvert('postUrl', (v) => v as String?),
        thumbnailUrl: $checkedConvert('thumbnailUrl', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$HomeBestContentToJson(HomeBestContent instance) =>
    <String, dynamic>{
      'campaignId': ?instance.campaignId,
      'campaignName': ?instance.campaignName,
      'campaignCreatorId': ?instance.campaignCreatorId,
      'creatorName': ?instance.creatorName,
      'views': ?instance.views,
      'engagementRate': ?instance.engagementRate,
      'postUrl': ?instance.postUrl,
      'thumbnailUrl': ?instance.thumbnailUrl,
    };
