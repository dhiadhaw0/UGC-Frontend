// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'testimonial_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TestimonialView _$TestimonialViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('TestimonialView', json, ($checkedConvert) {
      final val = TestimonialView(
        id: $checkedConvert('id', (v) => v as String?),
        kind: $checkedConvert(
          'kind',
          (v) => $enumDecodeNullable(
            _$TestimonialKindEnumMap,
            v,
            unknownValue: TestimonialKind.unknownDefaultOpenApi,
          ),
        ),
        authorName: $checkedConvert('authorName', (v) => v as String?),
        authorLabel: $checkedConvert('authorLabel', (v) => v as String?),
        quote: $checkedConvert('quote', (v) => v as String?),
        photoUrl: $checkedConvert('photoUrl', (v) => v as String?),
        language: $checkedConvert('language', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$TestimonialViewToJson(TestimonialView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'kind': ?_$TestimonialKindEnumMap[instance.kind],
      'authorName': ?instance.authorName,
      'authorLabel': ?instance.authorLabel,
      'quote': ?instance.quote,
      'photoUrl': ?instance.photoUrl,
      'language': ?instance.language,
    };

const _$TestimonialKindEnumMap = {
  TestimonialKind.BRAND: 'BRAND',
  TestimonialKind.CREATOR: 'CREATOR',
  TestimonialKind.unknownDefaultOpenApi: 'unknown_default_open_api',
};
