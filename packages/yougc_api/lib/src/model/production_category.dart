//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum ProductionCategory {
      @JsonValue(r'PHOTO_PRODUCTION')
      PHOTO_PRODUCTION(r'PHOTO_PRODUCTION'),
      @JsonValue(r'VIDEO_PRODUCTION')
      VIDEO_PRODUCTION(r'VIDEO_PRODUCTION'),
      @JsonValue(r'PODCAST_INTERVIEW')
      PODCAST_INTERVIEW(r'PODCAST_INTERVIEW'),
      @JsonValue(r'UGC_CONTENT')
      UGC_CONTENT(r'UGC_CONTENT'),
      @JsonValue(r'EVENT_COVERAGE')
      EVENT_COVERAGE(r'EVENT_COVERAGE'),
      @JsonValue(r'CAMPAIGN_PRODUCTION')
      CAMPAIGN_PRODUCTION(r'CAMPAIGN_PRODUCTION'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const ProductionCategory(this.value);

  final String value;

  @override
  String toString() => value;
}
