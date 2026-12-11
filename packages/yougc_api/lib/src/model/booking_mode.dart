//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum BookingMode {
      @JsonValue(r'BUILD')
      BUILD(r'BUILD'),
      @JsonValue(r'SUGGEST')
      SUGGEST(r'SUGGEST'),
      @JsonValue(r'CURATED')
      CURATED(r'CURATED'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const BookingMode(this.value);

  final String value;

  @override
  String toString() => value;
}
