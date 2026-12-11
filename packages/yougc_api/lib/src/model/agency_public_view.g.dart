// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agency_public_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AgencyPublicView _$AgencyPublicViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AgencyPublicView', json, ($checkedConvert) {
      final val = AgencyPublicView(
        id: $checkedConvert('id', (v) => v as String?),
        name: $checkedConvert('name', (v) => v as String?),
        description: $checkedConvert('description', (v) => v as String?),
        owner: $checkedConvert(
          'owner',
          (v) => v == null
              ? null
              : MarketplaceCreatorView.fromJson(v as Map<String, dynamic>),
        ),
        accountManager: $checkedConvert(
          'accountManager',
          (v) => v == null
              ? null
              : MarketplaceCreatorView.fromJson(v as Map<String, dynamic>),
        ),
        members: $checkedConvert(
          'members',
          (v) => (v as List<dynamic>?)
              ?.map(
                (e) =>
                    MarketplaceCreatorView.fromJson(e as Map<String, dynamic>),
              )
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AgencyPublicViewToJson(AgencyPublicView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': ?instance.name,
      'description': ?instance.description,
      'owner': ?instance.owner?.toJson(),
      'accountManager': ?instance.accountManager?.toJson(),
      'members': ?instance.members?.map((e) => e.toJson()).toList(),
    };
