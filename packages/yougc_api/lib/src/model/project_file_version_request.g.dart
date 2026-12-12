// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_file_version_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProjectFileVersionRequest _$ProjectFileVersionRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ProjectFileVersionRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['storageKey']);
  final val = ProjectFileVersionRequest(
    storageKey: $checkedConvert('storageKey', (v) => v as String),
    note: $checkedConvert('note', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$ProjectFileVersionRequestToJson(
  ProjectFileVersionRequest instance,
) => <String, dynamic>{
  'storageKey': instance.storageKey,
  'note': ?instance.note,
};
