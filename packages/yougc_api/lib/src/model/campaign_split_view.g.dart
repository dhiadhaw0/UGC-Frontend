// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaign_split_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CampaignSplitView _$CampaignSplitViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CampaignSplitView', json, ($checkedConvert) {
      final val = CampaignSplitView(
        id: $checkedConvert('id', (v) => v as String?),
        campaignCreatorId: $checkedConvert(
          'campaignCreatorId',
          (v) => v as String?,
        ),
        creatorId: $checkedConvert('creatorId', (v) => v as String?),
        amount: $checkedConvert('amount', (v) => v as num?),
        platformFee: $checkedConvert('platformFee', (v) => v as num?),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$SplitStatusEnumMap,
            v,
            unknownValue: SplitStatus.unknownDefaultOpenApi,
          ),
        ),
        releasedAt: $checkedConvert(
          'releasedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$CampaignSplitViewToJson(CampaignSplitView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'campaignCreatorId': ?instance.campaignCreatorId,
      'creatorId': ?instance.creatorId,
      'amount': ?instance.amount,
      'platformFee': ?instance.platformFee,
      'status': ?_$SplitStatusEnumMap[instance.status],
      'releasedAt': ?instance.releasedAt?.toIso8601String(),
    };

const _$SplitStatusEnumMap = {
  SplitStatus.PENDING: 'PENDING',
  SplitStatus.RELEASED: 'RELEASED',
  SplitStatus.REFUNDED: 'REFUNDED',
  SplitStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
