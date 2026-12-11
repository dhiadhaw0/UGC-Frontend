// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ugc_deliverable_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UgcDeliverableRequest _$UgcDeliverableRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('UgcDeliverableRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['storageKey', 'type']);
  final val = UgcDeliverableRequest(
    storageKey: $checkedConvert('storageKey', (v) => v as String),
    type: $checkedConvert(
      'type',
      (v) => $enumDecode(
        _$DeliverableTypeEnumMap,
        v,
        unknownValue: DeliverableType.unknownDefaultOpenApi,
      ),
    ),
  );
  return val;
});

Map<String, dynamic> _$UgcDeliverableRequestToJson(
  UgcDeliverableRequest instance,
) => <String, dynamic>{
  'storageKey': instance.storageKey,
  'type': _$DeliverableTypeEnumMap[instance.type]!,
};

const _$DeliverableTypeEnumMap = {
  DeliverableType.DRAFT: 'DRAFT',
  DeliverableType.FINAL: 'FINAL',
  DeliverableType.RAW: 'RAW',
  DeliverableType.unknownDefaultOpenApi: 'unknown_default_open_api',
};
