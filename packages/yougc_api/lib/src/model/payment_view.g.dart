// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaymentView _$PaymentViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PaymentView', json, ($checkedConvert) {
      final val = PaymentView(
        id: $checkedConvert('id', (v) => v as String?),
        bookingId: $checkedConvert('bookingId', (v) => v as String?),
        amount: $checkedConvert('amount', (v) => v as num?),
        platformFee: $checkedConvert('platformFee', (v) => v as num?),
        currency: $checkedConvert('currency', (v) => v as String?),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$PaymentStatusEnumMap,
            v,
            unknownValue: PaymentStatus.unknownDefaultOpenApi,
          ),
        ),
        paidAt: $checkedConvert(
          'paidAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        escrowBalance: $checkedConvert('escrowBalance', (v) => v as num?),
        splits: $checkedConvert(
          'splits',
          (v) => (v as List<dynamic>?)
              ?.map((e) => SplitView.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        refunds: $checkedConvert(
          'refunds',
          (v) => (v as List<dynamic>?)
              ?.map((e) => RefundView.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$PaymentViewToJson(PaymentView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'bookingId': ?instance.bookingId,
      'amount': ?instance.amount,
      'platformFee': ?instance.platformFee,
      'currency': ?instance.currency,
      'status': ?_$PaymentStatusEnumMap[instance.status],
      'paidAt': ?instance.paidAt?.toIso8601String(),
      'escrowBalance': ?instance.escrowBalance,
      'splits': ?instance.splits?.map((e) => e.toJson()).toList(),
      'refunds': ?instance.refunds?.map((e) => e.toJson()).toList(),
    };

const _$PaymentStatusEnumMap = {
  PaymentStatus.PENDING: 'PENDING',
  PaymentStatus.ESCROWED: 'ESCROWED',
  PaymentStatus.PARTIALLY_RELEASED: 'PARTIALLY_RELEASED',
  PaymentStatus.RELEASED: 'RELEASED',
  PaymentStatus.REFUNDED: 'REFUNDED',
  PaymentStatus.FAILED: 'FAILED',
  PaymentStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
