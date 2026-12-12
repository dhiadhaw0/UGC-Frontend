//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum WithdrawalStatus {
      @JsonValue(r'REQUESTED')
      REQUESTED(r'REQUESTED'),
      @JsonValue(r'PAID')
      PAID(r'PAID'),
      @JsonValue(r'REJECTED')
      REJECTED(r'REJECTED'),
      @JsonValue(r'CANCELLED')
      CANCELLED(r'CANCELLED'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const WithdrawalStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
