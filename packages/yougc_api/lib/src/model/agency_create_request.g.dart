// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agency_create_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AgencyCreateRequest _$AgencyCreateRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AgencyCreateRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['name']);
      final val = AgencyCreateRequest(
        name: $checkedConvert('name', (v) => v as String),
        description: $checkedConvert('description', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$AgencyCreateRequestToJson(
  AgencyCreateRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': ?instance.description,
};
