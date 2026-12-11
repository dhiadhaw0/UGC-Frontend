// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery_file_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeliveryFileView _$DeliveryFileViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DeliveryFileView', json, ($checkedConvert) {
      final val = DeliveryFileView(
        id: $checkedConvert('id', (v) => v as String?),
        fileUrl: $checkedConvert('fileUrl', (v) => v as String?),
        fileType: $checkedConvert(
          'fileType',
          (v) => $enumDecodeNullable(
            _$DeliverableTypeEnumMap,
            v,
            unknownValue: DeliverableType.unknownDefaultOpenApi,
          ),
        ),
        mediaType: $checkedConvert(
          'mediaType',
          (v) => $enumDecodeNullable(
            _$MediaTypeEnumMap,
            v,
            unknownValue: MediaType.unknownDefaultOpenApi,
          ),
        ),
        sizeBytes: $checkedConvert('sizeBytes', (v) => (v as num?)?.toInt()),
        uploadedAt: $checkedConvert(
          'uploadedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        scanStatus: $checkedConvert(
          'scanStatus',
          (v) => $enumDecodeNullable(
            _$FileScanStatusEnumMap,
            v,
            unknownValue: FileScanStatus.unknownDefaultOpenApi,
          ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$DeliveryFileViewToJson(DeliveryFileView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'fileUrl': ?instance.fileUrl,
      'fileType': ?_$DeliverableTypeEnumMap[instance.fileType],
      'mediaType': ?_$MediaTypeEnumMap[instance.mediaType],
      'sizeBytes': ?instance.sizeBytes,
      'uploadedAt': ?instance.uploadedAt?.toIso8601String(),
      'scanStatus': ?_$FileScanStatusEnumMap[instance.scanStatus],
    };

const _$DeliverableTypeEnumMap = {
  DeliverableType.DRAFT: 'DRAFT',
  DeliverableType.FINAL: 'FINAL',
  DeliverableType.RAW: 'RAW',
  DeliverableType.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$MediaTypeEnumMap = {
  MediaType.IMAGE: 'IMAGE',
  MediaType.VIDEO: 'VIDEO',
  MediaType.AUDIO: 'AUDIO',
  MediaType.DOCUMENT: 'DOCUMENT',
  MediaType.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$FileScanStatusEnumMap = {
  FileScanStatus.PENDING: 'PENDING',
  FileScanStatus.CLEAN: 'CLEAN',
  FileScanStatus.INFECTED: 'INFECTED',
  FileScanStatus.ERROR: 'ERROR',
  FileScanStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
