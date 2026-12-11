// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agency_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AgencyView _$AgencyViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AgencyView', json, ($checkedConvert) {
      final val = AgencyView(
        id: $checkedConvert('id', (v) => v as String?),
        name: $checkedConvert('name', (v) => v as String?),
        description: $checkedConvert('description', (v) => v as String?),
        ownerCreatorId: $checkedConvert('ownerCreatorId', (v) => v as String?),
        accountManagerCreatorId: $checkedConvert(
          'accountManagerCreatorId',
          (v) => v as String?,
        ),
        ownedByMe: $checkedConvert('ownedByMe', (v) => v as bool?),
        myShareBps: $checkedConvert('myShareBps', (v) => (v as num?)?.toInt()),
        members: $checkedConvert(
          'members',
          (v) => (v as List<dynamic>?)
              ?.map((e) => AgencyMemberView.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AgencyViewToJson(AgencyView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': ?instance.name,
      'description': ?instance.description,
      'ownerCreatorId': ?instance.ownerCreatorId,
      'accountManagerCreatorId': ?instance.accountManagerCreatorId,
      'ownedByMe': ?instance.ownedByMe,
      'myShareBps': ?instance.myShareBps,
      'members': ?instance.members?.map((e) => e.toJson()).toList(),
      'createdAt': ?instance.createdAt?.toIso8601String(),
    };
