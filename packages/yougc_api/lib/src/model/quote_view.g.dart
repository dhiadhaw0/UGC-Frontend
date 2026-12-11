// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quote_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuoteView _$QuoteViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('QuoteView', json, ($checkedConvert) {
      final val = QuoteView(
        id: $checkedConvert('id', (v) => v as String?),
        brandId: $checkedConvert('brandId', (v) => v as String?),
        brandName: $checkedConvert('brandName', (v) => v as String?),
        creator: $checkedConvert(
          'creator',
          (v) => v == null
              ? null
              : MarketplaceCreatorView.fromJson(v as Map<String, dynamic>),
        ),
        title: $checkedConvert('title', (v) => v as String?),
        description: $checkedConvert('description', (v) => v as String?),
        budgetHint: $checkedConvert('budgetHint', (v) => v as num?),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$QuoteStatusEnumMap,
            v,
            unknownValue: QuoteStatus.unknownDefaultOpenApi,
          ),
        ),
        price: $checkedConvert('price', (v) => v as num?),
        currency: $checkedConvert('currency', (v) => v as String?),
        deliveryDays: $checkedConvert(
          'deliveryDays',
          (v) => (v as num?)?.toInt(),
        ),
        offerMessage: $checkedConvert('offerMessage', (v) => v as String?),
        offerExpiresAt: $checkedConvert(
          'offerExpiresAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        bookingId: $checkedConvert('bookingId', (v) => v as String?),
        conversationId: $checkedConvert('conversationId', (v) => v as String?),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$QuoteViewToJson(QuoteView instance) => <String, dynamic>{
  'id': ?instance.id,
  'brandId': ?instance.brandId,
  'brandName': ?instance.brandName,
  'creator': ?instance.creator?.toJson(),
  'title': ?instance.title,
  'description': ?instance.description,
  'budgetHint': ?instance.budgetHint,
  'status': ?_$QuoteStatusEnumMap[instance.status],
  'price': ?instance.price,
  'currency': ?instance.currency,
  'deliveryDays': ?instance.deliveryDays,
  'offerMessage': ?instance.offerMessage,
  'offerExpiresAt': ?instance.offerExpiresAt?.toIso8601String(),
  'bookingId': ?instance.bookingId,
  'conversationId': ?instance.conversationId,
  'createdAt': ?instance.createdAt?.toIso8601String(),
};

const _$QuoteStatusEnumMap = {
  QuoteStatus.REQUESTED: 'REQUESTED',
  QuoteStatus.OFFERED: 'OFFERED',
  QuoteStatus.ACCEPTED: 'ACCEPTED',
  QuoteStatus.DECLINED: 'DECLINED',
  QuoteStatus.WITHDRAWN: 'WITHDRAWN',
  QuoteStatus.EXPIRED: 'EXPIRED',
  QuoteStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
