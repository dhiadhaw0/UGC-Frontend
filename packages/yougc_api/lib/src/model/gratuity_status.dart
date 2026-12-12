//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum GratuityStatus {
      @JsonValue(r'PENDING')
      PENDING(r'PENDING'),
      @JsonValue(r'PAID')
      PAID(r'PAID'),
      @JsonValue(r'FAILED')
      FAILED(r'FAILED'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const GratuityStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
