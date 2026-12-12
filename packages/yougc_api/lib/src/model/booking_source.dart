//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum BookingSource {
      @JsonValue(r'BRIEF')
      BRIEF(r'BRIEF'),
      @JsonValue(r'JOB')
      JOB(r'JOB'),
      @JsonValue(r'GIG')
      GIG(r'GIG'),
      @JsonValue(r'QUOTE')
      QUOTE(r'QUOTE'),
      @JsonValue(r'RETAINER')
      RETAINER(r'RETAINER'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const BookingSource(this.value);

  final String value;

  @override
  String toString() => value;
}
