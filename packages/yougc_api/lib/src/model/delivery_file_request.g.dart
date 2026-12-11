// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery_file_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeliveryFileRequest _$DeliveryFileRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DeliveryFileRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['storageKey', 'fileType']);
      final val = DeliveryFileRequest(
        storageKey: $checkedConvert('storageKey', (v) => v as String),
        fileType: $checkedConvert(
          'fileType',
          (v) => $enumDecode(
            _$DeliverableTypeEnumMap,
            v,
            unknownValue: DeliverableType.unknownDefaultOpenApi,
          ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$DeliveryFileRequestToJson(
  DeliveryFileRequest instance,
) => <String, dynamic>{
  'storageKey': instance.storageKey,
  'fileType': _$DeliverableTypeEnumMap[instance.fileType]!,
};

const _$DeliverableTypeEnumMap = {
  DeliverableType.DRAFT: 'DRAFT',
  DeliverableType.FINAL: 'FINAL',
  DeliverableType.RAW: 'RAW',
  DeliverableType.unknownDefaultOpenApi: 'unknown_default_open_api',
};
