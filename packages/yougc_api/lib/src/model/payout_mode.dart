//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum PayoutMode {
      @JsonValue(r'STRIPE')
      STRIPE(r'STRIPE'),
      @JsonValue(r'WALLET')
      WALLET(r'WALLET'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const PayoutMode(this.value);

  final String value;

  @override
  String toString() => value;
}
