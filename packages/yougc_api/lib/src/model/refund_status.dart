//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum RefundStatus {
      @JsonValue(r'PENDING')
      PENDING(r'PENDING'),
      @JsonValue(r'SUCCEEDED')
      SUCCEEDED(r'SUCCEEDED'),
      @JsonValue(r'FAILED')
      FAILED(r'FAILED'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const RefundStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
