// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'named_ref.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NamedRef _$NamedRefFromJson(Map<String, dynamic> json) =>
    $checkedCreate('NamedRef', json, ($checkedConvert) {
      final val = NamedRef(
        id: $checkedConvert('id', (v) => v as String?),
        name: $checkedConvert('name', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$NamedRefToJson(NamedRef instance) => <String, dynamic>{
  'id': ?instance.id,
  'name': ?instance.name,
};
