//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum GigPackageTier {
      @JsonValue(r'BASIC')
      BASIC(r'BASIC'),
      @JsonValue(r'STANDARD')
      STANDARD(r'STANDARD'),
      @JsonValue(r'PREMIUM')
      PREMIUM(r'PREMIUM'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const GigPackageTier(this.value);

  final String value;

  @override
  String toString() => value;
}
