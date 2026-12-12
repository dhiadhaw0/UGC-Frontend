// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FileView _$FileViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('FileView', json, ($checkedConvert) {
      final val = FileView(
        id: $checkedConvert('id', (v) => v as String?),
        ownerId: $checkedConvert('ownerId', (v) => v as String?),
        storageKey: $checkedConvert('storageKey', (v) => v as String?),
        mimeType: $checkedConvert('mimeType', (v) => v as String?),
        sizeBytes: $checkedConvert('sizeBytes', (v) => (v as num?)?.toInt()),
        purpose: $checkedConvert(
          'purpose',
          (v) => $enumDecodeNullable(
            _$FilePurposeEnumMap,
            v,
            unknownValue: FilePurpose.unknownDefaultOpenApi,
          ),
        ),
        scanStatus: $checkedConvert(
          'scanStatus',
          (v) => $enumDecodeNullable(
            _$FileScanStatusEnumMap,
            v,
            unknownValue: FileScanStatus.unknownDefaultOpenApi,
          ),
        ),
        scanSignature: $checkedConvert('scanSignature', (v) => v as String?),
        scanAttempts: $checkedConvert(
          'scanAttempts',
          (v) => (v as num?)?.toInt(),
        ),
        scannedAt: $checkedConvert(
          'scannedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$FileViewToJson(FileView instance) => <String, dynamic>{
  'id': ?instance.id,
  'ownerId': ?instance.ownerId,
  'storageKey': ?instance.storageKey,
  'mimeType': ?instance.mimeType,
  'sizeBytes': ?instance.sizeBytes,
  'purpose': ?_$FilePurposeEnumMap[instance.purpose],
  'scanStatus': ?_$FileScanStatusEnumMap[instance.scanStatus],
  'scanSignature': ?instance.scanSignature,
  'scanAttempts': ?instance.scanAttempts,
  'scannedAt': ?instance.scannedAt?.toIso8601String(),
  'createdAt': ?instance.createdAt?.toIso8601String(),
};

const _$FilePurposeEnumMap = {
  FilePurpose.PORTFOLIO: 'PORTFOLIO',
  FilePurpose.DELIVERY: 'DELIVERY',
  FilePurpose.UGC_DELIVERABLE: 'UGC_DELIVERABLE',
  FilePurpose.CHAT: 'CHAT',
  FilePurpose.PROJECT: 'PROJECT',
  FilePurpose.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$FileScanStatusEnumMap = {
  FileScanStatus.PENDING: 'PENDING',
  FileScanStatus.CLEAN: 'CLEAN',
  FileScanStatus.INFECTED: 'INFECTED',
  FileScanStatus.ERROR: 'ERROR',
  FileScanStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
