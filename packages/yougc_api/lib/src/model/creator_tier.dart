//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum CreatorTier {
      @JsonValue(r'NANO')
      NANO(r'NANO'),
      @JsonValue(r'MICRO')
      MICRO(r'MICRO'),
      @JsonValue(r'MID')
      MID(r'MID'),
      @JsonValue(r'MACRO')
      MACRO(r'MACRO'),
      @JsonValue(r'CELEB')
      CELEB(r'CELEB'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const CreatorTier(this.value);

  final String value;

  @override
  String toString() => value;
}
