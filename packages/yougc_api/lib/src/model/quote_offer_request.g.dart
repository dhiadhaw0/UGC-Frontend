// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quote_offer_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuoteOfferRequest _$QuoteOfferRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('QuoteOfferRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['price', 'deliveryDays']);
      final val = QuoteOfferRequest(
        price: $checkedConvert('price', (v) => v as num),
        deliveryDays: $checkedConvert(
          'deliveryDays',
          (v) => (v as num).toInt(),
        ),
        message: $checkedConvert('message', (v) => v as String?),
        validDays: $checkedConvert('validDays', (v) => (v as num?)?.toInt()),
      );
      return val;
    });

Map<String, dynamic> _$QuoteOfferRequestToJson(QuoteOfferRequest instance) =>
    <String, dynamic>{
      'price': instance.price,
      'deliveryDays': instance.deliveryDays,
      'message': ?instance.message,
      'validDays': ?instance.validDays,
    };
