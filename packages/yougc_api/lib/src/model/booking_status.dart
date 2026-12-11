//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum BookingStatus {
      @JsonValue(r'PENDING')
      PENDING(r'PENDING'),
      @JsonValue(r'CONFIRMED')
      CONFIRMED(r'CONFIRMED'),
      @JsonValue(r'IN_PROGRESS')
      IN_PROGRESS(r'IN_PROGRESS'),
      @JsonValue(r'DELIVERED')
      DELIVERED(r'DELIVERED'),
      @JsonValue(r'COMPLETED')
      COMPLETED(r'COMPLETED'),
      @JsonValue(r'CANCELLED')
      CANCELLED(r'CANCELLED'),
      @JsonValue(r'DISPUTED')
      DISPUTED(r'DISPUTED'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const BookingStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
