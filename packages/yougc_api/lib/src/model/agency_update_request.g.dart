// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agency_update_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AgencyUpdateRequest _$AgencyUpdateRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AgencyUpdateRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['name']);
      final val = AgencyUpdateRequest(
        name: $checkedConvert('name', (v) => v as String),
        description: $checkedConvert('description', (v) => v as String?),
        accountManagerCreatorId: $checkedConvert(
          'accountManagerCreatorId',
          (v) => v as String?,
        ),
      );
      return val;
    });

Map<String, dynamic> _$AgencyUpdateRequestToJson(
  AgencyUpdateRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': ?instance.description,
  'accountManagerCreatorId': ?instance.accountManagerCreatorId,
};
