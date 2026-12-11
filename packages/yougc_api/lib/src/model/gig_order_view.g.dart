// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gig_order_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GigOrderView _$GigOrderViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('GigOrderView', json, ($checkedConvert) {
      final val = GigOrderView(
        id: $checkedConvert('id', (v) => v as String?),
        gigId: $checkedConvert('gigId', (v) => v as String?),
        packageId: $checkedConvert('packageId', (v) => v as String?),
        bookingId: $checkedConvert('bookingId', (v) => v as String?),
        price: $checkedConvert('price', (v) => v as num?),
        currency: $checkedConvert('currency', (v) => v as String?),
        deliveryDays: $checkedConvert(
          'deliveryDays',
          (v) => (v as num?)?.toInt(),
        ),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$GigOrderViewToJson(GigOrderView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'gigId': ?instance.gigId,
      'packageId': ?instance.packageId,
      'bookingId': ?instance.bookingId,
      'price': ?instance.price,
      'currency': ?instance.currency,
      'deliveryDays': ?instance.deliveryDays,
      'createdAt': ?instance.createdAt?.toIso8601String(),
    };
