//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum UsageScope {
      @JsonValue(r'SOCIAL')
      SOCIAL(r'SOCIAL'),
      @JsonValue(r'WEBSITE')
      WEBSITE(r'WEBSITE'),
      @JsonValue(r'PAID_ADS')
      PAID_ADS(r'PAID_ADS'),
      @JsonValue(r'PRINT')
      PRINT(r'PRINT'),
      @JsonValue(r'TV')
      TV(r'TV'),
      @JsonValue(r'EMAIL')
      EMAIL(r'EMAIL'),
      @JsonValue(r'IN_STORE')
      IN_STORE(r'IN_STORE'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const UsageScope(this.value);

  final String value;

  @override
  String toString() => value;
}
