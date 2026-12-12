// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_pay_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubscriptionPayView _$SubscriptionPayViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SubscriptionPayView', json, ($checkedConvert) {
      final val = SubscriptionPayView(
        subscriptionId: $checkedConvert('subscriptionId', (v) => v as String?),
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

Map<String, dynamic> _$SubscriptionPayViewToJson(
  SubscriptionPayView instance,
) => <String, dynamic>{
  'subscriptionId': ?instance.subscriptionId,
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
