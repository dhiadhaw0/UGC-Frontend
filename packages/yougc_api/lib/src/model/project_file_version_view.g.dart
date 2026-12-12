// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_file_version_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProjectFileVersionView _$ProjectFileVersionViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ProjectFileVersionView', json, ($checkedConvert) {
  final val = ProjectFileVersionView(
    id: $checkedConvert('id', (v) => v as String?),
    versionNumber: $checkedConvert(
      'versionNumber',
      (v) => (v as num?)?.toInt(),
    ),
    mediaType: $checkedConvert(
      'mediaType',
      (v) => $enumDecodeNullable(
        _$MediaTypeEnumMap,
        v,
        unknownValue: MediaType.unknownDefaultOpenApi,
      ),
    ),
    mimeType: $checkedConvert('mimeType', (v) => v as String?),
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
    note: $checkedConvert('note', (v) => v as String?),
    uploadedByName: $checkedConvert('uploadedByName', (v) => v as String?),
    uploadedByRole: $checkedConvert('uploadedByRole', (v) => v as String?),
    commentCount: $checkedConvert('commentCount', (v) => (v as num?)?.toInt()),
    openCommentCount: $checkedConvert(
      'openCommentCount',
      (v) => (v as num?)?.toInt(),
    ),
    canDelete: $checkedConvert('canDelete', (v) => v as bool?),
    createdAt: $checkedConvert(
      'createdAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
  );
  return val;
});

Map<String, dynamic> _$ProjectFileVersionViewToJson(
  ProjectFileVersionView instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'versionNumber': ?instance.versionNumber,
  'mediaType': ?_$MediaTypeEnumMap[instance.mediaType],
  'mimeType': ?instance.mimeType,
  'sizeBytes': ?instance.sizeBytes,
  'scanStatus': ?_$FileScanStatusEnumMap[instance.scanStatus],
  'downloadUrl': ?instance.downloadUrl,
  'note': ?instance.note,
  'uploadedByName': ?instance.uploadedByName,
  'uploadedByRole': ?instance.uploadedByRole,
  'commentCount': ?instance.commentCount,
  'openCommentCount': ?instance.openCommentCount,
  'canDelete': ?instance.canDelete,
  'createdAt': ?instance.createdAt?.toIso8601String(),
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
