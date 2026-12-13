// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'batch_verify_creators_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BatchVerifyCreatorsResult _$BatchVerifyCreatorsResultFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('BatchVerifyCreatorsResult', json, ($checkedConvert) {
  final val = BatchVerifyCreatorsResult(
    succeeded: $checkedConvert('succeeded', (v) => (v as num?)?.toInt()),
    failed: $checkedConvert('failed', (v) => (v as num?)?.toInt()),
    results: $checkedConvert(
      'results',
      (v) => (v as List<dynamic>?)
          ?.map((e) => BatchVerifyOutcome.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$BatchVerifyCreatorsResultToJson(
  BatchVerifyCreatorsResult instance,
) => <String, dynamic>{
  'succeeded': ?instance.succeeded,
  'failed': ?instance.failed,
  'results': ?instance.results?.map((e) => e.toJson()).toList(),
};
