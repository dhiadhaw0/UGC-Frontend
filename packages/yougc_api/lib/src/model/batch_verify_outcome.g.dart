// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'batch_verify_outcome.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BatchVerifyOutcome _$BatchVerifyOutcomeFromJson(Map<String, dynamic> json) =>
    $checkedCreate('BatchVerifyOutcome', json, ($checkedConvert) {
      final val = BatchVerifyOutcome(
        creatorId: $checkedConvert('creatorId', (v) => v as String?),
        ok: $checkedConvert('ok', (v) => v as bool?),
        code: $checkedConvert('code', (v) => v as String?),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$VerificationStatusEnumMap,
            v,
            unknownValue: VerificationStatus.unknownDefaultOpenApi,
          ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$BatchVerifyOutcomeToJson(BatchVerifyOutcome instance) =>
    <String, dynamic>{
      'creatorId': ?instance.creatorId,
      'ok': ?instance.ok,
      'code': ?instance.code,
      'status': ?_$VerificationStatusEnumMap[instance.status],
    };

const _$VerificationStatusEnumMap = {
  VerificationStatus.PENDING: 'PENDING',
  VerificationStatus.VERIFIED: 'VERIFIED',
  VerificationStatus.REJECTED: 'REJECTED',
  VerificationStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
