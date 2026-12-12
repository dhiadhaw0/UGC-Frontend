// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_ids_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FavoriteIdsView _$FavoriteIdsViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('FavoriteIdsView', json, ($checkedConvert) {
      final val = FavoriteIdsView(
        creatorIds: $checkedConvert(
          'creatorIds',
          (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$FavoriteIdsViewToJson(FavoriteIdsView instance) =>
    <String, dynamic>{'creatorIds': ?instance.creatorIds};
