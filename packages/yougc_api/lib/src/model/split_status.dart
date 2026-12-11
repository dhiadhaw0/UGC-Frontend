//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum SplitStatus {
      @JsonValue(r'PENDING')
      PENDING(r'PENDING'),
      @JsonValue(r'RELEASED')
      RELEASED(r'RELEASED'),
      @JsonValue(r'REFUNDED')
      REFUNDED(r'REFUNDED'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const SplitStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
