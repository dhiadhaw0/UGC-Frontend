//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum SupportStatus {
      @JsonValue(r'OPEN')
      OPEN(r'OPEN'),
      @JsonValue(r'ANSWERED')
      ANSWERED(r'ANSWERED'),
      @JsonValue(r'CLOSED')
      CLOSED(r'CLOSED'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const SupportStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
