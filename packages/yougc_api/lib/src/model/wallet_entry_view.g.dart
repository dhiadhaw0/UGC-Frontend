// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_entry_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WalletEntryView _$WalletEntryViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('WalletEntryView', json, ($checkedConvert) {
      final val = WalletEntryView(
        id: $checkedConvert('id', (v) => v as String?),
        kind: $checkedConvert(
          'kind',
          (v) => $enumDecodeNullable(
            _$WalletEntryKindEnumMap,
            v,
            unknownValue: WalletEntryKind.unknownDefaultOpenApi,
          ),
        ),
        amount: $checkedConvert('amount', (v) => v as num?),
        currency: $checkedConvert('currency', (v) => v as String?),
        description: $checkedConvert('description', (v) => v as String?),
        withdrawalId: $checkedConvert('withdrawalId', (v) => v as String?),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$WalletEntryViewToJson(WalletEntryView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'kind': ?_$WalletEntryKindEnumMap[instance.kind],
      'amount': ?instance.amount,
      'currency': ?instance.currency,
      'description': ?instance.description,
      'withdrawalId': ?instance.withdrawalId,
      'createdAt': ?instance.createdAt?.toIso8601String(),
    };

const _$WalletEntryKindEnumMap = {
  WalletEntryKind.CREDIT_RELEASE: 'CREDIT_RELEASE',
  WalletEntryKind.WITHDRAWAL_HOLD: 'WITHDRAWAL_HOLD',
  WalletEntryKind.WITHDRAWAL_RETURN: 'WITHDRAWAL_RETURN',
  WalletEntryKind.unknownDefaultOpenApi: 'unknown_default_open_api',
};
