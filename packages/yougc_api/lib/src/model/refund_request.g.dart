// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'refund_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RefundRequest _$RefundRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('RefundRequest', json, ($checkedConvert) {
      final val = RefundRequest(
        amount: $checkedConvert('amount', (v) => v as num?),
        reason: $checkedConvert('reason', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$RefundRequestToJson(RefundRequest instance) =>
    <String, dynamic>{'amount': ?instance.amount, 'reason': ?instance.reason};
