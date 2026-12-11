//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum ReportTargetType {
      @JsonValue(r'MESSAGE')
      MESSAGE(r'MESSAGE'),
      @JsonValue(r'PORTFOLIO_ITEM')
      PORTFOLIO_ITEM(r'PORTFOLIO_ITEM'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const ReportTargetType(this.value);

  final String value;

  @override
  String toString() => value;
}
