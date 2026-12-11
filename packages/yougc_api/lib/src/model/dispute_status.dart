//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum DisputeStatus {
      @JsonValue(r'OPEN')
      OPEN(r'OPEN'),
      @JsonValue(r'UNDER_REVIEW')
      UNDER_REVIEW(r'UNDER_REVIEW'),
      @JsonValue(r'RESOLVED_BRAND')
      RESOLVED_BRAND(r'RESOLVED_BRAND'),
      @JsonValue(r'RESOLVED_CREATOR')
      RESOLVED_CREATOR(r'RESOLVED_CREATOR'),
      @JsonValue(r'SPLIT')
      SPLIT(r'SPLIT'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const DisputeStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
