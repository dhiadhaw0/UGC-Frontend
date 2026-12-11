// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_creator_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerifyCreatorRequest _$VerifyCreatorRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('VerifyCreatorRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['decision']);
  final val = VerifyCreatorRequest(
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

Map<String, dynamic> _$VerifyCreatorRequestToJson(
  VerifyCreatorRequest instance,
) => <String, dynamic>{
  'decision': _$VerificationStatusEnumMap[instance.decision]!,
  'reason': ?instance.reason,
};

const _$VerificationStatusEnumMap = {
  VerificationStatus.PENDING: 'PENDING',
  VerificationStatus.VERIFIED: 'VERIFIED',
  VerificationStatus.REJECTED: 'REJECTED',
  VerificationStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
