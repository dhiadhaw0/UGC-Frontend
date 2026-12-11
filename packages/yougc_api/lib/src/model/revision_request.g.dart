// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'revision_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RevisionRequest _$RevisionRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('RevisionRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['comment']);
      final val = RevisionRequest(
        comment: $checkedConvert('comment', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$RevisionRequestToJson(RevisionRequest instance) =>
    <String, dynamic>{'comment': instance.comment};
