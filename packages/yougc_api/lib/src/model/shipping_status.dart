//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum ShippingStatus {
      @JsonValue(r'TO_SHIP')
      TO_SHIP(r'TO_SHIP'),
      @JsonValue(r'SHIPPED')
      SHIPPED(r'SHIPPED'),
      @JsonValue(r'DELIVERED')
      DELIVERED(r'DELIVERED'),
      @JsonValue(r'RECEIVED')
      RECEIVED(r'RECEIVED'),
      @JsonValue(r'LOST')
      LOST(r'LOST'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const ShippingStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
