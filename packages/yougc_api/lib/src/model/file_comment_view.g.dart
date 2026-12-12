// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_comment_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FileCommentView _$FileCommentViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('FileCommentView', json, ($checkedConvert) {
      final val = FileCommentView(
        id: $checkedConvert('id', (v) => v as String?),
        versionId: $checkedConvert('versionId', (v) => v as String?),
        message: $checkedConvert('message', (v) => v as String?),
        timecodeMs: $checkedConvert('timecodeMs', (v) => (v as num?)?.toInt()),
        pageNumber: $checkedConvert('pageNumber', (v) => (v as num?)?.toInt()),
        pinX: $checkedConvert('pinX', (v) => (v as num?)?.toInt()),
        pinY: $checkedConvert('pinY', (v) => (v as num?)?.toInt()),
        resolved: $checkedConvert('resolved', (v) => v as bool?),
        canDelete: $checkedConvert('canDelete', (v) => v as bool?),
        authorName: $checkedConvert('authorName', (v) => v as String?),
        authorRole: $checkedConvert('authorRole', (v) => v as String?),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        resolvedAt: $checkedConvert(
          'resolvedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$FileCommentViewToJson(FileCommentView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'versionId': ?instance.versionId,
      'message': ?instance.message,
      'timecodeMs': ?instance.timecodeMs,
      'pageNumber': ?instance.pageNumber,
      'pinX': ?instance.pinX,
      'pinY': ?instance.pinY,
      'resolved': ?instance.resolved,
      'canDelete': ?instance.canDelete,
      'authorName': ?instance.authorName,
      'authorRole': ?instance.authorRole,
      'createdAt': ?instance.createdAt?.toIso8601String(),
      'resolvedAt': ?instance.resolvedAt?.toIso8601String(),
    };
