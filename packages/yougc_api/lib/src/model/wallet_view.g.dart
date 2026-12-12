// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WalletView _$WalletViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('WalletView', json, ($checkedConvert) {
      final val = WalletView(
        payoutMode: $checkedConvert(
          'payoutMode',
          (v) => $enumDecodeNullable(
            _$PayoutModeEnumMap,
            v,
            unknownValue: PayoutMode.unknownDefaultOpenApi,
          ),
        ),
        stripeReady: $checkedConvert('stripeReady', (v) => v as bool?),
        minWithdrawal: $checkedConvert('minWithdrawal', (v) => v as num?),
        balances: $checkedConvert(
          'balances',
          (v) => (v as List<dynamic>?)
              ?.map((e) => WalletBalance.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        bankAccount: $checkedConvert(
          'bankAccount',
          (v) => v == null
              ? null
              : WalletBankAccountView.fromJson(v as Map<String, dynamic>),
        ),
        openWithdrawal: $checkedConvert(
          'openWithdrawal',
          (v) => v == null
              ? null
              : WithdrawalView.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$WalletViewToJson(WalletView instance) =>
    <String, dynamic>{
      'payoutMode': ?_$PayoutModeEnumMap[instance.payoutMode],
      'stripeReady': ?instance.stripeReady,
      'minWithdrawal': ?instance.minWithdrawal,
      'balances': ?instance.balances?.map((e) => e.toJson()).toList(),
      'bankAccount': ?instance.bankAccount?.toJson(),
      'openWithdrawal': ?instance.openWithdrawal?.toJson(),
    };

const _$PayoutModeEnumMap = {
  PayoutMode.STRIPE: 'STRIPE',
  PayoutMode.WALLET: 'WALLET',
  PayoutMode.unknownDefaultOpenApi: 'unknown_default_open_api',
};
