// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creator_list_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreatorListRequest _$CreatorListRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CreatorListRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['name']);
      final val = CreatorListRequest(
        name: $checkedConvert('name', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$CreatorListRequestToJson(CreatorListRequest instance) =>
    <String, dynamic>{'name': instance.name};
