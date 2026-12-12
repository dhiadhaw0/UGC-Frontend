// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_balance.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WalletBalance _$WalletBalanceFromJson(Map<String, dynamic> json) =>
    $checkedCreate('WalletBalance', json, ($checkedConvert) {
      final val = WalletBalance(
        currency: $checkedConvert('currency', (v) => v as String?),
        available: $checkedConvert('available', (v) => v as num?),
        pending: $checkedConvert('pending', (v) => v as num?),
      );
      return val;
    });

Map<String, dynamic> _$WalletBalanceToJson(WalletBalance instance) =>
    <String, dynamic>{
      'currency': ?instance.currency,
      'available': ?instance.available,
      'pending': ?instance.pending,
    };
