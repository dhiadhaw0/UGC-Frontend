// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agency_invite_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AgencyInviteRequest _$AgencyInviteRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AgencyInviteRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['creatorId']);
      final val = AgencyInviteRequest(
        creatorId: $checkedConvert('creatorId', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$AgencyInviteRequestToJson(
  AgencyInviteRequest instance,
) => <String, dynamic>{'creatorId': instance.creatorId};
