// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tag_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TagView _$TagViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('TagView', json, ($checkedConvert) {
      final val = TagView(
        id: $checkedConvert('id', (v) => v as String?),
        type: $checkedConvert(
          'type',
          (v) => $enumDecodeNullable(
            _$TagTypeEnumMap,
            v,
            unknownValue: TagType.unknownDefaultOpenApi,
          ),
        ),
        value: $checkedConvert('value', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$TagViewToJson(TagView instance) => <String, dynamic>{
  'id': ?instance.id,
  'type': ?_$TagTypeEnumMap[instance.type],
  'value': ?instance.value,
};

const _$TagTypeEnumMap = {
  TagType.STYLE: 'STYLE',
  TagType.TONE: 'TONE',
  TagType.FORMAT: 'FORMAT',
  TagType.PERSONALITY: 'PERSONALITY',
  TagType.unknownDefaultOpenApi: 'unknown_default_open_api',
};
