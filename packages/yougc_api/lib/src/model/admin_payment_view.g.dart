// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_payment_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminPaymentView _$AdminPaymentViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminPaymentView', json, ($checkedConvert) {
      final val = AdminPaymentView(
        id: $checkedConvert('id', (v) => v as String?),
        bookingId: $checkedConvert('bookingId', (v) => v as String?),
        brandId: $checkedConvert('brandId', (v) => v as String?),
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
      );
      return val;
    });

Map<String, dynamic> _$AdminPaymentViewToJson(AdminPaymentView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'bookingId': ?instance.bookingId,
      'brandId': ?instance.brandId,
      'amount': ?instance.amount,
      'platformFee': ?instance.platformFee,
      'currency': ?instance.currency,
      'status': ?_$PaymentStatusEnumMap[instance.status],
      'paidAt': ?instance.paidAt?.toIso8601String(),
      'escrowBalance': ?instance.escrowBalance,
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
