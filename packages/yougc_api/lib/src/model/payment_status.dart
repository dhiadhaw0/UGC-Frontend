//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum PaymentStatus {
      @JsonValue(r'PENDING')
      PENDING(r'PENDING'),
      @JsonValue(r'ESCROWED')
      ESCROWED(r'ESCROWED'),
      @JsonValue(r'PARTIALLY_RELEASED')
      PARTIALLY_RELEASED(r'PARTIALLY_RELEASED'),
      @JsonValue(r'RELEASED')
      RELEASED(r'RELEASED'),
      @JsonValue(r'REFUNDED')
      REFUNDED(r'REFUNDED'),
      @JsonValue(r'FAILED')
      FAILED(r'FAILED'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const PaymentStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
