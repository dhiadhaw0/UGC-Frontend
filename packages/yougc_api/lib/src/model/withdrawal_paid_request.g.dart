// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'withdrawal_paid_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WithdrawalPaidRequest _$WithdrawalPaidRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('WithdrawalPaidRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['reference']);
  final val = WithdrawalPaidRequest(
    reference: $checkedConvert('reference', (v) => v as String),
    note: $checkedConvert('note', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$WithdrawalPaidRequestToJson(
  WithdrawalPaidRequest instance,
) => <String, dynamic>{'reference': instance.reference, 'note': ?instance.note};
