// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_file_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProjectFileRequest _$ProjectFileRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ProjectFileRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['name', 'storageKey']);
      final val = ProjectFileRequest(
        name: $checkedConvert('name', (v) => v as String),
        storageKey: $checkedConvert('storageKey', (v) => v as String),
        note: $checkedConvert('note', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$ProjectFileRequestToJson(ProjectFileRequest instance) =>
    <String, dynamic>{
      'name': instance.name,
      'storageKey': instance.storageKey,
      'note': ?instance.note,
    };
