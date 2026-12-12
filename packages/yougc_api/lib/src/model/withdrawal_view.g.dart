// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'withdrawal_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WithdrawalView _$WithdrawalViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('WithdrawalView', json, ($checkedConvert) {
      final val = WithdrawalView(
        id: $checkedConvert('id', (v) => v as String?),
        creatorId: $checkedConvert('creatorId', (v) => v as String?),
        creatorName: $checkedConvert('creatorName', (v) => v as String?),
        amount: $checkedConvert('amount', (v) => v as num?),
        currency: $checkedConvert('currency', (v) => v as String?),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$WithdrawalStatusEnumMap,
            v,
            unknownValue: WithdrawalStatus.unknownDefaultOpenApi,
          ),
        ),
        holderName: $checkedConvert('holderName', (v) => v as String?),
        bankName: $checkedConvert('bankName', (v) => v as String?),
        accountLast4: $checkedConvert('accountLast4', (v) => v as String?),
        accountNumber: $checkedConvert('accountNumber', (v) => v as String?),
        reference: $checkedConvert('reference', (v) => v as String?),
        adminNote: $checkedConvert('adminNote', (v) => v as String?),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        decidedAt: $checkedConvert(
          'decidedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$WithdrawalViewToJson(WithdrawalView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'creatorId': ?instance.creatorId,
      'creatorName': ?instance.creatorName,
      'amount': ?instance.amount,
      'currency': ?instance.currency,
      'status': ?_$WithdrawalStatusEnumMap[instance.status],
      'holderName': ?instance.holderName,
      'bankName': ?instance.bankName,
      'accountLast4': ?instance.accountLast4,
      'accountNumber': ?instance.accountNumber,
      'reference': ?instance.reference,
      'adminNote': ?instance.adminNote,
      'createdAt': ?instance.createdAt?.toIso8601String(),
      'decidedAt': ?instance.decidedAt?.toIso8601String(),
    };

const _$WithdrawalStatusEnumMap = {
  WithdrawalStatus.REQUESTED: 'REQUESTED',
  WithdrawalStatus.PAID: 'PAID',
  WithdrawalStatus.REJECTED: 'REJECTED',
  WithdrawalStatus.CANCELLED: 'CANCELLED',
  WithdrawalStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
