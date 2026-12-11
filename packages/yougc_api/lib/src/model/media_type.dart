//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum MediaType {
      @JsonValue(r'IMAGE')
      IMAGE(r'IMAGE'),
      @JsonValue(r'VIDEO')
      VIDEO(r'VIDEO'),
      @JsonValue(r'AUDIO')
      AUDIO(r'AUDIO'),
      @JsonValue(r'DOCUMENT')
      DOCUMENT(r'DOCUMENT'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const MediaType(this.value);

  final String value;

  @override
  String toString() => value;
}
