//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum MessageType {
      @JsonValue(r'TEXT')
      TEXT(r'TEXT'),
      @JsonValue(r'FILE')
      FILE(r'FILE'),
      @JsonValue(r'SYSTEM')
      SYSTEM(r'SYSTEM'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const MessageType(this.value);

  final String value;

  @override
  String toString() => value;
}
