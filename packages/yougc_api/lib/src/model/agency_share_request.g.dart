// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agency_share_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AgencyShareRequest _$AgencyShareRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AgencyShareRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['creatorId']);
      final val = AgencyShareRequest(
        creatorId: $checkedConvert('creatorId', (v) => v as String),
        shareBps: $checkedConvert('shareBps', (v) => (v as num?)?.toInt()),
      );
      return val;
    });

Map<String, dynamic> _$AgencyShareRequestToJson(AgencyShareRequest instance) =>
    <String, dynamic>{
      'creatorId': instance.creatorId,
      'shareBps': ?instance.shareBps,
    };
