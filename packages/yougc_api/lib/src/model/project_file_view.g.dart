// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_file_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProjectFileView _$ProjectFileViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ProjectFileView', json, ($checkedConvert) {
  final val = ProjectFileView(
    id: $checkedConvert('id', (v) => v as String?),
    name: $checkedConvert('name', (v) => v as String?),
    currentVersion: $checkedConvert(
      'currentVersion',
      (v) => (v as num?)?.toInt(),
    ),
    versionCount: $checkedConvert('versionCount', (v) => (v as num?)?.toInt()),
    currentVersionId: $checkedConvert('currentVersionId', (v) => v as String?),
    mediaType: $checkedConvert(
      'mediaType',
      (v) => $enumDecodeNullable(
        _$MediaTypeEnumMap,
        v,
        unknownValue: MediaType.unknownDefaultOpenApi,
      ),
    ),
    sizeBytes: $checkedConvert('sizeBytes', (v) => (v as num?)?.toInt()),
    scanStatus: $checkedConvert(
      'scanStatus',
      (v) => $enumDecodeNullable(
        _$FileScanStatusEnumMap,
        v,
        unknownValue: FileScanStatus.unknownDefaultOpenApi,
      ),
    ),
    downloadUrl: $checkedConvert('downloadUrl', (v) => v as String?),
    uploadedByName: $checkedConvert('uploadedByName', (v) => v as String?),
    openCommentCount: $checkedConvert(
      'openCommentCount',
      (v) => (v as num?)?.toInt(),
    ),
    canDelete: $checkedConvert('canDelete', (v) => v as bool?),
    updatedAt: $checkedConvert(
      'updatedAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
  );
  return val;
});

Map<String, dynamic> _$ProjectFileViewToJson(ProjectFileView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': ?instance.name,
      'currentVersion': ?instance.currentVersion,
      'versionCount': ?instance.versionCount,
      'currentVersionId': ?instance.currentVersionId,
      'mediaType': ?_$MediaTypeEnumMap[instance.mediaType],
      'sizeBytes': ?instance.sizeBytes,
      'scanStatus': ?_$FileScanStatusEnumMap[instance.scanStatus],
      'downloadUrl': ?instance.downloadUrl,
      'uploadedByName': ?instance.uploadedByName,
      'openCommentCount': ?instance.openCommentCount,
      'canDelete': ?instance.canDelete,
      'updatedAt': ?instance.updatedAt?.toIso8601String(),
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
