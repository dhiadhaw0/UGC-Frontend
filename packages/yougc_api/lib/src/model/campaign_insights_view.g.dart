// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaign_insights_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CampaignInsightsView _$CampaignInsightsViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('CampaignInsightsView', json, ($checkedConvert) {
  final val = CampaignInsightsView(
    campaignId: $checkedConvert('campaignId', (v) => v as String?),
    campaignName: $checkedConvert('campaignName', (v) => v as String?),
    creatorsTotal: $checkedConvert(
      'creatorsTotal',
      (v) => (v as num?)?.toInt(),
    ),
    creatorsReporting: $checkedConvert(
      'creatorsReporting',
      (v) => (v as num?)?.toInt(),
    ),
    views: $checkedConvert('views', (v) => (v as num?)?.toInt()),
    likes: $checkedConvert('likes', (v) => (v as num?)?.toInt()),
    comments: $checkedConvert('comments', (v) => (v as num?)?.toInt()),
    shares: $checkedConvert('shares', (v) => (v as num?)?.toInt()),
    saves: $checkedConvert('saves', (v) => (v as num?)?.toInt()),
    engagementRate: $checkedConvert('engagementRate', (v) => v as num?),
    reportedSpend: $checkedConvert('reportedSpend', (v) => v as num?),
    cpm: $checkedConvert('cpm', (v) => v as num?),
    benchmarkCpm: $checkedConvert('benchmarkCpm', (v) => v as num?),
    estimatedMediaValue: $checkedConvert(
      'estimatedMediaValue',
      (v) => v as num?,
    ),
    roi: $checkedConvert('roi', (v) => v as num?),
    targetReach: $checkedConvert('targetReach', (v) => (v as num?)?.toInt()),
    reachAchievedPercent: $checkedConvert(
      'reachAchievedPercent',
      (v) => v as num?,
    ),
    ranking: $checkedConvert(
      'ranking',
      (v) => (v as List<dynamic>?)
          ?.map((e) => CreatorInsightRow.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$CampaignInsightsViewToJson(
  CampaignInsightsView instance,
) => <String, dynamic>{
  'campaignId': ?instance.campaignId,
  'campaignName': ?instance.campaignName,
  'creatorsTotal': ?instance.creatorsTotal,
  'creatorsReporting': ?instance.creatorsReporting,
  'views': ?instance.views,
  'likes': ?instance.likes,
  'comments': ?instance.comments,
  'shares': ?instance.shares,
  'saves': ?instance.saves,
  'engagementRate': ?instance.engagementRate,
  'reportedSpend': ?instance.reportedSpend,
  'cpm': ?instance.cpm,
  'benchmarkCpm': ?instance.benchmarkCpm,
  'estimatedMediaValue': ?instance.estimatedMediaValue,
  'roi': ?instance.roi,
  'targetReach': ?instance.targetReach,
  'reachAchievedPercent': ?instance.reachAchievedPercent,
  'ranking': ?instance.ranking?.map((e) => e.toJson()).toList(),
};
