// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'testimonial_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TestimonialRequest _$TestimonialRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('TestimonialRequest', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['language', 'kind', 'authorName', 'quote'],
      );
      final val = TestimonialRequest(
        language: $checkedConvert('language', (v) => v as String),
        kind: $checkedConvert(
          'kind',
          (v) => $enumDecode(
            _$TestimonialKindEnumMap,
            v,
            unknownValue: TestimonialKind.unknownDefaultOpenApi,
          ),
        ),
        authorName: $checkedConvert('authorName', (v) => v as String),
        authorLabel: $checkedConvert('authorLabel', (v) => v as String?),
        quote: $checkedConvert('quote', (v) => v as String),
        photoUrl: $checkedConvert('photoUrl', (v) => v as String?),
        consentConfirmed: $checkedConvert(
          'consentConfirmed',
          (v) => v as bool?,
        ),
        published: $checkedConvert('published', (v) => v as bool?),
        sortOrder: $checkedConvert('sortOrder', (v) => (v as num?)?.toInt()),
      );
      return val;
    });

Map<String, dynamic> _$TestimonialRequestToJson(TestimonialRequest instance) =>
    <String, dynamic>{
      'language': instance.language,
      'kind': _$TestimonialKindEnumMap[instance.kind]!,
      'authorName': instance.authorName,
      'authorLabel': ?instance.authorLabel,
      'quote': instance.quote,
      'photoUrl': ?instance.photoUrl,
      'consentConfirmed': ?instance.consentConfirmed,
      'published': ?instance.published,
      'sortOrder': ?instance.sortOrder,
    };

const _$TestimonialKindEnumMap = {
  TestimonialKind.BRAND: 'BRAND',
  TestimonialKind.CREATOR: 'CREATOR',
  TestimonialKind.unknownDefaultOpenApi: 'unknown_default_open_api',
};
