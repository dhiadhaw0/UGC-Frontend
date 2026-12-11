// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'refund_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RefundView _$RefundViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('RefundView', json, ($checkedConvert) {
      final val = RefundView(
        id: $checkedConvert('id', (v) => v as String?),
        amount: $checkedConvert('amount', (v) => v as num?),
        currency: $checkedConvert('currency', (v) => v as String?),
        reason: $checkedConvert('reason', (v) => v as String?),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$RefundStatusEnumMap,
            v,
            unknownValue: RefundStatus.unknownDefaultOpenApi,
          ),
        ),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$RefundViewToJson(RefundView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'amount': ?instance.amount,
      'currency': ?instance.currency,
      'reason': ?instance.reason,
      'status': ?_$RefundStatusEnumMap[instance.status],
      'createdAt': ?instance.createdAt?.toIso8601String(),
    };

const _$RefundStatusEnumMap = {
  RefundStatus.PENDING: 'PENDING',
  RefundStatus.SUCCEEDED: 'SUCCEEDED',
  RefundStatus.FAILED: 'FAILED',
  RefundStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
