// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_gig_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderGigRequest _$OrderGigRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('OrderGigRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['packageId']);
      final val = OrderGigRequest(
        packageId: $checkedConvert('packageId', (v) => v as String),
        requirements: $checkedConvert('requirements', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$OrderGigRequestToJson(OrderGigRequest instance) =>
    <String, dynamic>{
      'packageId': instance.packageId,
      'requirements': ?instance.requirements,
    };
