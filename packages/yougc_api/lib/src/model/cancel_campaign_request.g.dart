// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cancel_campaign_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CancelCampaignRequest _$CancelCampaignRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('CancelCampaignRequest', json, ($checkedConvert) {
  final val = CancelCampaignRequest(
    reason: $checkedConvert('reason', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$CancelCampaignRequestToJson(
  CancelCampaignRequest instance,
) => <String, dynamic>{'reason': ?instance.reason};
