//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum AvailabilityKind {
      @JsonValue(r'AVAILABLE')
      AVAILABLE(r'AVAILABLE'),
      @JsonValue(r'BLOCKED')
      BLOCKED(r'BLOCKED'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const AvailabilityKind(this.value);

  final String value;

  @override
  String toString() => value;
}
