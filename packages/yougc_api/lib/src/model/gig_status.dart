//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum GigStatus {
      @JsonValue(r'DRAFT')
      DRAFT(r'DRAFT'),
      @JsonValue(r'ACTIVE')
      ACTIVE(r'ACTIVE'),
      @JsonValue(r'PAUSED')
      PAUSED(r'PAUSED'),
      @JsonValue(r'ARCHIVED')
      ARCHIVED(r'ARCHIVED'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const GigStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
