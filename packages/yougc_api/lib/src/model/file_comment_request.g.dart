// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_comment_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FileCommentRequest _$FileCommentRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('FileCommentRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['message']);
      final val = FileCommentRequest(
        message: $checkedConvert('message', (v) => v as String),
        timecodeMs: $checkedConvert('timecodeMs', (v) => (v as num?)?.toInt()),
        pageNumber: $checkedConvert('pageNumber', (v) => (v as num?)?.toInt()),
        pinX: $checkedConvert('pinX', (v) => (v as num?)?.toInt()),
        pinY: $checkedConvert('pinY', (v) => (v as num?)?.toInt()),
      );
      return val;
    });

Map<String, dynamic> _$FileCommentRequestToJson(FileCommentRequest instance) =>
    <String, dynamic>{
      'message': instance.message,
      'timecodeMs': ?instance.timecodeMs,
      'pageNumber': ?instance.pageNumber,
      'pinX': ?instance.pinX,
      'pinY': ?instance.pinY,
    };
