// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agency_invitation_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AgencyInvitationView _$AgencyInvitationViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AgencyInvitationView', json, ($checkedConvert) {
  final val = AgencyInvitationView(
    id: $checkedConvert('id', (v) => v as String?),
    agencyId: $checkedConvert('agencyId', (v) => v as String?),
    agencyName: $checkedConvert('agencyName', (v) => v as String?),
    owner: $checkedConvert(
      'owner',
      (v) => v == null
          ? null
          : MarketplaceCreatorView.fromJson(v as Map<String, dynamic>),
    ),
    invitedAt: $checkedConvert(
      'invitedAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
  );
  return val;
});

Map<String, dynamic> _$AgencyInvitationViewToJson(
  AgencyInvitationView instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'agencyId': ?instance.agencyId,
  'agencyName': ?instance.agencyName,
  'owner': ?instance.owner?.toJson(),
  'invitedAt': ?instance.invitedAt?.toIso8601String(),
};
