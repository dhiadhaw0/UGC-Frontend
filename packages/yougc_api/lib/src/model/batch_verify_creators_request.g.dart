// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'batch_verify_creators_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BatchVerifyCreatorsRequest _$BatchVerifyCreatorsRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('BatchVerifyCreatorsRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['creatorIds', 'decision']);
  final val = BatchVerifyCreatorsRequest(
    creatorIds: $checkedConvert(
      'creatorIds',
      (v) => (v as List<dynamic>).map((e) => e as String).toList(),
    ),
    decision: $checkedConvert(
      'decision',
      (v) => $enumDecode(
        _$VerificationStatusEnumMap,
        v,
        unknownValue: VerificationStatus.unknownDefaultOpenApi,
      ),
    ),
    reason: $checkedConvert('reason', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$BatchVerifyCreatorsRequestToJson(
  BatchVerifyCreatorsRequest instance,
) => <String, dynamic>{
  'creatorIds': instance.creatorIds,
  'decision': _$VerificationStatusEnumMap[instance.decision]!,
  'reason': ?instance.reason,
};

const _$VerificationStatusEnumMap = {
  VerificationStatus.PENDING: 'PENDING',
  VerificationStatus.VERIFIED: 'VERIFIED',
  VerificationStatus.REJECTED: 'REJECTED',
  VerificationStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
