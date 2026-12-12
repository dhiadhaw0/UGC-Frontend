// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gratuity_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GratuityView _$GratuityViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('GratuityView', json, ($checkedConvert) {
      final val = GratuityView(
        id: $checkedConvert('id', (v) => v as String?),
        bookingId: $checkedConvert('bookingId', (v) => v as String?),
        creatorId: $checkedConvert('creatorId', (v) => v as String?),
        creatorName: $checkedConvert('creatorName', (v) => v as String?),
        kind: $checkedConvert(
          'kind',
          (v) => $enumDecodeNullable(
            _$GratuityKindEnumMap,
            v,
            unknownValue: GratuityKind.unknownDefaultOpenApi,
          ),
        ),
        amount: $checkedConvert('amount', (v) => v as num?),
        currency: $checkedConvert('currency', (v) => v as String?),
        message: $checkedConvert('message', (v) => v as String?),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$GratuityStatusEnumMap,
            v,
            unknownValue: GratuityStatus.unknownDefaultOpenApi,
          ),
        ),
        paidAt: $checkedConvert(
          'paidAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$GratuityViewToJson(GratuityView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'bookingId': ?instance.bookingId,
      'creatorId': ?instance.creatorId,
      'creatorName': ?instance.creatorName,
      'kind': ?_$GratuityKindEnumMap[instance.kind],
      'amount': ?instance.amount,
      'currency': ?instance.currency,
      'message': ?instance.message,
      'status': ?_$GratuityStatusEnumMap[instance.status],
      'paidAt': ?instance.paidAt?.toIso8601String(),
      'createdAt': ?instance.createdAt?.toIso8601String(),
    };

const _$GratuityKindEnumMap = {
  GratuityKind.TIP: 'TIP',
  GratuityKind.BONUS: 'BONUS',
  GratuityKind.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$GratuityStatusEnumMap = {
  GratuityStatus.PENDING: 'PENDING',
  GratuityStatus.PAID: 'PAID',
  GratuityStatus.FAILED: 'FAILED',
  GratuityStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
