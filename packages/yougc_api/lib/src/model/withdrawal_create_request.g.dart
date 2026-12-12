// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'withdrawal_create_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WithdrawalCreateRequest _$WithdrawalCreateRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('WithdrawalCreateRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['amount']);
  final val = WithdrawalCreateRequest(
    amount: $checkedConvert('amount', (v) => v as num),
    currency: $checkedConvert('currency', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$WithdrawalCreateRequestToJson(
  WithdrawalCreateRequest instance,
) => <String, dynamic>{
  'amount': instance.amount,
  'currency': ?instance.currency,
};
