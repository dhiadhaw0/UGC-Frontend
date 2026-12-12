// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'withdrawal_reject_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WithdrawalRejectRequest _$WithdrawalRejectRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('WithdrawalRejectRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['reason']);
  final val = WithdrawalRejectRequest(
    reason: $checkedConvert('reason', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$WithdrawalRejectRequestToJson(
  WithdrawalRejectRequest instance,
) => <String, dynamic>{'reason': instance.reason};
