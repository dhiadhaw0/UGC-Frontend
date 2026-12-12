// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_bank_account_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WalletBankAccountView _$WalletBankAccountViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('WalletBankAccountView', json, ($checkedConvert) {
  final val = WalletBankAccountView(
    holderName: $checkedConvert('holderName', (v) => v as String?),
    bankName: $checkedConvert('bankName', (v) => v as String?),
    accountLast4: $checkedConvert('accountLast4', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$WalletBankAccountViewToJson(
  WalletBankAccountView instance,
) => <String, dynamic>{
  'holderName': ?instance.holderName,
  'bankName': ?instance.bankName,
  'accountLast4': ?instance.accountLast4,
};
