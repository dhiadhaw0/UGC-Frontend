//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum JobStatus {
      @JsonValue(r'OPEN')
      OPEN(r'OPEN'),
      @JsonValue(r'CLOSED')
      CLOSED(r'CLOSED'),
      @JsonValue(r'FILLED')
      FILLED(r'FILLED'),
      @JsonValue(r'CANCELLED')
      CANCELLED(r'CANCELLED'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const JobStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
