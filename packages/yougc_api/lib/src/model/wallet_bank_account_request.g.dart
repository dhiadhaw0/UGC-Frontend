// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_bank_account_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WalletBankAccountRequest _$WalletBankAccountRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('WalletBankAccountRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['holderName', 'accountNumber']);
  final val = WalletBankAccountRequest(
    holderName: $checkedConvert('holderName', (v) => v as String),
    bankName: $checkedConvert('bankName', (v) => v as String?),
    accountNumber: $checkedConvert('accountNumber', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$WalletBankAccountRequestToJson(
  WalletBankAccountRequest instance,
) => <String, dynamic>{
  'holderName': instance.holderName,
  'bankName': ?instance.bankName,
  'accountNumber': instance.accountNumber,
};
