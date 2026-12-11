//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum InsightSource {
      @JsonValue(r'API')
      API(r'API'),
      @JsonValue(r'MANUAL')
      MANUAL(r'MANUAL'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const InsightSource(this.value);

  final String value;

  @override
  String toString() => value;
}
