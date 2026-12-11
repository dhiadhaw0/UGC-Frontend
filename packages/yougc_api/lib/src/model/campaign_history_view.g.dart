// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaign_history_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CampaignHistoryView _$CampaignHistoryViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CampaignHistoryView', json, ($checkedConvert) {
      final val = CampaignHistoryView(
        from: $checkedConvert(
          'from',
          (v) => $enumDecodeNullable(
            _$CampaignStatusEnumMap,
            v,
            unknownValue: CampaignStatus.unknownDefaultOpenApi,
          ),
        ),
        to: $checkedConvert(
          'to',
          (v) => $enumDecodeNullable(
            _$CampaignStatusEnumMap,
            v,
            unknownValue: CampaignStatus.unknownDefaultOpenApi,
          ),
        ),
        changedBy: $checkedConvert('changedBy', (v) => v as String?),
        reason: $checkedConvert('reason', (v) => v as String?),
        changedAt: $checkedConvert(
          'changedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$CampaignHistoryViewToJson(
  CampaignHistoryView instance,
) => <String, dynamic>{
  'from': ?_$CampaignStatusEnumMap[instance.from],
  'to': ?_$CampaignStatusEnumMap[instance.to],
  'changedBy': ?instance.changedBy,
  'reason': ?instance.reason,
  'changedAt': ?instance.changedAt?.toIso8601String(),
};

const _$CampaignStatusEnumMap = {
  CampaignStatus.SETUP: 'SETUP',
  CampaignStatus.MATCHING: 'MATCHING',
  CampaignStatus.ACTIVE: 'ACTIVE',
  CampaignStatus.REVIEWING: 'REVIEWING',
  CampaignStatus.COMPLETED: 'COMPLETED',
  CampaignStatus.CANCELLED: 'CANCELLED',
  CampaignStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
