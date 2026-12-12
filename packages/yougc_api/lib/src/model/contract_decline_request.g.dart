// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contract_decline_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContractDeclineRequest _$ContractDeclineRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ContractDeclineRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['reason']);
  final val = ContractDeclineRequest(
    reason: $checkedConvert('reason', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$ContractDeclineRequestToJson(
  ContractDeclineRequest instance,
) => <String, dynamic>{'reason': instance.reason};
