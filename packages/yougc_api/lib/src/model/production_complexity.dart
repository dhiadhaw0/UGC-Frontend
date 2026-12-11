//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum ProductionComplexity {
      @JsonValue(r'SIMPLE')
      SIMPLE(r'SIMPLE'),
      @JsonValue(r'STANDARD')
      STANDARD(r'STANDARD'),
      @JsonValue(r'ADVANCED')
      ADVANCED(r'ADVANCED'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const ProductionComplexity(this.value);

  final String value;

  @override
  String toString() => value;
}
