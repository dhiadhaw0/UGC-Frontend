// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resolve_dispute_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResolveDisputeRequest _$ResolveDisputeRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ResolveDisputeRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['decision', 'resolution']);
  final val = ResolveDisputeRequest(
    decision: $checkedConvert(
      'decision',
      (v) => $enumDecode(
        _$DisputeDecisionEnumMap,
        v,
        unknownValue: DisputeDecision.unknownDefaultOpenApi,
      ),
    ),
    resolution: $checkedConvert('resolution', (v) => v as String),
    brandSharePercent: $checkedConvert('brandSharePercent', (v) => v as num?),
  );
  return val;
});

Map<String, dynamic> _$ResolveDisputeRequestToJson(
  ResolveDisputeRequest instance,
) => <String, dynamic>{
  'decision': _$DisputeDecisionEnumMap[instance.decision]!,
  'resolution': instance.resolution,
  'brandSharePercent': ?instance.brandSharePercent,
};

const _$DisputeDecisionEnumMap = {
  DisputeDecision.BRAND: 'BRAND',
  DisputeDecision.CREATOR: 'CREATOR',
  DisputeDecision.SPLIT: 'SPLIT',
  DisputeDecision.unknownDefaultOpenApi: 'unknown_default_open_api',
};
