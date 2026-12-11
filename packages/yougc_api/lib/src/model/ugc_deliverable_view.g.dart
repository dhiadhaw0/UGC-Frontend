// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ugc_deliverable_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UgcDeliverableView _$UgcDeliverableViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('UgcDeliverableView', json, ($checkedConvert) {
      final val = UgcDeliverableView(
        id: $checkedConvert('id', (v) => v as String?),
        campaignCreatorId: $checkedConvert(
          'campaignCreatorId',
          (v) => v as String?,
        ),
        type: $checkedConvert(
          'type',
          (v) => $enumDecodeNullable(
            _$DeliverableTypeEnumMap,
            v,
            unknownValue: DeliverableType.unknownDefaultOpenApi,
          ),
        ),
        fileUrl: $checkedConvert('fileUrl', (v) => v as String?),
        mediaType: $checkedConvert(
          'mediaType',
          (v) => $enumDecodeNullable(
            _$MediaTypeEnumMap,
            v,
            unknownValue: MediaType.unknownDefaultOpenApi,
          ),
        ),
        sizeBytes: $checkedConvert('sizeBytes', (v) => (v as num?)?.toInt()),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$DeliverableStatusEnumMap,
            v,
            unknownValue: DeliverableStatus.unknownDefaultOpenApi,
          ),
        ),
        revisionCount: $checkedConvert(
          'revisionCount',
          (v) => (v as num?)?.toInt(),
        ),
        maxRevisions: $checkedConvert(
          'maxRevisions',
          (v) => (v as num?)?.toInt(),
        ),
        reviewComment: $checkedConvert('reviewComment', (v) => v as String?),
        uploadedAt: $checkedConvert(
          'uploadedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        reviewedAt: $checkedConvert(
          'reviewedAt',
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

Map<String, dynamic> _$UgcDeliverableViewToJson(UgcDeliverableView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'campaignCreatorId': ?instance.campaignCreatorId,
      'type': ?_$DeliverableTypeEnumMap[instance.type],
      'fileUrl': ?instance.fileUrl,
      'mediaType': ?_$MediaTypeEnumMap[instance.mediaType],
      'sizeBytes': ?instance.sizeBytes,
      'status': ?_$DeliverableStatusEnumMap[instance.status],
      'revisionCount': ?instance.revisionCount,
      'maxRevisions': ?instance.maxRevisions,
      'reviewComment': ?instance.reviewComment,
      'uploadedAt': ?instance.uploadedAt?.toIso8601String(),
      'reviewedAt': ?instance.reviewedAt?.toIso8601String(),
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

const _$DeliverableStatusEnumMap = {
  DeliverableStatus.PENDING: 'PENDING',
  DeliverableStatus.REVISION: 'REVISION',
  DeliverableStatus.APPROVED: 'APPROVED',
  DeliverableStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$FileScanStatusEnumMap = {
  FileScanStatus.PENDING: 'PENDING',
  FileScanStatus.CLEAN: 'CLEAN',
  FileScanStatus.INFECTED: 'INFECTED',
  FileScanStatus.ERROR: 'ERROR',
  FileScanStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
