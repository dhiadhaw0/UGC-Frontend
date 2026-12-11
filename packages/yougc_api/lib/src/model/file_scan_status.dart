//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum FileScanStatus {
      @JsonValue(r'PENDING')
      PENDING(r'PENDING'),
      @JsonValue(r'CLEAN')
      CLEAN(r'CLEAN'),
      @JsonValue(r'INFECTED')
      INFECTED(r'INFECTED'),
      @JsonValue(r'ERROR')
      ERROR(r'ERROR'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const FileScanStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
