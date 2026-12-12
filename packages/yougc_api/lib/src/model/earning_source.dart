//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum EarningSource {
      @JsonValue(r'BOOKING')
      BOOKING(r'BOOKING'),
      @JsonValue(r'CAMPAIGN')
      CAMPAIGN(r'CAMPAIGN'),
      @JsonValue(r'GRATUITY')
      GRATUITY(r'GRATUITY'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const EarningSource(this.value);

  final String value;

  @override
  String toString() => value;
}
