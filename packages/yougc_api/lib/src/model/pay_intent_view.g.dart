// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pay_intent_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PayIntentView _$PayIntentViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PayIntentView', json, ($checkedConvert) {
      final val = PayIntentView(
        paymentId: $checkedConvert('paymentId', (v) => v as String?),
        paymentIntentId: $checkedConvert(
          'paymentIntentId',
          (v) => v as String?,
        ),
        clientSecret: $checkedConvert('clientSecret', (v) => v as String?),
        amount: $checkedConvert('amount', (v) => v as num?),
        currency: $checkedConvert('currency', (v) => v as String?),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$PaymentStatusEnumMap,
            v,
            unknownValue: PaymentStatus.unknownDefaultOpenApi,
          ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$PayIntentViewToJson(PayIntentView instance) =>
    <String, dynamic>{
      'paymentId': ?instance.paymentId,
      'paymentIntentId': ?instance.paymentIntentId,
      'clientSecret': ?instance.clientSecret,
      'amount': ?instance.amount,
      'currency': ?instance.currency,
      'status': ?_$PaymentStatusEnumMap[instance.status],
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
