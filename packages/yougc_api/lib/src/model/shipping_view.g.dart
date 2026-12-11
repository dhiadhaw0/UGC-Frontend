// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shipping_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShippingView _$ShippingViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ShippingView', json, ($checkedConvert) {
      final val = ShippingView(
        campaignCreatorId: $checkedConvert(
          'campaignCreatorId',
          (v) => v as String?,
        ),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$ShippingStatusEnumMap,
            v,
            unknownValue: ShippingStatus.unknownDefaultOpenApi,
          ),
        ),
        address: $checkedConvert('address', (v) => v as String?),
        carrier: $checkedConvert('carrier', (v) => v as String?),
        trackingNumber: $checkedConvert('trackingNumber', (v) => v as String?),
        shippedAt: $checkedConvert(
          'shippedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        receivedAt: $checkedConvert(
          'receivedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ShippingViewToJson(ShippingView instance) =>
    <String, dynamic>{
      'campaignCreatorId': ?instance.campaignCreatorId,
      'status': ?_$ShippingStatusEnumMap[instance.status],
      'address': ?instance.address,
      'carrier': ?instance.carrier,
      'trackingNumber': ?instance.trackingNumber,
      'shippedAt': ?instance.shippedAt?.toIso8601String(),
      'receivedAt': ?instance.receivedAt?.toIso8601String(),
    };

const _$ShippingStatusEnumMap = {
  ShippingStatus.TO_SHIP: 'TO_SHIP',
  ShippingStatus.SHIPPED: 'SHIPPED',
  ShippingStatus.DELIVERED: 'DELIVERED',
  ShippingStatus.RECEIVED: 'RECEIVED',
  ShippingStatus.LOST: 'LOST',
  ShippingStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
