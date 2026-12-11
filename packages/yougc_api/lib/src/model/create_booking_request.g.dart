// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_booking_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateBookingRequest _$CreateBookingRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('CreateBookingRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['briefId']);
  final val = CreateBookingRequest(
    briefId: $checkedConvert('briefId', (v) => v as String),
    teamId: $checkedConvert('teamId', (v) => v as String?),
    campaignProposalId: $checkedConvert(
      'campaignProposalId',
      (v) => v as String?,
    ),
  );
  return val;
});

Map<String, dynamic> _$CreateBookingRequestToJson(
  CreateBookingRequest instance,
) => <String, dynamic>{
  'briefId': instance.briefId,
  'teamId': ?instance.teamId,
  'campaignProposalId': ?instance.campaignProposalId,
};
