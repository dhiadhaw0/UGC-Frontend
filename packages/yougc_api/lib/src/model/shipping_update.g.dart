// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shipping_update.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShippingUpdate _$ShippingUpdateFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ShippingUpdate', json, ($checkedConvert) {
      final val = ShippingUpdate(
        address: $checkedConvert('address', (v) => v as String?),
        carrier: $checkedConvert('carrier', (v) => v as String?),
        trackingNumber: $checkedConvert('trackingNumber', (v) => v as String?),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$ShippingStatusEnumMap,
            v,
            unknownValue: ShippingStatus.unknownDefaultOpenApi,
          ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ShippingUpdateToJson(ShippingUpdate instance) =>
    <String, dynamic>{
      'address': ?instance.address,
      'carrier': ?instance.carrier,
      'trackingNumber': ?instance.trackingNumber,
      'status': ?_$ShippingStatusEnumMap[instance.status],
    };

const _$ShippingStatusEnumMap = {
  ShippingStatus.TO_SHIP: 'TO_SHIP',
  ShippingStatus.SHIPPED: 'SHIPPED',
  ShippingStatus.DELIVERED: 'DELIVERED',
  ShippingStatus.RECEIVED: 'RECEIVED',
  ShippingStatus.LOST: 'LOST',
  ShippingStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
