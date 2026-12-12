// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creator_list_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreatorListView _$CreatorListViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CreatorListView', json, ($checkedConvert) {
      final val = CreatorListView(
        id: $checkedConvert('id', (v) => v as String?),
        name: $checkedConvert('name', (v) => v as String?),
        memberCount: $checkedConvert(
          'memberCount',
          (v) => (v as num?)?.toInt(),
        ),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$CreatorListViewToJson(CreatorListView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': ?instance.name,
      'memberCount': ?instance.memberCount,
      'createdAt': ?instance.createdAt?.toIso8601String(),
    };
