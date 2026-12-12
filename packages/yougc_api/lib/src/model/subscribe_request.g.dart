// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscribe_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubscribeRequest _$SubscribeRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SubscribeRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['planId']);
      final val = SubscribeRequest(
        planId: $checkedConvert('planId', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$SubscribeRequestToJson(SubscribeRequest instance) =>
    <String, dynamic>{'planId': instance.planId};
